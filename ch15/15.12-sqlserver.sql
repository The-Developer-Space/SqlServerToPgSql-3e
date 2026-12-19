-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.12  |  Section 15.11 Parameter sniffing, prepared statements, and plan caching
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- Licence: MIT (see LICENSE).

SELECT OrderId, OrderTotal
FROM dbo.Orders
WHERE Status = @Status
OPTION (RECOMPILE);
