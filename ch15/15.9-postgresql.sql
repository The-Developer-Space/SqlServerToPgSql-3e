-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.9  |  Section 15.7 Cost optimization: right-sizing
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- the 20 largest tables and materialized views, with their indexes
SELECT n.nspname AS schema_name, c.relname AS relation,
       pg_size_pretty(pg_total_relation_size(c.oid)) AS total_size
FROM pg_class AS c
JOIN pg_namespace AS n ON n.oid = c.relnamespace
WHERE c.relkind IN ('r', 'm') AND n.nspname NOT IN ('pg_catalog', 'information_schema')
ORDER BY pg_total_relation_size(c.oid) DESC
LIMIT 20;

-- WAL written since the statistics were last reset; sample twice and subtract
SELECT pg_size_pretty(wal_bytes) AS wal_written, stats_reset FROM pg_stat_wal;
