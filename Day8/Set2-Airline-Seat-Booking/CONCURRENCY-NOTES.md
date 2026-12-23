# Airline Seat Booking – Concurrency Notes

## READ COMMITTED
- Prevents dirty reads.
- Two sessions can both attempt to read an available seat before either changes it, depending on timing and locking.
- The booking operation must still protect the check-and-update as one transaction and enforce a unique constraint on (FlightID, SeatNo).

## SERIALIZABLE
- Uses stronger range locking to prevent another transaction from inserting or changing rows in a way that conflicts with the transaction's reads.
- In the supplied SQL example, UPDLOCK and HOLDLOCK reserve the selected seat through the transaction. The unique constraint is an additional safeguard.
- When two sessions request the same seat, one succeeds; the other waits and then finds the seat unavailable or receives a uniqueness error.

## Two-session test
1. Execute the setup and first booking in booking_transaction.sql.
2. Open two SSMS query windows connected to Day8_AirlineBookingDB.
3. Copy the concurrency test block into both windows; use different passenger names.
4. Start Session A, then start Session B during the eight-second WAITFOR delay.
5. Check dbo.Seats and dbo.Bookings. The same seat must not be confirmed twice.

## RANK and DENSE_RANK
- RANK assigns the same rank to tied fares and leaves a gap after the tie.
- DENSE_RANK assigns the same rank to tied fares but does not leave a gap.
- SUM(...) OVER(PARTITION BY ... ORDER BY ...) calculates a running total within each flight.

## MongoDB transaction
The script updates the seat document and inserts a booking document in one session transaction. Both changes commit together or are aborted together. Multi-document transactions require a replica set or sharded cluster and have more overhead than a single-document atomic update.
