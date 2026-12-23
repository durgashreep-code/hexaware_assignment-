# Day 8 – Set 3: Explanation Notes

## 1. SQL transaction and ACID
The reservation transaction groups the stock deduction, order creation, and order-line insertion into one unit of work.

- **Atomicity:** all steps commit together or the transaction is rolled back.
- **Consistency:** constraints such as non-negative stock and valid foreign keys protect the data.
- **Isolation:** transaction locks help prevent another session from reserving the same stock at the same time.
- **Durability:** committed changes remain saved.

The script checks available stock while holding update locks. If stock is insufficient, `THROW` raises an error and the `CATCH` block rolls back the transaction.

## 2. Correlated subquery
The stock comparison subquery refers to the outer product row through `p.CategoryID`. It calculates the average stock for that product's category and returns products below that average.

## 3. CTE and window functions
A CTE first calculates each product's total sales. `ROW_NUMBER() OVER (PARTITION BY CategoryName ...)` assigns a separate rank within each category, allowing the report to show the top three products.

The monthly report uses:
- `LAG()` to retrieve the previous month's revenue.
- `LEAD()` to retrieve the next month's revenue.
- Subtracting the previous month's revenue from the current month's revenue gives the month-on-month change.

## 4. MongoDB: transaction vs single-document atomic update
MongoDB guarantees atomicity for a write to one document. The stock script combines a stock condition (`stockQty >= requested quantity`) with `$inc` in one `updateOne()`. This prevents stock from becoming negative for that document, and no multi-document transaction is required.

A multi-document transaction is needed when one business operation must update multiple documents or collections and all changes must succeed or fail together. Transactions add coordination and performance overhead, so a conditional single-document update is preferable when it safely meets the requirement.
