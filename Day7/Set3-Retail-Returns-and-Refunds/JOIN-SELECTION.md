# Retail Returns – Join and Subquery Selection Notes

- INNER JOIN: use when the report requires matching sale, customer, product, return or refund details.
- LEFT JOIN: retain all products, stores, customers or returns even when no matching sales, refunds or feedback exist.
- FULL OUTER JOIN: retain unmatched rows from both sides for a complete comparison.
- Self join: join Employees to Employees using ManagerID to display the manager name.
- IN / NOT IN: IN tests membership. NOT IN can return no rows if its subquery contains NULL because the comparison becomes UNKNOWN. Demonstration is included; NOT EXISTS is the NULL-safe correction.
- ANY: true when the comparison matches at least one value from other stores in the same region. ALL: true only when it matches every value in that set.
- Nested subqueries: inner queries identify returned sales or product totals; outer queries compare them with customer or product averages.
- JOIN is convenient when output needs columns from both related tables. EXISTS / NOT EXISTS is often clearer for presence/absence tests and avoids accidental duplicate parent rows.
- MongoDB $lookup is the aggregation equivalent for combining separate collections. Embedding is suitable for small, bounded feedback data that is always read with a return; use lookup when feedback or refunds are independently queried or can grow without bound.
