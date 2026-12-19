-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.2  |  Section 12.2 Roles and permissions in practice
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

CREATE PROCEDURE dbo.ApproveOrder @OrderId int
WITH EXECUTE AS OWNER
AS
    UPDATE dbo.Orders SET Status = 'approved' WHERE OrderId = @OrderId;
GO
GRANT EXECUTE ON dbo.ApproveOrder TO AppRole;
