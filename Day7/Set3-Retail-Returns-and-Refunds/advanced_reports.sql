/* Day 7 - Set 3: Retail Returns and Refunds | isolated database Day7_RetailReturnsDB */
IF DB_ID(N'Day7_RetailReturnsDB') IS NULL CREATE DATABASE Day7_RetailReturnsDB;
GO
USE Day7_RetailReturnsDB;
GO
DROP TABLE IF EXISTS ReturnFeedback, Refunds, Returns, Sales, Employees, Stores, Products, Customers;
GO
CREATE TABLE Customers(CustomerID int PRIMARY KEY,CustomerName nvarchar(80));
CREATE TABLE Products(ProductID int PRIMARY KEY,ProductName nvarchar(80));
CREATE TABLE Stores(StoreID int PRIMARY KEY,StoreName nvarchar(80),Region nvarchar(30));
CREATE TABLE Employees(EmployeeID int PRIMARY KEY,EmployeeName nvarchar(80),ManagerID int NULL REFERENCES Employees(EmployeeID));
CREATE TABLE Sales(SaleID int PRIMARY KEY,ProductID int REFERENCES Products(ProductID),CustomerID int REFERENCES Customers(CustomerID),StoreID int REFERENCES Stores(StoreID),Quantity int,SaleDate date);
CREATE TABLE Returns(ReturnID int PRIMARY KEY,SaleID int REFERENCES Sales(SaleID),ReturnDate date,Reason nvarchar(100));
CREATE TABLE Refunds(RefundID int PRIMARY KEY,ReturnID int REFERENCES Returns(ReturnID),RefundDate date,RefundAmount decimal(10,2));
CREATE TABLE ReturnFeedback(FeedbackID int PRIMARY KEY,ReturnID int REFERENCES Returns(ReturnID),Rating int,Comments nvarchar(200));
INSERT Customers VALUES(1,N'Asha'),(2,N'Bala'),(3,N'Chitra'),(4,N'Dinesh');
INSERT Products VALUES(1,N'Headphones'),(2,N'Keyboard'),(3,N'Backpack'),(4,N'Monitor');
INSERT Stores VALUES(1,N'Chennai Central',N'South'),(2,N'Bengaluru Mall',N'South'),(3,N'Mumbai High Street',N'West'),(4,N'Pune Plaza',N'West');
INSERT Employees VALUES(1,N'Kiran',NULL),(2,N'Maya',1),(3,N'Rohit',1),(4,N'Sana',2);
INSERT Sales VALUES(1,1,1,1,10,'2026-11-01'),(2,1,2,1,10,'2026-11-02'),(3,2,1,2,20,'2026-11-03'),(4,3,3,3,10,'2026-11-04'),(5,4,4,4,5,'2026-11-05'),(6,2,2,1,10,'2026-11-06');
INSERT Returns VALUES(1,1,'2026-11-10',N'Defective'),(2,2,'2026-11-11',N'Changed mind'),(3,3,'2026-11-12',N'Damaged'),(4,5,'2026-11-13',N'Wrong item');
INSERT Refunds VALUES(1,1,'2026-11-12',1200),(2,3,'2026-11-15',800),(3,4,'2026-11-16',2500);
INSERT ReturnFeedback VALUES(1,1,2,N'Not working'),(2,2,3,N'Late response'),(3,3,1,N'Damaged on arrival');
GO
-- 1. Products with return rate above 10 percent.
SELECT p.ProductName,SUM(s.Quantity) UnitsSold,COUNT(DISTINCT r.ReturnID) ReturnCount,100.0*COUNT(DISTINCT r.ReturnID)/NULLIF(COUNT(DISTINCT s.SaleID),0) ReturnRatePercent
FROM Products p JOIN Sales s ON s.ProductID=p.ProductID LEFT JOIN Returns r ON r.SaleID=s.SaleID GROUP BY p.ProductName HAVING 100.0*COUNT(DISTINCT r.ReturnID)/NULLIF(COUNT(DISTINCT s.SaleID),0)>10;
-- 2. Customers with returns but no refund: NOT EXISTS avoids NULL issues.
SELECT DISTINCT c.CustomerName FROM Customers c JOIN Sales s ON s.CustomerID=c.CustomerID JOIN Returns r ON r.SaleID=s.SaleID WHERE NOT EXISTS(SELECT 1 FROM Refunds f WHERE f.ReturnID=r.ReturnID);
-- 3. Stores with highest refund value.
SELECT TOP(1) WITH TIES st.StoreName,SUM(f.RefundAmount) TotalRefund FROM Stores st JOIN Sales s ON s.StoreID=st.StoreID JOIN Returns r ON r.SaleID=s.SaleID JOIN Refunds f ON f.ReturnID=r.ReturnID GROUP BY st.StoreName ORDER BY SUM(f.RefundAmount) DESC;
-- 4. Employees and managers: self join.
SELECT e.EmployeeName,COALESCE(m.EmployeeName,N'No manager') ManagerName FROM Employees e LEFT JOIN Employees m ON m.EmployeeID=e.ManagerID;
-- 5. All stores with refund totals including zero-refund stores: LEFT JOIN.
SELECT st.StoreName,COALESCE(SUM(f.RefundAmount),0) RefundTotal FROM Stores st LEFT JOIN Sales s ON s.StoreID=st.StoreID LEFT JOIN Returns r ON r.SaleID=s.SaleID LEFT JOIN Refunds f ON f.ReturnID=r.ReturnID GROUP BY st.StoreName;
-- 6. Returns with customer and product details: INNER JOIN.
SELECT r.ReturnID,c.CustomerName,p.ProductName,r.Reason FROM Returns r JOIN Sales s ON s.SaleID=r.SaleID JOIN Customers c ON c.CustomerID=s.CustomerID JOIN Products p ON p.ProductID=s.ProductID;
-- 7. All products and any sales: LEFT JOIN.
SELECT p.ProductName,s.SaleID FROM Products p LEFT JOIN Sales s ON s.ProductID=p.ProductID;
-- 8. Returns and feedback, including returns without feedback: LEFT JOIN.
SELECT r.ReturnID,f.Rating,f.Comments FROM Returns r LEFT JOIN ReturnFeedback f ON f.ReturnID=r.ReturnID;
-- 9. Stores and returns, retaining unmatched rows from both sides: FULL OUTER JOIN.
SELECT st.StoreName,r.ReturnID FROM Stores st FULL OUTER JOIN Sales s ON s.StoreID=st.StoreID FULL OUTER JOIN Returns r ON r.SaleID=s.SaleID;
-- 10. Customer return counts.
SELECT c.CustomerName,COUNT(r.ReturnID) ReturnCount FROM Customers c LEFT JOIN Sales s ON s.CustomerID=c.CustomerID LEFT JOIN Returns r ON r.SaleID=s.SaleID GROUP BY c.CustomerName;
-- IN and NOT IN demonstration. This subquery deliberately includes NULL; NOT IN returns no rows because comparisons become UNKNOWN.
SELECT CustomerName FROM Customers WHERE CustomerID NOT IN (SELECT CAST(NULL AS int) UNION SELECT CustomerID FROM Sales WHERE StoreID=1);
-- Correct NULL-safe alternative.
SELECT c.CustomerName FROM Customers c WHERE NOT EXISTS(SELECT 1 FROM Sales s WHERE s.CustomerID=c.CustomerID AND s.StoreID=1);
-- ANY and ALL: compare store refunds with other stores in the same region.
WITH StoreRefunds AS(SELECT st.StoreID,st.StoreName,st.Region,COALESCE(SUM(f.RefundAmount),0) RefundTotal FROM Stores st LEFT JOIN Sales s ON s.StoreID=st.StoreID LEFT JOIN Returns r ON r.SaleID=s.SaleID LEFT JOIN Refunds f ON f.ReturnID=r.ReturnID GROUP BY st.StoreID,st.StoreName,st.Region)
SELECT a.StoreName,a.RefundTotal FROM StoreRefunds a WHERE a.RefundTotal>ANY(SELECT b.RefundTotal FROM StoreRefunds b WHERE b.Region=a.Region AND b.StoreID<>a.StoreID);
WITH StoreRefunds AS(SELECT st.StoreID,st.StoreName,st.Region,COALESCE(SUM(f.RefundAmount),0) RefundTotal FROM Stores st LEFT JOIN Sales s ON s.StoreID=st.StoreID LEFT JOIN Returns r ON r.SaleID=s.SaleID LEFT JOIN Refunds f ON f.ReturnID=r.ReturnID GROUP BY st.StoreID,st.StoreName,st.Region)
SELECT a.StoreName,a.RefundTotal FROM StoreRefunds a WHERE a.RefundTotal>=ALL(SELECT b.RefundTotal FROM StoreRefunds b WHERE b.Region=a.Region AND b.StoreID<>a.StoreID);
-- Nested subquery 1: customers whose return count exceeds the average customer return count.
SELECT CustomerName FROM Customers WHERE CustomerID IN(SELECT CustomerID FROM Sales WHERE SaleID IN(SELECT SaleID FROM Returns) GROUP BY CustomerID HAVING COUNT(*)>(SELECT AVG(ReturnCount*1.0) FROM(SELECT COUNT(r.ReturnID) ReturnCount FROM Customers c LEFT JOIN Sales s ON s.CustomerID=c.CustomerID LEFT JOIN Returns r ON r.SaleID=s.SaleID GROUP BY c.CustomerID)x));
-- Nested subquery 2: products with sales quantity above the average product quantity.
SELECT ProductName FROM Products WHERE ProductID IN(SELECT ProductID FROM Sales GROUP BY ProductID HAVING SUM(Quantity)>(SELECT AVG(ProductQty*1.0) FROM(SELECT SUM(Quantity) ProductQty FROM Sales GROUP BY ProductID)y));
GO