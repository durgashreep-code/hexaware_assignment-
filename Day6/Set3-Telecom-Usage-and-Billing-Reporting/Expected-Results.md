# Expected Results – Set 3

| Query | Expected result |
|---|---|
| Call minutes per plan | Total call duration grouped by Basic, Smart and Unlimited. |
| Subscribers over data limit | Subscribers whose recorded total data exceeds their plan limit. |
| Monthly revenue | Invoice amount totals grouped by invoice month. |
| Overdue invoices | Unpaid invoices more than 15 days past due date at execution time. |
| Subscribers with no usage | Subscribers without any call-record row. |
| ARPU by circle | Average monthly plan fee for subscribers in each circle. |
| Plan popularity | Subscriber count for each plan, highest first. |
| Top data consumers | Up to ten subscribers ranked by total recorded data. |
| Formatted invoice output | Invoice number formatted as INV-000001 and a Paid, Overdue or Due Soon status. |
| NULL demonstration | COUNT(*) includes all usage rows; COUNT(DataUsedGB), SUM and AVG ignore the NULL usage value. |

MongoDB returns session counts and data by hour, average session duration, and the busiest tower based on event count (data volume breaks ties).

**NULL note:** Aggregate functions SUM and AVG ignore NULL values. They do not interpret a missing value as zero. Use ISNULL/COALESCE only when the business rule explicitly requires a zero.
