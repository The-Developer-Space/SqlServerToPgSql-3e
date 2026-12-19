-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.13  |  Section 3.11 Data type mapping
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

SELECT s.name AS SchemaName,
  t.name AS TypeName,
  CASE WHEN t.is_assembly_type = 1 THEN 'CLR'
       WHEN t.is_table_type = 1 THEN 'table type'
       ELSE 'alias' END AS Kind,
  CASE WHEN t.is_assembly_type = 0
        AND t.is_table_type = 0
       THEN TYPE_NAME(t.system_type_id)
  END AS BaseType
FROM sys.types AS t
JOIN sys.schemas AS s
  ON s.schema_id = t.schema_id
WHERE t.is_user_defined = 1
ORDER BY Kind, SchemaName, TypeName;
