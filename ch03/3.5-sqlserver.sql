-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.5  |  Section 3.5 Case sensitivity of object names
-- Target: SQL Server 2025 (17.x)
-- Licence: MIT (see LICENSE).

CREATE TABLE #PgReserved (Word sysname PRIMARY KEY);   -- load pg_reserved.csv into it first

SELECT s.name AS SchemaName, o.name AS ObjectName, c.name AS ColumnName
FROM sys.columns AS c
JOIN sys.objects AS o ON o.object_id = c.object_id AND o.is_ms_shipped = 0 AND o.type IN ('U', 'V')
JOIN sys.schemas AS s ON s.schema_id = o.schema_id
WHERE LOWER(c.name) IN (SELECT Word FROM #PgReserved)
   OR LOWER(o.name) IN (SELECT Word FROM #PgReserved)
ORDER BY s.name, o.name, c.name;
