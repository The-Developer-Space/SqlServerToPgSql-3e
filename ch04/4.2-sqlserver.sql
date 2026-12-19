-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 4.2  |  Section 4.2 Inventorying what you actually have
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

SELECT name, compatibility_level, collation_name
FROM sys.databases
WHERE database_id > 4
ORDER BY name;
