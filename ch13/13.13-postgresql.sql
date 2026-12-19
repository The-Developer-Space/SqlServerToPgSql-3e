-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.13  |  Section 13.10 Extended Events
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- postgresql.conf, or via ALTER SYSTEM
shared_preload_libraries = 'auto_explain,pg_stat_statements'
auto_explain.log_min_duration = '1s'
auto_explain.log_analyze = on
auto_explain.log_buffers = on
log_min_duration_statement = '1s'
