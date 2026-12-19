-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 16.1  |  Section 16.2 Minimal-downtime data synchronization
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- for a logical-replication secondary hop, lag in both
-- bytes and wall-clock time, per subscriber
SELECT subname, received_lsn,
       pg_current_wal_lsn() - received_lsn AS lag_bytes,
       last_msg_receipt_time
FROM pg_stat_subscription;
