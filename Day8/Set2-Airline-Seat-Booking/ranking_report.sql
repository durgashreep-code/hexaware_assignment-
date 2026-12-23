/* Day 8 - Set 2: Fare ranking and running revenue */
USE Day8_AirlineBookingDB;
GO
-- Add sample fare records for ranking practice.
IF OBJECT_ID(N'dbo.FareSales',N'U') IS NOT NULL DROP TABLE dbo.FareSales;
GO
CREATE TABLE dbo.FareSales
(
 SaleID INT IDENTITY(1,1) PRIMARY KEY,
 FlightID INT NOT NULL REFERENCES dbo.Flights(FlightID),
 PassengerName NVARCHAR(60) NOT NULL,
 SaleDate DATE NOT NULL,
 Fare DECIMAL(10,2) NOT NULL
);
INSERT INTO dbo.FareSales(FlightID,PassengerName,SaleDate,Fare)
VALUES
(1,N'Asha','2026-12-01',6500),(1,N'Bala','2026-12-02',7200),
(1,N'Charan','2026-12-03',7200),(1,N'Diya','2026-12-05',5900),
(2,N'Esha','2026-12-01',4200),(2,N'Farhan','2026-12-04',4800),
(2,N'Gita','2026-12-06',4800);
GO
-- RANK leaves gaps after ties; DENSE_RANK does not.
SELECT f.FlightNo,s.PassengerName,s.Fare,
 RANK() OVER(PARTITION BY s.FlightID ORDER BY s.Fare DESC) AS FareRank,
 DENSE_RANK() OVER(PARTITION BY s.FlightID ORDER BY s.Fare DESC) AS DenseFareRank
FROM dbo.FareSales s
JOIN dbo.Flights f ON f.FlightID=s.FlightID
ORDER BY f.FlightNo,s.Fare DESC,s.PassengerName;
GO
-- CTE with running total revenue per flight.
;WITH FlightRevenue AS
(
 SELECT s.SaleID,s.FlightID,f.FlightNo,s.SaleDate,s.PassengerName,s.Fare,
  SUM(s.Fare) OVER
   (PARTITION BY s.FlightID ORDER BY s.SaleDate,s.SaleID
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningRevenue
 FROM dbo.FareSales s
 JOIN dbo.Flights f ON f.FlightID=s.FlightID
)
SELECT FlightNo,SaleDate,PassengerName,Fare,RunningRevenue
FROM FlightRevenue
ORDER BY FlightNo,SaleDate,SaleID;
GO
