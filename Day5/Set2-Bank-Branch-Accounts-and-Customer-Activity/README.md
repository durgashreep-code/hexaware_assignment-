# Set 2 – Bank Branch Accounts and Customer Activity

This folder contains the Set 2 assignment files for SQL Server 2025 and MongoDB 8.0.

## Files
- [schema.sql](schema.sql) – tables, keys, constraints and DELETE/TRUNCATE/DROP demonstration.
- [seed_data.sql](seed_data.sql) – sample data and last-quarter account query.
- [collections.js](collections.js) – capped MongoDB login-log collection with 20 sample documents.
- [ER-Diagram.md](ER-Diagram.md) – ER diagram, candidate/composite keys and normalisation.
- [Why-MongoDB-for-Login-Logs.md](Why-MongoDB-for-Login-Logs.md) – reason for using MongoDB for login events.

## Main topics
3NF and BCNF, candidate keys, composite primary keys, IDENTITY, CHECK, UNIQUE, cascading rules, CRUD, WHERE with AND/OR/IN/BETWEEN, capped collections and recent login-event retrieval.

## Execution
Run the scripts in this order:
1. Select or create the target SQL Server database.
2. Run [schema.sql](schema.sql) in SSMS.
3. Run [seed_data.sql](seed_data.sql) in SSMS.
4. Run [collections.js](collections.js) in mongosh.

**Note:** These files have been added to GitHub. They have not yet been executed in your local environment.
