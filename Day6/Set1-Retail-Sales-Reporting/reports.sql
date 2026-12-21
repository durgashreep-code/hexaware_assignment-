/* Day 6 - Set 1: Retail Sales Reporting
   Run the complete script in SSMS. Uses its own database. */
IF DB_ID('Day6_RetailReportingDB') IS NULL CREATE DATABASE Day6_RetailReportingDB;
GO
USE Day6_RetailReportingDB;
GO
IF OBJECT_ID('dbo.Order_Items','U') IS NOT NULL DROP TABLE dbo.Order_Items;
IF OBJECT_ID('dbo.Orders','U') IS NOT NULL DROP TABLE dbo.Orders;
IF OBJECT_ID('dbo.Products','U') IS NOT NULL DROP TABLE dbo.Products;
IF OBJECT_ID('dbo.Customers','U') IS NOT NULL DROP TABLE dbo.Customers;
GO
CREATE TABLE Customers(CustomerID INT PRIMARY KEY, CustomerName VARCHAR(80), City VARCHAR(50), Email VARCHAR(100));
CREATE TABLE Products(ProductID INT PRIMARY KEY, ProductName VARCHAR(80), Category VARCHAR(40), Price DECIMAL(10,2));
CREATE TABLE Orders(OrderID INT PRIMARY KEY, CustomerID INT NOT NULL, OrderDate DATE NOT NULL, PaymentStatus VARCHAR(20), FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID));
CREATE TABLE Order_Items(ItemID INT PRIMARY KEY, OrderID INT NOT NULL, ProductID INT NOT NULL, Quantity INT NOT NULL CHECK(Quantity>0), UnitPrice DECIMAL(10,2) NOT NULL, FOREIGN KEY(OrderID) REFERENCES Orders(OrderID), FOREIGN KEY(ProductID) REFERENCES Products(ProductID));
GO
INSERT Customers VALUES
(1,'Asha Kumar','Chennai','asha@mail.com'),(2,'Ravi Shah','Mumbai','ravi@mail.com'),(3,'Meena Das','Chennai','meena@mail.com'),(4,'John Paul','Bengaluru','john@mail.com'),(5,'Sara Khan','Pune','sara@mail.com'),(6,'Arun Raj','Hyderabad','arun@mail.com');
INSERT Products VALUES
(101,'Wireless Mouse','Accessories',599),(102,'Keyboard','Accessories',999),(103,'Monitor','Electronics',8999),(104,'USB Hub','Accessories',799),(105,'Laptop Stand','Furniture',1299),(106,'Webcam','Electronics',2499);
INSERT Orders VALUES
(1001,1,'2026-11-02','Paid'),(1002,1,'2026-11-10','Paid'),(1003,1,'2026-12-01','Pending'),(1004,1,'2026-12-10','Paid'),
(1005,2,'2026-11-05','Paid'),(1006,2,'2026-12-03','Paid'),(1007,3,'2026-11-12','Paid'),(1008,3,'2026-12-12','Pending'),
(1009,4,'2026-12-14','Paid'),(1010,5,'2026-12-15','Paid');
INSERT Order_Items VALUES
(1,1001,101,2,599),(2,1001,102,1,999),(3,1002,103,1,8999),(4,1003,104,2,799),
(5,1004,105,1,1299),(6,1004,106,1,2499),(7,1005,101,3,599),(8,1005,104,1,799),
(9,1006,103,1,8999),(10,1007,102,2,999),(11,1008,106,1,2499),(12,1009,104,2,799),(13,1010,105,1,1299);
GO
-- 1. Top five products by revenue
SELECT TOP 5 p.ProductID,p.ProductName,SUM(oi.Quantity*oi.UnitPrice) AS Revenue
FROM Products p JOIN Order_Items oi ON p.ProductID=oi.ProductID
GROUP BY p.ProductID,p.ProductName ORDER BY Revenue DESC;
-- 2. Month-wise sales
SELECT FORMAT(o.OrderDate,'yyyy-MM') AS SalesMonth,SUM(oi.Quantity*oi.UnitPrice) AS TotalSales
FROM Orders o JOIN Order_Items oi ON o.OrderID=oi.OrderID
GROUP BY FORMAT(o.OrderDate,'yyyy-MM') ORDER BY SalesMonth;
-- 3. Customers with more than three orders
SELECT c.CustomerID,c.CustomerName,COUNT(o.OrderID) AS OrderCount
FROM Customers c JOIN Orders o ON c.CustomerID=o.CustomerID
GROUP BY c.CustomerID,c.CustomerName HAVING COUNT(o.OrderID)>3;
-- 4. Average basket value by city
WITH OrderTotals AS (SELECT o.OrderID,o.CustomerID,SUM(oi.Quantity*oi.UnitPrice) AS BasketValue
 FROM Orders o JOIN Order_Items oi ON o.OrderID=oi.OrderID GROUP BY o.OrderID,o.CustomerID)
SELECT c.City,ROUND(AVG(ot.BasketValue),2) AS AverageBasketValue
FROM OrderTotals ot JOIN Customers c ON ot.CustomerID=c.CustomerID GROUP BY c.City;
-- 5. Orders without payment (LEFT JOIN)
SELECT o.OrderID,o.OrderDate,o.PaymentStatus
FROM Orders o LEFT JOIN Order_Items oi ON o.OrderID=oi.OrderID
WHERE o.PaymentStatus IS NULL OR o.PaymentStatus<>'Paid'
GROUP BY o.OrderID,o.OrderDate,o.PaymentStatus;
-- 6. Customers with no orders
SELECT c.CustomerID,c.CustomerName FROM Customers c
LEFT JOIN Orders o ON c.CustomerID=o.CustomerID WHERE o.OrderID IS NULL;
-- 7. Product-category revenue share
WITH CategorySales AS (SELECT p.Category,SUM(oi.Quantity*oi.UnitPrice) AS Revenue
 FROM Products p JOIN Order_Items oi ON p.ProductID=oi.ProductID GROUP BY p.Category)
SELECT Category,Revenue,ROUND(100.0*Revenue/NULLIF(SUM(Revenue) OVER(),0),2) AS RevenueSharePercent
FROM CategorySales ORDER BY Revenue DESC;
-- 8. Highest-sales day
SELECT TOP 1 o.OrderDate,SUM(oi.Quantity*oi.UnitPrice) AS DailySales
FROM Orders o JOIN Order_Items oi ON o.OrderID=oi.OrderID
GROUP BY o.OrderDate ORDER BY DailySales DESC;
-- Customer-friendly output using UPPER, CONCAT, DATEDIFF, FORMAT and ROUND
SELECT c.CustomerID,UPPER(c.CustomerName) AS CustomerName,
 CONCAT(c.City,' | ',c.Email) AS CustomerDetails,
 FORMAT(MAX(o.OrderDate),'dd-MMM-yyyy') AS LastOrderDate,
 DATEDIFF(DAY,MAX(o.OrderDate),CAST(GETDATE() AS DATE)) AS DaysSinceLastOrder,
 ROUND(AVG(x.BasketValue),2) AS AverageBasketValue
FROM Customers c LEFT JOIN Orders o ON c.CustomerID=o.CustomerID
LEFT JOIN (SELECT OrderID,SUM(Quantity*UnitPrice) BasketValue FROM Order_Items GROUP BY OrderID) x ON o.OrderID=x.OrderID
GROUP BY c.CustomerID,c.CustomerName,c.City,c.Email;
-- NULL behaviour example: COUNT(*) counts rows; COUNT(column) skips NULL; AVG skips NULL.
DECLARE @NullDemo TABLE(CustomerID INT, UsageAmount DECIMAL(10,2));
INSERT @NullDemo VALUES(1,100),(2,NULL),(3,200);
SELECT COUNT(*) AS AllRows,COUNT(UsageAmount) AS NonNullValues,AVG(UsageAmount) AS AverageIgnoringNull
FROM @NullDemo;
