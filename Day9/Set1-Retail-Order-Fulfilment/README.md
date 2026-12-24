# Day 9 – Set 1: Retail Order Fulfilment

**Topics:** Views, stored procedures, scalar and table-valued functions, cursors, set-based processing, and MongoDB views.

## Business scenario
A retail fulfilment team wants common business rules at database level so every application uses the same logic.

## Files
- `views.sql` – creates the sample database objects, summary/low-stock views, and demonstrates an updatable view with `WITH CHECK OPTION`.
- `procedures.sql` – creates `usp_PlaceOrder`, `fn_OrderTotalWithTax`, and a customer-orders table-valued function.
- `cursor.sql` – processes old pending orders with a cursor and compares it with a set-based insert.
- `mongo_view.js` – creates a MongoDB view for order-status counts.
- `CURSOR-VS-SET-BASED.md` – short comparison.

## Execution order
1. Run `views.sql` in SQL Server Management Studio.
2. Run `procedures.sql`.
3. Run `cursor.sql`.
4. Run `mongo_view.js` in mongosh.

The SQL scripts use the isolated database `Day9_RetailFulfilmentDB`.
