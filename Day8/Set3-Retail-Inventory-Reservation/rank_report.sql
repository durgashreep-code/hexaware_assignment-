/*
Day 8 – Set 3: Retail Inventory Reservation
Reports using CTEs, ROW_NUMBER, PARTITION BY, LEAD and LAG.
*/

USE Day8_RetailInventoryDB;
GO

/* Prepare a small sales history for the reports. */
DROP TABLE IF EXISTS dbo.ProductSales;
GO

CREATE TABLE dbo.ProductSales (
    SaleID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL REFERENCES dbo.Products(ProductID),
    SaleMonth DATE NOT NULL,
    QuantitySold INT NOT NULL CHECK (QuantitySold >= 0),
    Revenue DECIMAL(12,2) NOT NULL CHECK (Revenue >= 0)
);

INSERT INTO dbo.ProductSales (ProductID, SaleMonth, QuantitySold, Revenue)
VALUES
(101, '2026-01-01', 18, 11700), (101, '2026-02-01', 22, 14300),
(101, '2026-03-01', 16, 10400), (101, '2026-04-01', 25, 16250),
(102, '2026-01-01', 12, 14400), (102, '2026-02-01', 15, 18000),
(102, '2026-03-01', 20, 24000), (102, '2026-04-01', 17, 20400),
(103, '2026-01-01', 10, 18000), (103, '2026-02-01', 14, 25200),
(103, '2026-03-01', 12, 21600), (103, '2026-04-01', 18, 32400),
(201, '2026-01-01', 14, 20300), (201, '2026-02-01', 11, 15950),
(201, '2026-03-01', 19, 27550), (201, '2026-04-01', 21, 30450),
(202, '2026-01-01', 5, 16000), (202, '2026-02-01', 8, 25600),
(202, '2026-03-01', 7, 22400), (202, '2026-04-01', 9, 28800),
(301, '2026-01-01', 30, 5400), (301, '2026-02-01', 35, 6300),
(301, '2026-03-01', 28, 5040), (301, '2026-04-01', 40, 7200),
(302, '2026-01-01', 24, 2880), (302, '2026-02-01', 20, 2400),
(302, '2026-03-01', 32, 3840), (302, '2026-04-01', 36, 4320);
GO

/* 1. Rank products by total sales in each category and show the top three. */
WITH ProductTotals AS (
    SELECT
        p.ProductID,
        p.ProductName,
        c.CategoryName,
        SUM(ps.QuantitySold) AS TotalUnitsSold,
        SUM(ps.Revenue) AS TotalRevenue
    FROM dbo.ProductSales AS ps
    INNER JOIN dbo.Products AS p ON p.ProductID = ps.ProductID
    INNER JOIN dbo.Categories AS c ON c.CategoryID = p.CategoryID
    GROUP BY p.ProductID, p.ProductName, c.CategoryName
),
RankedProducts AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY CategoryName
            ORDER BY TotalUnitsSold DESC, ProductID
        ) AS CategoryRank
    FROM ProductTotals
)
SELECT CategoryName, ProductID, ProductName,
       TotalUnitsSold, TotalRevenue, CategoryRank
FROM RankedProducts
WHERE CategoryRank <= 3
ORDER BY CategoryName, CategoryRank;
GO

/* 2. Month-on-month sales change for each product using LAG and LEAD. */
WITH MonthlySales AS (
    SELECT
        ps.ProductID,
        p.ProductName,
        DATEFROMPARTS(YEAR(ps.SaleMonth), MONTH(ps.SaleMonth), 1) AS SalesMonth,
        SUM(ps.Revenue) AS MonthlyRevenue
    FROM dbo.ProductSales AS ps
    INNER JOIN dbo.Products AS p ON p.ProductID = ps.ProductID
    GROUP BY ps.ProductID, p.ProductName,
             DATEFROMPARTS(YEAR(ps.SaleMonth), MONTH(ps.SaleMonth), 1)
),
SalesMovement AS (
    SELECT *,
        LAG(MonthlyRevenue) OVER (
            PARTITION BY ProductID ORDER BY SalesMonth
        ) AS PreviousMonthRevenue,
        LEAD(MonthlyRevenue) OVER (
            PARTITION BY ProductID ORDER BY SalesMonth
        ) AS NextMonthRevenue
    FROM MonthlySales
)
SELECT
    ProductID,
    ProductName,
    SalesMonth,
    MonthlyRevenue,
    PreviousMonthRevenue,
    MonthlyRevenue - PreviousMonthRevenue AS ChangeFromPreviousMonth,
    NextMonthRevenue
FROM SalesMovement
ORDER BY ProductID, SalesMonth;
GO
