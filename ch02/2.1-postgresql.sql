-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 2.1  |  Section 2.2 How PostgreSQL is built
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- one row per real OS backend process
SELECT pid, usename, application_name, client_addr, state, query_start
FROM pg_stat_activity
WHERE state IS NOT NULL
ORDER BY query_start;
