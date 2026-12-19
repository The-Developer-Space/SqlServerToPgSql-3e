-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.22  |  Section 3.15 Where PostgreSQL scores better
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Customers]') AND type IN (N'U'))
BEGIN
    CREATE TABLE [dbo].[Customers] ( ... )
END
