-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.6  |  Section 15.5 Common post-migration performance patterns
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- never-scanned indexes that do not back a unique or primary key constraint
SELECT s.schemaname, s.relname AS table_name, s.indexrelname AS index_name, s.idx_scan,
       pg_size_pretty(pg_relation_size(s.indexrelid)) AS index_size
FROM pg_stat_user_indexes AS s
JOIN pg_index AS i ON i.indexrelid = s.indexrelid
WHERE s.idx_scan = 0 AND NOT i.indisunique
ORDER BY pg_relation_size(s.indexrelid) DESC;
