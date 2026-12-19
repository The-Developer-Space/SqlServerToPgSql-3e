-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.6  |  Section 13.4 Wait events
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- what active sessions are currently waiting on
SELECT pid, wait_event_type, wait_event, state, query
FROM pg_stat_activity
WHERE wait_event IS NOT NULL AND state = 'active';
