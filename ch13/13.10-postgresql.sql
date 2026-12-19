-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.10  |  Section 13.7 Replication lag and backup health
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- run on the primary, replication lag per connected standby
SELECT client_addr, state, sent_lsn, replay_lsn,
       (pg_current_wal_lsn() - replay_lsn) AS lag_bytes
FROM pg_stat_replication;
