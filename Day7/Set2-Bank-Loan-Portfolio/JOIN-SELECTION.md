# Bank Loan Portfolio – Join and Subquery Selection Notes

- INNER JOIN: show loans with their required borrower and branch.
- LEFT JOIN: retain customers or branches even when no loans or repayments exist; use NULL checks to identify missing related rows.
- FULL OUTER JOIN: compare complete branch and loan sets while retaining unmatched rows on either side.
- Self join: treat the Customers table as borrower and guarantor roles; a separate EXISTS checks whether the guarantor is also a borrower.
- Correlated subquery: branch key is linked to the outer row, so the branch average is evaluated for that branch.
- Uncorrelated/CTE approach: calculate exposure and branch averages once as named intermediate result sets; this is often easier to inspect and explain.
- EXISTS plus NOT EXISTS: require at least one loan and no repayment within the last 60 days.
- Nested subquery: calculate each branch's maximum loan, then calculate the average of those branch maxima and compare.
- MongoDB $lookup joins loan documents with customer, branch and repayment collections. A pipeline lookup with sort descending and limit 1 returns the latest repayment.
- Embedding works well for a small, bounded set of repayment summaries that are almost always read with a loan. Keep repayments in a separate collection when history grows, is queried independently, or must be updated independently.
