-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.2  |  Section 15.3 Memory configuration
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- check current settings and whether each needs a restart to change
SELECT name, setting, unit, context
FROM pg_settings
WHERE name IN ('shared_buffers', 'work_mem', 'maintenance_work_mem');
