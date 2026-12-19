-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.4  |  Section 13.3 pg_stat_activity: what's running right now
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- stop the current query but keep the connection
SELECT pg_cancel_backend(12345);

-- end the session, waiting up to five seconds for it to exit
SELECT pg_terminate_backend(12345, 5000);
