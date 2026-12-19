-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 14.2  |  Section 14.2 Streaming replication: PostgreSQL's physical replication
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- slots ranked by how much WAL each one is holding back
SELECT slot_name, slot_type, active, inactive_since, wal_status, safe_wal_size,
       pg_size_pretty(pg_wal_lsn_diff(pg_current_wal_lsn(), restart_lsn)) AS retained_wal
FROM pg_replication_slots
ORDER BY pg_wal_lsn_diff(pg_current_wal_lsn(), restart_lsn) DESC;
