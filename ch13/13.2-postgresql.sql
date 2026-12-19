-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.2  |  Section 13.3 pg_stat_activity: what's running right now
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- currently running queries, longest-running first
SELECT pid, usename, application_name, state, now() - query_start AS duration, query
FROM pg_stat_activity
WHERE state = 'active'
ORDER BY duration DESC;
