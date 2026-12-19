-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 6.6  |  Section 6.12 Linked servers and cross-database queries
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

SELECT o.OrderId, o.OrderTotal
FROM [ReportingLink].[OrdersDB].[dbo].[Orders] AS o
WHERE o.OrderDate >= DATEADD(day, -7, GETDATE());
