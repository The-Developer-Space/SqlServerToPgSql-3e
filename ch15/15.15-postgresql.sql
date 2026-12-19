-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.15  |  Section 15.13 Server configuration for SQL Server DBAs
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- server-wide: written to postgresql.auto.conf, applied on reload
ALTER SYSTEM SET random_page_cost = 1.1;
ALTER SYSTEM SET max_wal_size = '8GB';
ALTER SYSTEM SET log_min_duration_statement = '1s';
SELECT pg_reload_conf();

-- per role and per database: new sessions only
ALTER ROLE app_user SET statement_timeout = '30s';
ALTER ROLE app_user SET idle_in_transaction_session_timeout = '60s';
ALTER DATABASE reportingdb SET work_mem = '64MB';

-- remove an ALTER SYSTEM entry again
ALTER SYSTEM RESET random_page_cost;
