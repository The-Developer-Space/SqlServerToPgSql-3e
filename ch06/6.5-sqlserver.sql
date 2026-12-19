-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 6.5  |  Section 6.11 Validating the converted schema
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

-- object counts by type, for one schema
SELECT type_desc, COUNT(*) FROM sys.objects
WHERE schema_id = SCHEMA_ID('dbo') AND type_desc IN ('USER_TABLE', 'VIEW', 'SQL_STORED_PROCEDURE')
GROUP BY type_desc;
