/*
Day 8 – Set 3: Retail Inventory Reservation
SQL Server 2025
Demonstrates:
1. A transaction that reduces stock and creates an order with order lines.
2. Rollback when requested quantity is greater than available stock.
3. A correlated subquery for products below their category's average stock.
*/

IF DB_ID(N'Day8_RetailInventoryDB') IS NULL
    CREATE DATABASE Day8_RetailInventoryDB;
GO

USE Day8_RetailInventoryDB;
GO

DROP TABLE IF EXISTS dbo.OrderLines;
DROP TABLE IF EXISTS dbo.Orders;
DROP TABLE IF EXISTS dbo.Products;
DROP TABLE IF EXISTS dbo.Categories;
GO

CREATE TABLE dbo.Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName NVARCHAR(60) NOT NULL
);

CREATE TABLE dbo.Products (
    ProductID INT PRIMARY KEY,
    ProductName NVARCHAR(100) NOT NULL,
    CategoryID INT NOT NULL REFERENCES dbo.Categories(CategoryID),
    StockQty INT NOT NULL CHECK (StockQty >= 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0)
);

CREATE TABLE dbo.Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    OrderDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    CustomerName NVARCHAR(100) NOT NULL,
    OrderStatus NVARCHAR(20) NOT NULL
);

CREATE TABLE dbo.OrderLines (
    OrderLineID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT NOT NULL REFERENCES dbo.Orders(OrderID),
    ProductID INT NOT NULL REFERENCES dbo.Products(ProductID),
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL
);

INSERT INTO dbo.Categories (CategoryID, CategoryName)
VALUES (1, N'Electronics'), (2, N'Home Appliances'), (3, N'Stationery');

INSERT INTO dbo.Products (ProductID, ProductName, CategoryID, StockQty, UnitPrice)
VALUES
(101, N'Wireless Mouse', 1, 25, 650.00),
(102, N'Keyboard', 1, 12, 1200.00),
(103, N'Headphones', 1, 8, 1800.00),
(201, N'Electric Kettle', 2, 18, 1450.00),
(202, N'Mixer Grinder', 2, 6, 3200.00),
(203, N'Toaster', 2, 10, 2100.00),
(301, N'Notebook Pack', 3, 40, 180.00),
(302, N'Pen Set', 3, 15, 120.00);
GO

/* A. Successful reservation: stock decrement + order + order line commit together. */
DECLARE @ProductID INT = 101,
        @Quantity INT = 3,
        @OrderID INT;

BEGIN TRY
    BEGIN TRANSACTION;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Products WITH (UPDLOCK, HOLDLOCK)
        WHERE ProductID = @ProductID
          AND StockQty >= @Quantity
    )
        THROW 51001, 'Product not found or insufficient stock.', 1;

    UPDATE dbo.Products
    SET StockQty = StockQty - @Quantity
    WHERE ProductID = @ProductID;

    INSERT INTO dbo.Orders (CustomerName, OrderStatus)
    VALUES (N'Customer A', N'Confirmed');

    SET @OrderID = CONVERT(INT, SCOPE_IDENTITY());

    INSERT INTO dbo.OrderLines (OrderID, ProductID, Quantity, UnitPrice)
    SELECT @OrderID, ProductID, @Quantity, UnitPrice
    FROM dbo.Products
    WHERE ProductID = @ProductID;

    COMMIT TRANSACTION;
    PRINT 'Successful reservation committed.';
    SELECT @OrderID AS CreatedOrderID;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;
    PRINT CONCAT('Reservation failed: ', ERROR_MESSAGE());
END CATCH;
GO

/* B. Deliberate failure: request more stock than available.
   The transaction is rolled back; stock and order count remain unchanged. */
DECLARE @BeforeStock INT, @AfterStock INT,
        @BeforeOrders INT, @AfterOrders INT,
        @FailProductID INT = 103,
        @TooMany INT = 999;

SELECT @BeforeStock = StockQty
FROM dbo.Products
WHERE ProductID = @FailProductID;

SELECT @BeforeOrders = COUNT(*) FROM dbo.Orders;

BEGIN TRY
    BEGIN TRANSACTION;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Products WITH (UPDLOCK, HOLDLOCK)
        WHERE ProductID = @FailProductID
          AND StockQty >= @TooMany
    )
        THROW 51002, 'Insufficient stock. Reservation cancelled.', 1;

    UPDATE dbo.Products
    SET StockQty = StockQty - @TooMany
    WHERE ProductID = @FailProductID;

    INSERT INTO dbo.Orders (CustomerName, OrderStatus)
    VALUES (N'Customer B', N'Confirmed');

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0
        ROLLBACK TRANSACTION;

    PRINT CONCAT('Expected failure: ', ERROR_MESSAGE());
END CATCH;

SELECT @AfterStock = StockQty
FROM dbo.Products
WHERE ProductID = @FailProductID;

SELECT @AfterOrders = COUNT(*) FROM dbo.Orders;

SELECT
    @BeforeStock AS StockBefore,
    @AfterStock AS StockAfter,
    @BeforeOrders AS OrdersBefore,
    @AfterOrders AS OrdersAfter,
    CASE
        WHEN @BeforeStock = @AfterStock
         AND @BeforeOrders = @AfterOrders
        THEN 'Rollback verified: no partial changes'
        ELSE 'Check transaction result'
    END AS RollbackEvidence;
GO

/* C. Correlated subquery: products whose stock is below their category average. */
SELECT
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    p.StockQty
FROM dbo.Products AS p
INNER JOIN dbo.Categories AS c
    ON c.CategoryID = p.CategoryID
WHERE p.StockQty < (
    SELECT AVG(CONVERT(DECIMAL(10,2), p2.StockQty))
    FROM dbo.Products AS p2
    WHERE p2.CategoryID = p.CategoryID
)
ORDER BY c.CategoryName, p.StockQty;
GO

/* Final inventory and order verification. */
SELECT ProductID, ProductName, StockQty
FROM dbo.Products
ORDER BY ProductID;

SELECT o.OrderID, o.CustomerName, o.OrderStatus,
       ol.ProductID, ol.Quantity, ol.UnitPrice
FROM dbo.Orders AS o
LEFT JOIN dbo.OrderLines AS ol ON ol.OrderID = o.OrderID
ORDER BY o.OrderID;
GO
