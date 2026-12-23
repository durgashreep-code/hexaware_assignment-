# Day 8 – Set 1: Bank Funds Transfer

**Topics:** Transactions, ACID, TRY...CATCH, THROW, SAVEPOINT, CTE, ROW_NUMBER, LAG, MongoDB multi-document transactions.

## Files
- transfer.sql – successful transfer, deliberate failure with rollback, and savepoint demonstration.
- statement_cte.sql – monthly statement using CTE, ROW_NUMBER and LAG.
- transaction.js – MongoDB multi-document transaction example.
- ISOLATION-LEVELS.md – READ COMMITTED, SNAPSHOT and transaction-cost notes.
- Screenshots/ – execution screenshots.

## Run order
1. Run transfer.sql in SQL Server Management Studio.
2. Run statement_cte.sql in the same query window/database.
3. Run transaction.js in mongosh after confirming the MongoDB server supports transactions (replica set or sharded cluster).

The SQL script uses the isolated database Day8_BankTransferDB.
