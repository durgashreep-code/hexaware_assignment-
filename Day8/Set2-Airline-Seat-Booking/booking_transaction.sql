/* Day 8 - Set 2: Airline Seat Booking | SQL Server 2025 */
IF DB_ID(N'Day8_AirlineBookingDB') IS NULL CREATE DATABASE Day8_AirlineBookingDB;
GO
USE Day8_AirlineBookingDB;
GO
IF OBJECT_ID(N'dbo.Bookings',N'U') IS NOT NULL DROP TABLE dbo.Bookings;
IF OBJECT_ID(N'dbo.Seats',N'U') IS NOT NULL DROP TABLE dbo.Seats;
IF OBJECT_ID(N'dbo.Flights',N'U') IS NOT NULL DROP TABLE dbo.Flights;
GO
CREATE TABLE dbo.Flights
(
 FlightID INT PRIMARY KEY,
 FlightNo VARCHAR(10) NOT NULL,
 RouteName NVARCHAR(60) NOT NULL
);
CREATE TABLE dbo.Seats
(
 SeatID INT IDENTITY(1,1) PRIMARY KEY,
 FlightID INT NOT NULL REFERENCES dbo.Flights(FlightID),
 SeatNo VARCHAR(5) NOT NULL,
 SeatStatus VARCHAR(12) NOT NULL CHECK(SeatStatus IN ('AVAILABLE','BOOKED')),
 CONSTRAINT UQ_Seat_Flight UNIQUE(FlightID,SeatNo)
);
CREATE TABLE dbo.Bookings
(
 BookingID INT IDENTITY(1,1) PRIMARY KEY,
 FlightID INT NOT NULL,
 SeatNo VARCHAR(5) NOT NULL,
 PassengerName NVARCHAR(60) NOT NULL,
 Fare DECIMAL(10,2) NOT NULL,
 BookingTime DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
 CONSTRAINT UQ_Booking_Flight_Seat UNIQUE(FlightID,SeatNo),
 CONSTRAINT FK_Booking_Seat FOREIGN KEY(FlightID,SeatNo)
  REFERENCES dbo.Seats(FlightID,SeatNo)
);
INSERT INTO dbo.Flights VALUES
(1,'HX101',N'Chennai - Delhi'),
(2,'HX202',N'Chennai - Bengaluru');
INSERT INTO dbo.Seats(FlightID,SeatNo,SeatStatus) VALUES
(1,'1A','AVAILABLE'),(1,'1B','AVAILABLE'),(1,'2A','AVAILABLE'),
(2,'1A','AVAILABLE'),(2,'1B','AVAILABLE');

-- Atomic booking: lock the selected seat while checking and changing it.
DECLARE @FlightID INT=1, @SeatNo VARCHAR(5)='1A',
        @PassengerName NVARCHAR(60)=N'Durgashree', @Fare DECIMAL(10,2)=6500.00;
BEGIN TRY
 BEGIN TRANSACTION;
 IF NOT EXISTS
 (
  SELECT 1 FROM dbo.Seats WITH(UPDLOCK,HOLDLOCK)
  WHERE FlightID=@FlightID AND SeatNo=@SeatNo AND SeatStatus='AVAILABLE'
 )
  THROW 51001,'Seat is unavailable or does not exist.',1;

 INSERT INTO dbo.Bookings(FlightID,SeatNo,PassengerName,Fare)
 VALUES(@FlightID,@SeatNo,@PassengerName,@Fare);

 UPDATE dbo.Seats SET SeatStatus='BOOKED'
 WHERE FlightID=@FlightID AND SeatNo=@SeatNo AND SeatStatus='AVAILABLE';

 IF @@ROWCOUNT<>1 THROW 51002,'Seat status update failed.',1;
 COMMIT TRANSACTION;
 PRINT 'Seat booked successfully.';
END TRY
BEGIN CATCH
 IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
 PRINT CONCAT('Booking failed: ',ERROR_MESSAGE());
END CATCH;
GO
SELECT * FROM dbo.Seats ORDER BY FlightID,SeatNo;
SELECT * FROM dbo.Bookings ORDER BY BookingID;
GO

/* Concurrency test:
   Use two SSMS query windows after the setup above.
   In both sessions, try to book FlightID=1, SeatNo='1B' for different passengers.
   Run the transaction below in Session A and pause before COMMIT; then run it in Session B.
   UPDLOCK + HOLDLOCK keeps the seat reservation locked until the transaction ends.
   Only one session should book the seat; the other sees it unavailable after waiting.
*/
-- Copy this test block into each session, changing the passenger name.
DECLARE @TestFlightID INT=1, @TestSeatNo VARCHAR(5)='1B',
        @TestPassenger NVARCHAR(60)=N'Session A', @TestFare DECIMAL(10,2)=5000;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
BEGIN TRY
 BEGIN TRANSACTION;
 IF NOT EXISTS(SELECT 1 FROM dbo.Seats WITH(UPDLOCK,HOLDLOCK)
   WHERE FlightID=@TestFlightID AND SeatNo=@TestSeatNo AND SeatStatus='AVAILABLE')
  THROW 51003,'Seat already booked by another session.',1;
 WAITFOR DELAY '00:00:08'; -- gives the second session time to request the same seat
 INSERT INTO dbo.Bookings(FlightID,SeatNo,PassengerName,Fare)
 VALUES(@TestFlightID,@TestSeatNo,@TestPassenger,@TestFare);
 UPDATE dbo.Seats SET SeatStatus='BOOKED'
 WHERE FlightID=@TestFlightID AND SeatNo=@TestSeatNo;
 COMMIT TRANSACTION;
 PRINT 'Concurrency test: booking committed.';
END TRY
BEGIN CATCH
 IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
 PRINT CONCAT('Concurrency test: ',ERROR_MESSAGE());
END CATCH;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
GO
