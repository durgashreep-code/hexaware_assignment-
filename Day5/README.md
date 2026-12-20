# Day 5 – Databases, Normalisation and Data Definition

**Technologies:** SQL Server 2025 and MongoDB 8.0

This folder contains the Day 5 database assignments from the Hexaware training program. The tasks cover database fundamentals, normalisation, database and table/collection management, DML operations and basic data retrieval.

## Set 1 – Retail Inventory and Product Reviews

**Business scenario:** A retailer manages stock in a single spreadsheet and stores customer reviews as free text.

### Tasks
1. Normalise the spreadsheet to 3NF, identify insert/update/delete anomalies and draw the ER diagram.
2. Create the SQL Server database and tables with primary keys, foreign keys, UNIQUE, CHECK, DEFAULT and referential actions.
3. Insert at least 10 rows per table and demonstrate four failing inserts: duplicate key, missing parent, negative quantity and NULL in a mandatory column.
4. Use UPDATE and DELETE with WHERE to correct a supplier phone number and remove discontinued SKUs; show SELECT results before and after.
5. Identify data suited to MongoDB, create a reviews collection with a $jsonSchema validator, and demonstrate insertMany, find, updateOne and deleteOne.

**Deliverables:** `schema.sql`, `seed_data.sql`, `collections.js`, ER diagram and a short SQL Server vs MongoDB operations comparison.

## Set 2 – Bank Branch Accounts and Customer Activity

**Business scenario:** A bank branch tracks account and customer details in a denormalised sheet.

### Tasks
1. Normalise to 3NF/BCNF, identify candidate and composite keys, and draw the ER diagram.
2. Create SQL Server tables with IDENTITY keys, CHECK constraints, UNIQUE account numbers and justified cascading rules.
3. Compare DROP, TRUNCATE and DELETE on a test table, recording identity effects and rollback behaviour.
4. Insert, update and delete sample records; use WHERE with AND, OR, IN and BETWEEN to retrieve accounts opened in the last quarter above a balance threshold.
5. Store customer activity logs in a MongoDB capped collection, insert 20 documents and query the last five login events for one customer.

**Deliverables:** `schema.sql`, `seed_data.sql`, `collections.js` and a note explaining why activity logs suit MongoDB.

## Set 3 – Hospital Patient Records and Clinical Notes

**Business scenario:** A hospital stores patient visits, doctors, departments, billing and clinical notes in one wide sheet.

### Tasks
1. Normalise to 3NF by separating Patient, Doctor, Department, Visit and Billing; explain each decomposition step.
2. Create SQL Server tables with constraints for valid visit dates, non-negative bill amounts and a default status of 'Open'.
3. Use ALTER TABLE to add an `insurance_id` column, rename a table and drop a constraint; document each effect.
4. Insert, update and delete data; retrieve patients visited in a given month and doctors in a department using WHERE and LIKE.
5. Model variable-structure clinical notes as MongoDB documents; create a validated collection, insert two document shapes and query by diagnosis.

**Deliverables:** `schema.sql`, `seed_data.sql`, `collections.js`, ER diagram and three stated assumptions.

## Topics Covered
- Introduction to databases
- Normalisation
- Managing databases
- Managing tables and collections
- DML and basic retrieval

## Tools
- SQL Server 2025
- MongoDB 8.0
- GitHub for documentation and version control

---

**Training Assignment:** Hexaware  
**Day:** 5  
**Focus:** Databases, Normalisation and Data Definition
