-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 7.5  |  Section 7.6 Validating row counts
-- Target: SQL Server 2025 (17.x)
-- Licence: MIT (see LICENSE).

-- row counts for every table in a schema
SELECT t.name AS TableName, SUM(p.rows) AS TotalRows
FROM sys.tables t
JOIN sys.partitions p ON t.object_id = p.object_id AND p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY t.name;
