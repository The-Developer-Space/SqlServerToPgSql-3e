-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.14  |  Section 15.13 Server configuration for SQL Server DBAs
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- what needs a restart, and what is waiting for one
SELECT name, setting, context, pending_restart
FROM pg_settings
WHERE pending_restart OR name IN ('shared_buffers', 'max_connections', 'work_mem');

-- check an edited postgresql.conf before reloading it
SELECT sourcefile, sourceline, name, setting, applied, error
FROM pg_file_settings
WHERE NOT applied OR error IS NOT NULL;

-- where is the value in force coming from?
SELECT name, setting, source, sourcefile FROM pg_settings WHERE name = 'work_mem';
