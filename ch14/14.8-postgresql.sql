-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 14.8  |  Section 14.9 A worked example: a read-replica topology for ReportingDB
-- Target: PostgreSQL 19
-- Requires: WAIT FOR is new in PostgreSQL 19.
-- License: MIT (see LICENSE).

-- on the primary, after the nightly load has committed
-- (returns an LSN such as 0/0306EE20)
SELECT pg_current_wal_insert_lsn();

-- on the read replica, before the refresh queries run
WAIT FOR LSN '0/0306EE20' WITH (TIMEOUT '30s');
