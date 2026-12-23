# Isolation Levels and MongoDB Transaction Cost

## READ COMMITTED
- A transaction reads only data committed by other transactions; dirty reads are prevented.
- With SQL Server's usual locking implementation, shared locks are released after each statement. A later statement in the same transaction can therefore see a newer committed value.
- Two-session example: Session A reads an account balance. Session B updates and commits it. Session A reads again and may see the newly committed balance.

## SNAPSHOT
- Reads use a transaction-level consistent version of committed data.
- Re-reading a row in the same transaction sees the same snapshot rather than a later committed change.
- SQL Server requires ALLOW_SNAPSHOT_ISOLATION to be enabled for the database before using SNAPSHOT isolation.
- Version storage has a cost; long-running transactions can retain row versions longer.

## Two-session comparison
1. In Session A, begin a transaction and read an account balance.
2. In Session B, update that balance and commit.
3. In Session A, read the balance again.
4. Compare READ COMMITTED and SNAPSHOT. Enable snapshot isolation before the SNAPSHOT test.

## MongoDB multi-document transactions
- Multiple document writes commit together or abort together.
- Useful when one operation must update several documents/collections consistently, such as debiting one account, crediting another and inserting a transfer record.
- Transactions add coordination, resource and runtime overhead compared with a single-document atomic update.
- Prefer a single-document atomic update when the data model safely allows it.
- Multi-document transactions require a replica set or sharded cluster; a standalone server does not support them.
