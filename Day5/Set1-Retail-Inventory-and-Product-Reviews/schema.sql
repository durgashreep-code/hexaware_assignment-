-- Set 1: Retail Inventory and Product Reviews
-- SQL Server 2025
-- Run this script in a new/query window connected to your target database.

IF OBJECT_ID('dbo.ProductReviews', 'U') IS NOT NULL DROP TABLE dbo.ProductReviews;
IF OBJECT_ID('dbo.Inventory', 'U') IS NOT NULL DROP TABLE dbo.Inventory;
IF OBJECT_ID('dbo.Products', 'U') IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID('dbo.Customers', 'U') IS NOT NULL DROP TABLE dbo.Customers;
IF OBJECT_ID('dbo.Suppliers', 'U') IS NOT NULL DROP TABLE dbo.Suppliers;
IF OBJECT_ID('dbo.Categories', 'U') IS NOT NULL DROP TABLE dbo.Categories;
GO

CREATE TABLE dbo.Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE dbo.Suppliers (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    SupplierName NVARCHAR(120) NOT NULL UNIQUE,
    ContactEmail NVARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE dbo.Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    SKU NVARCHAR(30) NOT NULL UNIQUE,
    ProductName NVARCHAR(120) NOT NULL,
    CategoryID INT NOT NULL,
    SupplierID INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
    CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryID)
        REFERENCES dbo.Categories(CategoryID) ON DELETE NO ACTION,
    CONSTRAINT FK_Products_Suppliers FOREIGN KEY (SupplierID)
        REFERENCES dbo.Suppliers(SupplierID) ON DELETE NO ACTION
);

CREATE TABLE dbo.Inventory (
    InventoryID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL UNIQUE,
    Quantity INT NOT NULL CONSTRAINT DF_Inventory_Quantity DEFAULT (0),
    LastUpdated DATETIME2 NOT NULL CONSTRAINT DF_Inventory_LastUpdated DEFAULT (SYSDATETIME()),
    CONSTRAINT CK_Inventory_Quantity CHECK (Quantity >= 0),
    CONSTRAINT FK_Inventory_Products FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID) ON DELETE CASCADE
);

CREATE TABLE dbo.Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(120) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE dbo.ProductReviews (
    ReviewID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    CustomerID INT NOT NULL,
    Rating TINYINT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    ReviewText NVARCHAR(1000) NULL,
    ReviewDate DATE NOT NULL CONSTRAINT DF_ProductReviews_ReviewDate DEFAULT (CONVERT(date, GETDATE())),
    CONSTRAINT UQ_ProductReviews_Product_Customer UNIQUE (ProductID, CustomerID),
    CONSTRAINT FK_ProductReviews_Products FOREIGN KEY (ProductID)
        REFERENCES dbo.Products(ProductID) ON DELETE CASCADE,
    CONSTRAINT FK_ProductReviews_Customers FOREIGN KEY (CustomerID)
        REFERENCES dbo.Customers(CustomerID) ON DELETE CASCADE
);
GO

-- Four intentionally failing examples. Run individually after seed_data.sql:
-- 1. Duplicate primary key:
-- INSERT INTO dbo.Categories (CategoryID, CategoryName) VALUES (1, N'Duplicate');
-- 2. Missing parent product/category:
-- INSERT INTO dbo.Products (SKU, ProductName, CategoryID, SupplierID, UnitPrice)
-- VALUES (N'BAD-001', N'Invalid Parent', 999, 1, 10.00);
-- 3. Negative inventory quantity:
-- INSERT INTO dbo.Inventory (ProductID, Quantity) VALUES (1, -5);
-- 4. NULL in a mandatory column:
-- INSERT INTO dbo.Customers (FullName, Email) VALUES (NULL, N'null-name@example.com');

-- UPDATE and DELETE examples (review the SELECT output before/after each statement):
-- SELECT * FROM dbo.Inventory WHERE ProductID = 1;
-- UPDATE dbo.Inventory SET Quantity = Quantity + 5, LastUpdated = SYSDATETIME()
-- WHERE ProductID = 1;
-- SELECT * FROM dbo.Inventory WHERE ProductID = 1;
-- SELECT * FROM dbo.ProductReviews WHERE ReviewID = 1;
-- DELETE FROM dbo.ProductReviews WHERE ReviewID = 1;
-- SELECT * FROM dbo.ProductReviews WHERE ReviewID = 1;
