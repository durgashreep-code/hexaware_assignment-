/* Monthly statement using CTE, ROW_NUMBER and LAG */
USE Day8_BankTransferDB;
GO
IF OBJECT_ID(N'dbo.AccountTransactions',N'U') IS NOT NULL DROP TABLE dbo.AccountTransactions;
GO
CREATE TABLE dbo.AccountTransactions
(
 TransactionID INT IDENTITY(1,1) PRIMARY KEY,
 AccountID INT NOT NULL,
 TransactionDate DATE NOT NULL,
 Description NVARCHAR(80) NOT NULL,
 Amount DECIMAL(12,2) NOT NULL,
 BalanceAfter DECIMAL(12,2) NOT NULL
);
INSERT INTO dbo.AccountTransactions(AccountID,TransactionDate,Description,Amount,BalanceAfter)
VALUES
(101,'2026-12-01',N'Opening balance',0,10000),
(101,'2026-12-05',N'Online transfer',-1500,8500),
(101,'2026-12-10',N'Cash deposit',2000,10500),
(101,'2026-12-15',N'Utility payment',-750,9750),
(102,'2026-12-01',N'Opening balance',0,5000),
(102,'2026-12-05',N'Received transfer',1500,6500),
(102,'2026-12-20',N'ATM withdrawal',-500,6000);
GO
DECLARE @StatementMonth DATE='2026-12-01';
;WITH MonthlyStatement AS
(
 SELECT TransactionID,AccountID,TransactionDate,Description,Amount,BalanceAfter,
  ROW_NUMBER() OVER(PARTITION BY AccountID ORDER BY TransactionDate,TransactionID) AS RowNum,
  LAG(BalanceAfter) OVER(PARTITION BY AccountID ORDER BY TransactionDate,TransactionID) AS PreviousBalance
 FROM dbo.AccountTransactions
 WHERE TransactionDate>=@StatementMonth
 AND TransactionDate<DATEADD(MONTH,1,@StatementMonth)
)
SELECT AccountID,RowNum,TransactionDate,Description,Amount,PreviousBalance,BalanceAfter
FROM MonthlyStatement ORDER BY AccountID,RowNum;
GO
