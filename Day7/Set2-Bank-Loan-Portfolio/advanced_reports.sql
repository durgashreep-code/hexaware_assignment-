/* Day 7 - Set 2: Bank Loan Portfolio | isolated database Day7_BankDB */
IF DB_ID(N'Day7_BankDB') IS NULL CREATE DATABASE Day7_BankDB;
GO
USE Day7_BankDB;
GO
DROP TABLE IF EXISTS Repayments, Guarantors, Loans, Customers, Branches;
GO
CREATE TABLE Branches(BranchID int PRIMARY KEY,BranchName nvarchar(80),Region nvarchar(40));
CREATE TABLE Customers(CustomerID int PRIMARY KEY,CustomerName nvarchar(80));
CREATE TABLE Loans(LoanID int PRIMARY KEY,CustomerID int REFERENCES Customers(CustomerID),BranchID int REFERENCES Branches(BranchID),GuarantorID int NULL REFERENCES Customers(CustomerID),Principal decimal(12,2),InstallmentDue date,InstallmentsMissed int,LoanDate date);
CREATE TABLE Repayments(RepaymentID int PRIMARY KEY,LoanID int REFERENCES Loans(LoanID),RepaymentDate date,Amount decimal(12,2));
INSERT Branches VALUES(1,N'Chennai Central',N'South'),(2,N'Bengaluru East',N'South'),(3,N'Mumbai West',N'West'),(4,N'Pune North',N'West');
INSERT Customers VALUES(1,N'Ananya'),(2,N'Bharat'),(3,N'Charan'),(4,N'Divya'),(5,N'Farah');
INSERT Loans VALUES(201,1,1,2,500000,'2026-10-01',4,'2025-01-01'),(202,2,1,1,300000,'2026-12-01',0,'2025-03-01'),(203,3,2,4,700000,'2026-11-01',2,'2024-08-01'),(204,1,2,3,250000,'2026-09-01',5,'2025-06-01'),(205,4,3,2,900000,'2026-12-01',0,'2026-01-01');
INSERT Repayments VALUES(1,201,'2026-08-10',10000),(2,201,'2026-09-10',10000),(3,202,'2026-12-10',12000),(4,203,'2026-10-10',15000),(5,204,'2026-07-01',8000),(6,205,'2026-12-01',20000);
GO
-- 1. Loans overdue by more than three instalments.
SELECT l.LoanID,c.CustomerName,l.InstallmentsMissed FROM Loans l JOIN Customers c ON c.CustomerID=l.CustomerID WHERE l.InstallmentsMissed>3;
-- 2. Customers with loans in more than one branch.
SELECT c.CustomerID,c.CustomerName,COUNT(DISTINCT l.BranchID) BranchCount FROM Customers c JOIN Loans l ON l.CustomerID=c.CustomerID GROUP BY c.CustomerID,c.CustomerName HAVING COUNT(DISTINCT l.BranchID)>1;
-- 3. Guarantors who are also borrowers: self join through Customers.
SELECT DISTINCT g.CustomerName AS Guarantor,b.CustomerName AS Borrower,l.LoanID FROM Loans l JOIN Customers g ON g.CustomerID=l.GuarantorID JOIN Customers b ON b.CustomerID=l.CustomerID WHERE EXISTS(SELECT 1 FROM Loans ownLoan WHERE ownLoan.CustomerID=g.CustomerID);
-- 4. Branches with no loans: LEFT JOIN and NULL filter.
SELECT b.BranchID,b.BranchName FROM Branches b LEFT JOIN Loans l ON l.BranchID=b.BranchID WHERE l.LoanID IS NULL;
-- 5. Loans with branch and borrower information: INNER JOIN.
SELECT l.LoanID,c.CustomerName,b.BranchName,l.Principal FROM Loans l JOIN Customers c ON c.CustomerID=l.CustomerID JOIN Branches b ON b.BranchID=l.BranchID;
-- 6. All customers, including those without loans: LEFT JOIN.
SELECT c.CustomerName,l.LoanID FROM Customers c LEFT JOIN Loans l ON l.CustomerID=c.CustomerID;
-- 7. Every branch and its loans, retaining unmatched rows: FULL OUTER JOIN.
SELECT b.BranchName,l.LoanID FROM Branches b FULL OUTER JOIN Loans l ON l.BranchID=b.BranchID;
-- 8. Loans and repayment records, including loans without repayments: LEFT JOIN.
SELECT l.LoanID,r.RepaymentDate,r.Amount FROM Loans l LEFT JOIN Repayments r ON r.LoanID=l.LoanID;
-- 9. Customer, guarantor and branch names.
SELECT l.LoanID,borrower.CustomerName Borrower,guarantor.CustomerName Guarantor,b.BranchName FROM Loans l JOIN Customers borrower ON borrower.CustomerID=l.CustomerID LEFT JOIN Customers guarantor ON guarantor.CustomerID=l.GuarantorID JOIN Branches b ON b.BranchID=l.BranchID;
-- 10. Branch loan totals.
SELECT b.BranchName,COUNT(l.LoanID) LoanCount,COALESCE(SUM(l.Principal),0) TotalPrincipal FROM Branches b LEFT JOIN Loans l ON l.BranchID=b.BranchID GROUP BY b.BranchName;
-- Correlated subquery: customer exposure exceeds their branch's average customer exposure.
SELECT c.CustomerID,c.CustomerName,l.BranchID,SUM(l.Principal) CustomerExposure FROM Customers c JOIN Loans l ON l.CustomerID=c.CustomerID GROUP BY c.CustomerID,c.CustomerName,l.BranchID
HAVING SUM(l.Principal)>(SELECT AVG(x.CustomerExposure) FROM (SELECT CustomerID,BranchID,SUM(Principal) CustomerExposure FROM Loans GROUP BY CustomerID,BranchID) x WHERE x.BranchID=l.BranchID);
-- Uncorrelated version using a derived branch-average table.
WITH Exposure AS(SELECT CustomerID,BranchID,SUM(Principal) TotalExposure FROM Loans GROUP BY CustomerID,BranchID), BranchAvg AS(SELECT BranchID,AVG(TotalExposure) AvgExposure FROM Exposure GROUP BY BranchID)
SELECT c.CustomerName,e.BranchID,e.TotalExposure FROM Exposure e JOIN BranchAvg a ON a.BranchID=e.BranchID JOIN Customers c ON c.CustomerID=e.CustomerID WHERE e.TotalExposure>a.AvgExposure;
-- EXISTS / NOT EXISTS: borrowers with no repayment in the last 60 days (relative to current date).
SELECT DISTINCT c.CustomerID,c.CustomerName FROM Customers c WHERE EXISTS(SELECT 1 FROM Loans l WHERE l.CustomerID=c.CustomerID) AND NOT EXISTS(SELECT 1 FROM Loans l JOIN Repayments r ON r.LoanID=l.LoanID WHERE l.CustomerID=c.CustomerID AND r.RepaymentDate>=DATEADD(day,-60,CONVERT(date,GETDATE())));
-- Nested subquery: branch maximum exceeds bank-wide average of branch maximums.
SELECT b.BranchID,b.BranchName FROM Branches b WHERE (SELECT MAX(l.Principal) FROM Loans l WHERE l.BranchID=b.BranchID) > (SELECT AVG(BranchMax) FROM (SELECT MAX(Principal) BranchMax FROM Loans GROUP BY BranchID) x);
GO