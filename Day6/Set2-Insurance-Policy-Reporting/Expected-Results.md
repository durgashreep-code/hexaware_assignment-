# Expected Results – Set 2

| Query | Expected result |
|---|---|
| Policies expiring in 30 days | Policies 201 and 203 are selected by the rolling expiry dates. |
| Premium per product | Total collected premium grouped into Health, Motor and Travel. |
| Customers with more than one active policy | Anita Rao has two active policies. |
| Claim ratio | Product-level claim amount compared with premium collected. |
| Policies without claims | Policies with no matching Claims row are listed. |
| Average premium by age band | Average premium grouped into Under 30, 30–49 and 50+. |
| Monthly new policies | One count per policy start month. |
| Top agents | Agent totals ordered from highest premium to lowest. |
| Masked policy output | Policy number partially hidden; age in months and expiry status displayed. |

MongoDB returns claim count and amount by status, average settlement days for records with a settlement value, and the three leading damage categories.

**WHERE vs HAVING:** WHERE filters individual rows before GROUP BY. HAVING filters grouped results after aggregation. The final query first keeps active policies using WHERE, then keeps customers with more than one using HAVING.

The claim-ratio query is an illustrative sample metric; for production reporting, aggregate claims and premiums separately before joining to avoid multiplication when a policy has multiple claims and premium payments.
