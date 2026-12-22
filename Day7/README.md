# Day 7 – Joins, Subqueries and Lookups

This folder contains all three Day 7 case studies for SQL Server 2025 and MongoDB 8.0.

## Sets
1. [Set 1 – Logistics Shipment Analysis](Set1-Logistics-Shipment-Analysis/README.md)
2. [Set 2 – Bank Loan Portfolio](Set2-Bank-Loan-Portfolio/README.md)
3. [Set 3 – Retail Returns and Refunds](Set3-Retail-Returns-and-Refunds/README.md)

Each set includes `advanced_reports.sql`, `reports.js`, and `JOIN-SELECTION.md`.

## Execution
- Open the relevant SQL file in SSMS and execute it. Each script creates and uses its own Day7 database.
- Open mongosh and run the matching JavaScript file with `load("full/path/to/reports.js")`, or paste the file contents into mongosh.
- The MongoDB scripts use separate databases: `day7_logistics`, `day7_bank`, and `day7_retail_returns`.
- The scripts include sample data so the report queries and pipelines can be tested immediately.
