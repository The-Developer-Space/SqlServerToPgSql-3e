-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.8  |  Section 13.6 Table and index bloat
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- tables with the most dead (unreclaimed) rows,
-- and how long since they were last vacuumed
SELECT relname, n_dead_tup, n_live_tup,
       round(n_dead_tup::numeric / NULLIF(n_live_tup, 0) * 100, 1) AS dead_pct,
       last_autovacuum
FROM pg_stat_user_tables
WHERE n_dead_tup > 10000
ORDER BY dead_pct DESC NULLS LAST;
