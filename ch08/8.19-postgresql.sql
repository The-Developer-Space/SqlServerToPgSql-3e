-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.19  |  Section 8.12 Transactions, savepoints, and nested-transaction emulation
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- 42001 is the number this job was assigned in the lock-name table
BEGIN;
SELECT pg_try_advisory_xact_lock(42001) AS got_lock;
-- if got_lock is false, ROLLBACK and exit; the lock disappears at COMMIT or ROLLBACK
