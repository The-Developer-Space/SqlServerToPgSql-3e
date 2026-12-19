-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.1  |  Section 13.2 pg_stat_statements in practice
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- the queries consuming the most total time, normalized
-- across executions with different literal parameter values
SELECT query, calls, total_exec_time, mean_exec_time, rows
FROM pg_stat_statements
ORDER BY total_exec_time DESC
LIMIT 20;

-- The same, but sorted to find queries that are individually slow,
-- not just cumulatively expensive
SELECT query, calls, mean_exec_time, max_exec_time
FROM pg_stat_statements
ORDER BY mean_exec_time DESC
LIMIT 20;
