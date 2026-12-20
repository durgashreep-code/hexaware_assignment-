# Set 3 – Hospital Patient Records and Clinical Notes

## Objective
Design a hospital database using SQL Server and MongoDB.

## Files
- [schema.sql](schema.sql) – creates the database, tables, constraints and required ALTER operations.
- [seed_data.sql](seed_data.sql) – inserts sample data and demonstrates update, delete and retrieval queries.
- [collections.js](collections.js) – creates a validated MongoDB collection, inserts two different note shapes and queries by diagnosis.
- [ER-Diagram.md](ER-Diagram.md) – entities, relationships and three assumptions.
- [Normalization.md](Normalization.md) – anomalies, decomposition and 3NF explanation.
- [Screenshots](Screenshots/) – SQL Server and MongoDB execution screenshots.

## Assignment Tasks
1. Normalise the hospital's wide sheet into Patient, Doctor, Department, Visit and Billing.
2. Create SQL Server tables with valid visit dates, non-negative bill amounts and default status 'Open'.
3. Add `insurance_id`, rename Billing and demonstrate dropping a constraint.
4. Insert, update and delete data; retrieve patients by visit month and doctors by department using WHERE and LIKE.
5. Create a MongoDB clinical-notes collection with JSON Schema validation, insert two different document shapes and query by diagnosis.

## Execution Status
- SQL Server schema and sample data: **executed successfully**.
- Patient visit query: **10 rows retrieved**.
- Doctors in Cardiology query: **2 rows retrieved**.
- MongoDB validated collection: **created successfully**.
- MongoDB clinical notes: **two document shapes inserted; diagnosis query verified**.
- Execution screenshots: uploaded to [Screenshots](Screenshots/).

## Tools
- SQL Server 2025 / SSMS
- MongoDB 8.0 / Mongosh
