-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 17.2  |  Section 17.3 Performance validation under real conditions
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- call counts and execution time for a specific
-- customer-facing workload, pulled from pg_stat_statements
-- (Chapter 13, Section 13.2) for comparison against the SQL Server
-- baseline captured before cutover
SELECT query, calls, mean_exec_time, total_exec_time
FROM pg_stat_statements
WHERE query ILIKE '%order_history%'
ORDER BY total_exec_time DESC
LIMIT 10;
