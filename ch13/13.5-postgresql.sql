-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.5  |  Section 13.3 pg_stat_activity: what's running right now
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- sessions idle inside a transaction, oldest first
SELECT pid, usename, application_name, state,
       now() - xact_start AS transaction_age,
       now() - state_change AS idle_for
FROM pg_stat_activity
WHERE state IN ('idle in transaction', 'idle in transaction (aborted)')
ORDER BY xact_start;
