-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 2.4  |  Section 2.9 The extension ecosystem
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- enable query-level performance statistics
CREATE EXTENSION IF NOT EXISTS pg_stat_statements;

-- The ten queries consuming the most total execution time
SELECT query, calls, total_exec_time, mean_exec_time
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 10;
