-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.4  |  Section 8.3 SQL syntax differences
-- Target: SQL Server 2025 (17.x)
-- Licence: MIT (see LICENSE).

SELECT x.n.value('(@sku)[1]', 'varchar(20)') AS Sku,
       x.n.value('(@qty)[1]', 'int') AS Qty
FROM dbo.OrderXml AS d
CROSS APPLY d.Doc.nodes('/order/line') AS x(n);
