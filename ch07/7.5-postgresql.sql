-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 7.5  |  Section 7.6 Validating row counts
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- the equivalent, using live counts rather than catalog estimates
-- for the definitive check (catalog estimates via pg_stat_user_tables are
-- fine for a quick sanity check, but can lag reality until the next ANALYZE)
SELECT relname AS table_name,
       (xpath('/row/c/text()', query_to_xml(format('SELECT COUNT(*) AS c FROM %I', relname), false, true, '')))[1]::text::bigint AS row_count
FROM pg_stat_user_tables
ORDER BY relname;
