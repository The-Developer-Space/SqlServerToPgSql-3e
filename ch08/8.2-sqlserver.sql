-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.2  |  Section 8.3 SQL syntax differences
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- Licence: MIT (see LICENSE).

SELECT c.CustomerId,
  STUFF((SELECT ', ' + o.OrderRef
         FROM dbo.Orders AS o
         WHERE o.CustomerId = c.CustomerId
         ORDER BY o.OrderDate
         FOR XML PATH('')), 1, 2, '') AS Refs
FROM dbo.Customers AS c;
