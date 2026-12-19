-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.21  |  Section 8.13 System variables: @@ROWCOUNT, @@ERROR, and identity functions
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

INSERT INTO Orders (CustomerId, OrderTotal) VALUES (501, 249.00);
SET @Rows = @@ROWCOUNT;
SET @NewId = SCOPE_IDENTITY();
