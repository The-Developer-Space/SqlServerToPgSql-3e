-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.15  |  Section 8.10 Table variables vs. temporary tables
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

SELECT CustomerId, OrderTotal
INTO #Staging
FROM dbo.Orders
WHERE OrderDate >= @Since;
