/* Day 6 - Set 3: Telecom Usage and Billing Reporting */
IF DB_ID('Day6_TelecomDB') IS NULL CREATE DATABASE Day6_TelecomDB;
GO
USE Day6_TelecomDB;
GO
IF OBJECT_ID('dbo.Call_Records','U') IS NOT NULL DROP TABLE dbo.Call_Records;
IF OBJECT_ID('dbo.Invoices','U') IS NOT NULL DROP TABLE dbo.Invoices;
IF OBJECT_ID('dbo.Subscribers','U') IS NOT NULL DROP TABLE dbo.Subscribers;
IF OBJECT_ID('dbo.Plans','U') IS NOT NULL DROP TABLE dbo.Plans;
GO
CREATE TABLE Plans(PlanID INT PRIMARY KEY,PlanName VARCHAR(60),DataLimitGB DECIMAL(8,2),MonthlyFee DECIMAL(10,2));
CREATE TABLE Subscribers(SubscriberID INT PRIMARY KEY,SubscriberName VARCHAR(80),Circle VARCHAR(40),PlanID INT,FOREIGN KEY(PlanID) REFERENCES Plans(PlanID));
CREATE TABLE Call_Records(RecordID INT PRIMARY KEY,SubscriberID INT,CallDate DATETIME2,DurationMinutes INT,DataUsedGB DECIMAL(8,2) NULL,CellTower VARCHAR(40),FOREIGN KEY(SubscriberID) REFERENCES Subscribers(SubscriberID));
CREATE TABLE Invoices(InvoiceID INT PRIMARY KEY,SubscriberID INT,InvoiceDate DATE,DueDate DATE,Amount DECIMAL(10,2),PaidDate DATE NULL,FOREIGN KEY(SubscriberID) REFERENCES Subscribers(SubscriberID));
GO
INSERT Plans VALUES(1,'Basic',2,199),(2,'Smart',10,399),(3,'Unlimited',50,699);
INSERT Subscribers VALUES(1,'Kiran','Chennai',1),(2,'Latha','Chennai',2),(3,'Manoj','Mumbai',2),(4,'Nisha','Bengaluru',3),(5,'Omar','Hyderabad',1),(6,'Pooja','Mumbai',3);
INSERT Call_Records VALUES
(1,1,'2026-12-01T09:10:00',5,1.2,'TOWER-A'),(2,1,'2026-12-01T10:30:00',8,1.1,'TOWER-A'),
(3,2,'2026-12-02T11:00:00',20,4.5,'TOWER-B'),(4,2,'2026-12-02T12:00:00',10,6.2,'TOWER-B'),
(5,3,'2026-12-03T13:00:00',15,3.0,'TOWER-C'),(6,3,'2026-12-03T14:00:00',12,2.5,'TOWER-C'),
(7,4,'2026-12-04T15:00:00',30,12.0,'TOWER-A'),(8,4,'2026-12-04T16:00:00',25,15.0,'TOWER-D'),
(9,5,'2026-12-05T17:00:00',4,NULL,'TOWER-D'),(10,6,'2026-12-06T18:00:00',18,20.0,'TOWER-B');
INSERT Invoices VALUES
(1,1,'2026-11-01','2026-11-15',199,'2026-11-12'),(2,2,'2026-11-01','2026-11-15',399,NULL),
(3,3,'2026-11-01','2026-11-15',399,'2026-11-14'),(4,4,'2026-12-01','2026-12-15',699,NULL),
(5,5,'2026-12-01','2026-12-15',199,NULL),(6,6,'2026-12-01','2026-12-15',699,'2026-12-10');
GO
-- 1. Total call minutes per plan
SELECT p.PlanName,SUM(cr.DurationMinutes) AS TotalCallMinutes FROM Plans p JOIN Subscribers s ON p.PlanID=s.PlanID
JOIN Call_Records cr ON s.SubscriberID=cr.SubscriberID GROUP BY p.PlanName;
-- 2. Subscribers exceeding their plan data limit (sum usage)
SELECT s.SubscriberID,s.SubscriberName,p.PlanName,p.DataLimitGB,SUM(cr.DataUsedGB) AS UsedGB
FROM Subscribers s JOIN Plans p ON s.PlanID=p.PlanID JOIN Call_Records cr ON s.SubscriberID=cr.SubscriberID
GROUP BY s.SubscriberID,s.SubscriberName,p.PlanName,p.DataLimitGB
HAVING SUM(cr.DataUsedGB)>p.DataLimitGB;
-- 3. Month-wise revenue
SELECT FORMAT(InvoiceDate,'yyyy-MM') AS RevenueMonth,SUM(Amount) AS Revenue FROM Invoices
GROUP BY FORMAT(InvoiceDate,'yyyy-MM') ORDER BY RevenueMonth;
-- 4. Invoices overdue by more than 15 days and unpaid
SELECT InvoiceID,SubscriberID,DueDate,Amount,DATEDIFF(DAY,DueDate,GETDATE()) AS DaysOverdue
FROM Invoices WHERE PaidDate IS NULL AND DATEDIFF(DAY,DueDate,GETDATE())>15;
-- 5. Subscribers with no usage
SELECT s.SubscriberID,s.SubscriberName FROM Subscribers s LEFT JOIN Call_Records cr ON s.SubscriberID=cr.SubscriberID
WHERE cr.RecordID IS NULL;
-- 6. ARPU by circle (monthly plan revenue / subscribers)
SELECT Circle,ROUND(AVG(p.MonthlyFee),2) AS ARPU FROM Subscribers s JOIN Plans p ON s.PlanID=p.PlanID GROUP BY Circle;
-- 7. Plan popularity
SELECT p.PlanName,COUNT(s.SubscriberID) AS SubscriberCount FROM Plans p LEFT JOIN Subscribers s ON p.PlanID=s.PlanID
GROUP BY p.PlanName ORDER BY SubscriberCount DESC;
-- 8. Top ten data consumers
SELECT TOP 10 s.SubscriberID,s.SubscriberName,SUM(cr.DataUsedGB) AS TotalDataGB
FROM Subscribers s JOIN Call_Records cr ON s.SubscriberID=cr.SubscriberID
GROUP BY s.SubscriberID,s.SubscriberName ORDER BY TotalDataGB DESC;
-- String/date functions: formatted invoice number and due-date status
SELECT InvoiceID,CONCAT('INV-',FORMAT(InvoiceID,'000000')) AS FormattedInvoiceNumber,
 CASE WHEN PaidDate IS NOT NULL THEN 'Paid'
 WHEN DueDate<CAST(GETDATE() AS DATE) THEN 'Overdue'
 ELSE 'Due Soon' END AS DueDateStatus FROM Invoices;
-- NULL effect on SUM and AVG: NULL is ignored, not counted as zero.
SELECT COUNT(*) AS UsageRows,COUNT(DataUsedGB) AS RowsWithUsage,
 SUM(DataUsedGB) AS TotalUsageGB,AVG(DataUsedGB) AS AverageUsageGB FROM Call_Records;
