/* Day 8 - Set 1: Bank Funds Transfer | SQL Server 2025 */
IF DB_ID(N'Day8_BankTransferDB') IS NULL CREATE DATABASE Day8_BankTransferDB;
GO
USE Day8_BankTransferDB;
GO
IF OBJECT_ID(N'dbo.TransferLog', N'U') IS NOT NULL DROP TABLE dbo.TransferLog;
IF OBJECT_ID(N'dbo.Accounts', N'U') IS NOT NULL DROP TABLE dbo.Accounts;
GO
CREATE TABLE dbo.Accounts
(
 AccountID INT PRIMARY KEY,
 AccountHolder NVARCHAR(60) NOT NULL,
 Balance DECIMAL(12,2) NOT NULL CHECK (Balance >= 0),
 AccountStatus VARCHAR(10) NOT NULL CHECK (AccountStatus IN ('ACTIVE','BLOCKED'))
);
CREATE TABLE dbo.TransferLog
(
 TransferID INT IDENTITY(1,1) PRIMARY KEY,
 FromAccount INT NOT NULL,
 ToAccount INT NOT NULL,
 Amount DECIMAL(12,2) NOT NULL,
 TransferDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
 Status VARCHAR(20) NOT NULL
);
INSERT INTO dbo.Accounts VALUES
(101,N'Asha',10000.00,'ACTIVE'),
(102,N'Bala',5000.00,'ACTIVE'),
(103,N'Charan',2000.00,'BLOCKED');

-- 1. Successful transfer with validation and error handling.
DECLARE @FromAccount INT=101, @ToAccount INT=102, @Amount DECIMAL(12,2)=1500.00;
BEGIN TRY
 BEGIN TRANSACTION;
 IF @Amount<=0 THROW 50001,'Transfer amount must be greater than zero.',1;
 IF NOT EXISTS(SELECT 1 FROM dbo.Accounts WHERE AccountID=@FromAccount AND AccountStatus='ACTIVE')
  THROW 50002,'Debit account is missing or inactive.',1;
 IF NOT EXISTS(SELECT 1 FROM dbo.Accounts WHERE AccountID=@ToAccount AND AccountStatus='ACTIVE')
  THROW 50003,'Credit account is missing or inactive.',1;
 IF (SELECT Balance FROM dbo.Accounts WHERE AccountID=@FromAccount)<@Amount
  THROW 50004,'Insufficient balance.',1;
 UPDATE dbo.Accounts SET Balance=Balance-@Amount WHERE AccountID=@FromAccount;
 UPDATE dbo.Accounts SET Balance=Balance+@Amount WHERE AccountID=@ToAccount;
 INSERT INTO dbo.TransferLog(FromAccount,ToAccount,Amount,Status)
 VALUES(@FromAccount,@ToAccount,@Amount,'SUCCESS');
 COMMIT TRANSACTION;
 PRINT 'Transfer completed successfully.';
END TRY
BEGIN CATCH
 IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
 PRINT CONCAT('Transfer failed: ',ERROR_MESSAGE());
END CATCH;
GO
SELECT * FROM dbo.Accounts ORDER BY AccountID;
GO

-- 2. Deliberate failure after debit; rollback must restore the balance.
DECLARE @BeforeDebit DECIMAL(12,2)=(SELECT Balance FROM dbo.Accounts WHERE AccountID=101);
BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Accounts SET Balance=Balance-500.00 WHERE AccountID=101;
 THROW 50010,'Deliberate failure after debit for rollback demonstration.',1;
 COMMIT TRANSACTION;
END TRY
BEGIN CATCH
 IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
 PRINT CONCAT('Expected failure: ',ERROR_MESSAGE());
END CATCH;
SELECT @BeforeDebit AS BalanceBeforeFailure, Balance AS BalanceAfterRollback,
 CASE WHEN Balance=@BeforeDebit THEN 'ROLLBACK VERIFIED' ELSE 'CHECK REQUIRED' END AS RollbackEvidence
FROM dbo.Accounts WHERE AccountID=101;
GO

-- 3. Savepoint: roll back only fee posting while retaining the transfer.
BEGIN TRY
 BEGIN TRANSACTION;
 UPDATE dbo.Accounts SET Balance=Balance-100.00 WHERE AccountID=101;
 UPDATE dbo.Accounts SET Balance=Balance+100.00 WHERE AccountID=102;
 SAVE TRANSACTION BeforeFee;
 UPDATE dbo.Accounts SET Balance=Balance-25.00 WHERE AccountID=101;
 ROLLBACK TRANSACTION BeforeFee;
 INSERT INTO dbo.TransferLog(FromAccount,ToAccount,Amount,Status)
 VALUES(101,102,100.00,'SUCCESS_NO_FEE');
 COMMIT TRANSACTION;
 PRINT 'Transfer retained; fee posting rolled back to savepoint.';
END TRY
BEGIN CATCH
 IF XACT_STATE()<>0 ROLLBACK TRANSACTION;
 PRINT CONCAT('Savepoint demonstration failed: ',ERROR_MESSAGE());
END CATCH;
SELECT * FROM dbo.Accounts ORDER BY AccountID;
SELECT * FROM dbo.TransferLog ORDER BY TransferID;
GO
