/* Day 7 - Set 1: Logistics Shipment Analysis
   Isolated practice database: Day7_LogisticsDB
   Re-runnable setup; does not modify earlier assignment databases. */
IF DB_ID(N'Day7_LogisticsDB') IS NULL CREATE DATABASE Day7_LogisticsDB;
GO
USE Day7_LogisticsDB;
GO
DROP TABLE IF EXISTS DeliveryEvents, Shipments, Employees, Hubs, Carriers, Customers;
GO
CREATE TABLE Customers(CustomerID int PRIMARY KEY, CustomerName nvarchar(80) NOT NULL);
CREATE TABLE Carriers(CarrierID int PRIMARY KEY, CarrierName nvarchar(80) NOT NULL);
CREATE TABLE Hubs(HubID int PRIMARY KEY, HubName nvarchar(80) NOT NULL, City nvarchar(60) NOT NULL);
CREATE TABLE Employees(EmployeeID int PRIMARY KEY, EmployeeName nvarchar(80) NOT NULL, SupervisorID int NULL REFERENCES Employees(EmployeeID));
CREATE TABLE Shipments(ShipmentID int PRIMARY KEY, CustomerID int NOT NULL REFERENCES Customers(CustomerID), CarrierID int NOT NULL REFERENCES Carriers(CarrierID), OriginHubID int NOT NULL REFERENCES Hubs(HubID), DestinationHubID int NOT NULL REFERENCES Hubs(HubID), EmployeeID int NOT NULL REFERENCES Employees(EmployeeID), ShipDate date NOT NULL, DeliveryDate date NULL, ShippingCost decimal(10,2) NOT NULL, Status varchar(20) NOT NULL);
CREATE TABLE DeliveryEvents(EventID int PRIMARY KEY, ShipmentID int NOT NULL REFERENCES Shipments(ShipmentID), EventDate datetime2 NOT NULL, EventType varchar(30) NOT NULL, EventNote nvarchar(200) NULL);
INSERT Customers VALUES (1,N'Apex Retail'),(2,N'BlueSky Foods'),(3,N'City Mart'),(4,N'Delta Stores');
INSERT Carriers VALUES (1,N'FastTrack'),(2,N'RoadRunner'),(3,N'SkyShip');
INSERT Hubs VALUES (1,N'Chennai Hub',N'Chennai'),(2,N'Bengaluru Hub',N'Bengaluru'),(3,N'Mumbai Hub',N'Mumbai'),(4,N'Kochi Hub',N'Kochi');
INSERT Employees VALUES (1,N'Ravi',NULL),(2,N'Meena',1),(3,N'Arun',1),(4,N'Priya',2);
INSERT Shipments VALUES
(101,1,1,1,2,2,'2026-12-01','2026-12-05',850,'Delivered'),
(102,2,2,2,3,3,'2026-12-02','2026-12-04',1200,'Delivered'),
(103,1,1,1,3,2,'2026-12-03','2026-12-09',950,'Delayed'),
(104,3,3,3,1,4,'2026-12-04','2026-12-06',1500,'Delivered'),
(105,4,2,2,1,3,'2026-12-05',NULL,700,'InTransit'),
(106,2,1,1,4,2,'2026-12-06','2026-12-10',1100,'Delayed'),
(107,3,3,3,2,4,'2026-12-07','2026-12-08',600,'Delivered');
INSERT DeliveryEvents VALUES
(1,101,'2026-12-01T09:00:00','PickedUp',N'Collected'),
(2,101,'2026-12-05T14:00:00','Delivered',N'Signed'),
(3,103,'2026-12-03T10:00:00','PickedUp',N'Collected'),
(4,103,'2026-12-08T16:00:00','Delivered',N'Late delivery'),
(5,106,'2026-12-06T11:00:00','PickedUp',N'Collected'),
(6,106,'2026-12-10T15:00:00','Delivered',N'Late delivery');
GO
-- 1. Shipments delayed by more than two days: INNER JOIN to required carrier and hub details.
SELECT s.ShipmentID,c.CarrierName,h.HubName AS DestinationHub,DATEDIFF(day,s.ShipDate,s.DeliveryDate) AS TransitDays
FROM Shipments s INNER JOIN Carriers c ON c.CarrierID=s.CarrierID INNER JOIN Hubs h ON h.HubID=s.DestinationHubID
WHERE s.DeliveryDate IS NOT NULL AND DATEDIFF(day,s.ShipDate,s.DeliveryDate)>2;
-- 2. Hubs with no outbound shipments: LEFT JOIN retains hubs without a match.
SELECT h.HubID,h.HubName FROM Hubs h LEFT JOIN Shipments s ON s.OriginHubID=h.HubID WHERE s.ShipmentID IS NULL;
-- 3. Employees and supervisors: self join matches employee to another row in Employees.
SELECT e.EmployeeName,COALESCE(m.EmployeeName,N'No supervisor') AS SupervisorName FROM Employees e LEFT JOIN Employees m ON m.EmployeeID=e.SupervisorID;
-- 4. Shipment, customer and carrier details: INNER JOIN because each shipment must have both.
SELECT s.ShipmentID,cu.CustomerName,c.CarrierName,s.Status,s.ShippingCost FROM Shipments s JOIN Customers cu ON cu.CustomerID=s.CustomerID JOIN Carriers c ON c.CarrierID=s.CarrierID;
-- 5. All hubs and any shipments originating there: LEFT JOIN preserves empty hubs.
SELECT h.HubName,s.ShipmentID FROM Hubs h LEFT JOIN Shipments s ON s.OriginHubID=h.HubID ORDER BY h.HubID,s.ShipmentID;
-- 6. Every carrier and any shipment handled: LEFT JOIN retains carriers with zero shipments.
SELECT c.CarrierName,s.ShipmentID FROM Carriers c LEFT JOIN Shipments s ON s.CarrierID=c.CarrierID;
-- 7. All hubs and shipment destinations, including unmatched rows from either side: FULL JOIN.
SELECT h.HubName,s.ShipmentID FROM Hubs h FULL OUTER JOIN Shipments s ON s.DestinationHubID=h.HubID;
-- 8. Shipments with delivery-event details: LEFT JOIN also shows shipments with no events.
SELECT s.ShipmentID,e.EventType,e.EventDate FROM Shipments s LEFT JOIN DeliveryEvents e ON e.ShipmentID=s.ShipmentID ORDER BY s.ShipmentID,e.EventDate;
-- 9. Customers who shipped to every hub: NOT EXISTS relational-division pattern.
SELECT cu.CustomerID,cu.CustomerName FROM Customers cu WHERE NOT EXISTS (SELECT 1 FROM Hubs h WHERE NOT EXISTS (SELECT 1 FROM Shipments s WHERE s.CustomerID=cu.CustomerID AND s.DestinationHubID=h.HubID));
-- 10. Shipment rows with origin and destination names: two INNER JOINs to the same Hub table.
SELECT s.ShipmentID,o.HubName AS OriginHub,d.HubName AS DestinationHub FROM Shipments s JOIN Hubs o ON o.HubID=s.OriginHubID JOIN Hubs d ON d.HubID=s.DestinationHubID;
-- Subqueries: IN, EXISTS, ANY and ALL.
SELECT CustomerName FROM Customers WHERE CustomerID IN (SELECT CustomerID FROM Shipments WHERE ShippingCost>900);
SELECT c.CarrierName FROM Carriers c WHERE EXISTS (SELECT 1 FROM Shipments s WHERE s.CarrierID=c.CarrierID);
SELECT CarrierName FROM Carriers WHERE CarrierID IN (SELECT CarrierID FROM Shipments GROUP BY CarrierID HAVING AVG(CAST(DATEDIFF(day,ShipDate,DeliveryDate) AS decimal(10,2))) > (SELECT AVG(CAST(DATEDIFF(day,ShipDate,DeliveryDate) AS decimal(10,2))) FROM Shipments WHERE DeliveryDate IS NOT NULL));
SELECT ShipmentID,ShippingCost FROM Shipments WHERE ShippingCost > ANY (SELECT ShippingCost FROM Shipments WHERE CarrierID=2);
SELECT ShipmentID,ShippingCost FROM Shipments WHERE ShippingCost >= ALL (SELECT ShippingCost FROM Shipments WHERE CarrierID=1);
-- Rewrite example A: IN subquery and equivalent JOIN.
SELECT CustomerName FROM Customers WHERE CustomerID IN (SELECT CustomerID FROM Shipments WHERE Status='Delayed');
SELECT DISTINCT cu.CustomerName FROM Customers cu JOIN Shipments s ON s.CustomerID=cu.CustomerID WHERE s.Status='Delayed';
-- Rewrite example B: EXISTS and equivalent JOIN.
SELECT CarrierName FROM Carriers c WHERE EXISTS (SELECT 1 FROM Shipments s WHERE s.CarrierID=c.CarrierID AND s.Status='Delayed');
SELECT DISTINCT c.CarrierName FROM Carriers c JOIN Shipments s ON s.CarrierID=c.CarrierID WHERE s.Status='Delayed';
-- Nested subquery: second-highest distinct shipping cost per hub (destination).
SELECT h.HubName,(SELECT MAX(s1.ShippingCost) FROM Shipments s1 WHERE s1.DestinationHubID=h.HubID AND s1.ShippingCost < (SELECT MAX(s2.ShippingCost) FROM Shipments s2 WHERE s2.DestinationHubID=h.HubID)) AS SecondHighestCost
FROM Hubs h WHERE EXISTS (SELECT 1 FROM Shipments sx WHERE sx.DestinationHubID=h.HubID);
GO