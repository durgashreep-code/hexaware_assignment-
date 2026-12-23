# Day 8 – Set 2: Airline Seat Booking

**Topics:** Atomic transactions, concurrency, READ COMMITTED, SERIALIZABLE, RANK, DENSE_RANK, CTE running totals, MongoDB transactions.

## Files
- booking_transaction.sql – creates sample flight/seat data and safely books a seat in one transaction.
- ranking_report.sql – ranks fares and calculates running revenue per flight.
- booking_txn.js – MongoDB session transaction for seat booking.
- CONCURRENCY-NOTES.md – two-session booking test and isolation behavior.
- Screenshots/ – execution screenshots.

## Run order
1. Run booking_transaction.sql in SSMS.
2. Run ranking_report.sql in SSMS.
3. Run booking_txn.js in mongosh. MongoDB multi-document transactions require a replica set or sharded cluster.

The SQL scripts use the isolated database Day8_AirlineBookingDB.
