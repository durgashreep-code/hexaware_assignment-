# Expected Results – Set 1

The exact values are produced from the sample rows in `reports.sql` and `reports.js`.

| Query | Expected result |
|---|---|
| Top five products | Up to five products ordered by revenue, highest first. |
| Month-wise sales | One row per month with total item revenue. |
| Customers with more than three orders | Asha Kumar appears with four orders. |
| Average basket by city | One average order value per city represented in the data. |
| Orders without payment | Pending orders are returned; paid orders are excluded. |
| Customers with no orders | Arun Raj appears. |
| Category revenue share | Accessories, Electronics and Furniture with revenue percentages totaling 100% (subject to rounding). |
| Highest-sales day | Date with the largest combined order-item value. |
| Customer-friendly output | Uppercase name, combined contact details, formatted last order date, days elapsed and average basket. |
| NULL demo | COUNT(*) = 3, COUNT(UsageAmount) = 2, AVG(UsageAmount) = 150.00. |

MongoDB pipelines return monthly totals, the five highest-revenue products, and average basket value grouped by city.

**NULL note:** COUNT(*) counts every row. COUNT(column) ignores NULL values. AVG(column) ignores NULL values; it does not treat NULL as zero.
