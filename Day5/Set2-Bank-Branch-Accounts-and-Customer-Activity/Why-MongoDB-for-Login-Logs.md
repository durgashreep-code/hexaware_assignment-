# Why MongoDB for Customer Login Logs

Customer login events are activity records that are created frequently and are usually read as recent history. A MongoDB capped collection is suitable for this example because it maintains a fixed storage limit and automatically removes older documents when the limit is reached.

## Benefits
- Login events can be stored as individual documents.
- The event structure can be extended with fields such as device, IP address or login status.
- A capped collection preserves insertion order and limits the collection to 20 documents in this assignment.
- The latest five events for one customer can be retrieved using a customer filter, reverse natural order and limit.

## Note
The SQL Server tables hold structured banking data such as branches, customers and accounts. MongoDB is used here for the recent login-event log. A capped collection is not a replacement for permanent banking transaction records.
