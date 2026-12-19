-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.9  |  Section 12.6 Row-Level Security in practice
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

-- a security policy restricting rows to the current tenant
CREATE FUNCTION dbo.FN_TenantAccessPredicate(@TenantId INT)
    RETURNS TABLE WITH SCHEMABINDING
AS RETURN SELECT 1 AS AccessResult WHERE @TenantId = CAST(SESSION_CONTEXT(N'TenantId') AS INT);
GO

CREATE SECURITY POLICY TenantFilter
    ADD FILTER PREDICATE dbo.FN_TenantAccessPredicate(TenantId) ON dbo.Orders;
