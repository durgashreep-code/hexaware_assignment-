# Logistics – Join and Subquery Selection Notes

- INNER JOIN: use when a shipment must have a matching carrier, customer, hub or branch record.
- LEFT JOIN: preserve every hub, carrier, shipment or return-side parent row, including those with no related record; filter the child key with IS NULL to find missing matches.
- FULL OUTER JOIN: show unmatched rows from both sides when comparing complete lists.
- Self join: join Employees to Employees to show each employee and their supervisor; join Customers to Customers through the guarantor and borrower roles where needed.
- IN: test membership in a subquery result. EXISTS: test whether at least one related row exists without needing its values.
- ANY: comparison succeeds for at least one returned value. ALL: comparison must succeed for every returned value.
- Nested subqueries: inner query calculates a per-hub maximum; outer level finds the next lower distinct cost.
- Rewriting IN/EXISTS as JOIN can be easier to read when displaying columns from both tables. IN/EXISTS can be clearer when the requirement is only to test membership/existence. JOIN may duplicate parent rows when several children match, so DISTINCT or grouping may be required.
- MongoDB $lookup combines collections at query time. Embedding is often better for small, bounded child arrays that are read with the parent and updated together. Use $lookup for large/unbounded relationships, independently updated documents, or many-to-many references.
