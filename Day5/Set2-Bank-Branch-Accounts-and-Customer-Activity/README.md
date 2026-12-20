# Set 2 – Bank Branch Accounts and Customer Activity

This folder contains the Set 2 assignment files for SQL Server 2025 and MongoDB 8.0.

## Files
- [schema.sql](schema.sql) – tables, keys, constraints and DELETE/TRUNCATE/DROP demonstration.
- [seed_data.sql](seed_data.sql) – sample data and last-quarter account query.
- [collections.js](collections.js) – capped MongoDB login-log collection with sample documents.
- [ER-Diagram.md](ER-Diagram.md) – ER diagram, candidate/composite keys and normalisation.
- [Why-MongoDB-for-Login-Logs.md](Why-MongoDB-for-Login-Logs.md) – reason for using MongoDB for login events.
- [Screenshots](Screenshots/) – SQL Server and MongoDB execution screenshots.

## Main topics
3NF and BCNF, candidate keys, composite primary keys, IDENTITY, CHECK, UNIQUE, cascading rules, CRUD, WHERE with AND/OR/IN/BETWEEN, capped collections and recent login-event retrieval.

## Execution
- Created the SQL Server database and executed the schema and seed data.
- Verified table row counts and the last-quarter account query.
- Demonstrated DELETE, TRUNCATE and DROP operations.
- Created the capped MongoDB collection, inserted login events and retrieved the latest five events for a customer.
- Added execution screenshots in the [Screenshots](Screenshots/) folder.
