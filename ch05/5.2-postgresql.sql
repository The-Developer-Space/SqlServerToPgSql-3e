-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 5.2  |  Section 5.4 Managed database-as-a-service
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- extensions installed and available on this specific instance
SELECT name, default_version, installed_version
FROM pg_available_extensions
WHERE name IN ('postgis', 'vector', 'pg_partman', 'pgaudit', 'pg_cron', 'citus')
ORDER BY name;
