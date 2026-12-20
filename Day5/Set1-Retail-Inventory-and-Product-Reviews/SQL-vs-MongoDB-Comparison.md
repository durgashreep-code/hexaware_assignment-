# SQL Server vs MongoDB – Basic Operations

| Operation | SQL Server | MongoDB |
|---|---|---|
| Create structure | `CREATE TABLE` | `db.createCollection()` |
| Insert | `INSERT INTO` | `insertOne()` / `insertMany()` |
| Read | `SELECT ... WHERE` | `find()` |
| Update | `UPDATE ... SET ... WHERE` | `updateOne()` / `updateMany()` |
| Delete | `DELETE ... WHERE` | `deleteOne()` / `deleteMany()` |
| Relationships | Primary and foreign keys | References or embedded documents |
| Validation | Data types, PK, FK, CHECK, UNIQUE, DEFAULT | JSON Schema validator and query operators |

## Summary
SQL Server is suitable for structured inventory and customer data with clearly defined relationships and referential integrity. MongoDB stores review documents flexibly and supports schema validation when consistent fields and data types are required.
