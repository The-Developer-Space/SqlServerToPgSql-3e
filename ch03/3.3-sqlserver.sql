-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.3  |  Section 3.5 Case sensitivity of object names
-- Target: SQL Server 2025 (17.x)
-- Licence: MIT (see LICENSE).

-- names longer than PostgreSQL's 63-byte limit (check non-ASCII names separately)
SELECT 'table or view' AS Kind, o.name AS ObjectName
FROM sys.objects AS o
WHERE o.is_ms_shipped = 0 AND o.type IN ('U', 'V') AND LEN(o.name) > 63
UNION ALL
SELECT 'column', c.name
FROM sys.columns AS c
JOIN sys.objects AS o ON o.object_id = c.object_id
WHERE o.is_ms_shipped = 0 AND o.type IN ('U', 'V') AND LEN(c.name) > 63;
