-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.3  |  Section 8.3 SQL syntax differences
-- Target: SQL Server 2025 (17.x)
-- Licence: MIT (see LICENSE).

SELECT j.Sku, j.Qty
FROM dbo.OrderDocs AS d
CROSS APPLY OPENJSON(d.Doc, '$.lines')
  WITH (Sku varchar(20) '$.sku',
        Qty int '$.qty') AS j;
