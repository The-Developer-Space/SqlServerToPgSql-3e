-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 7.6  |  Section 7.7 Validating with checksums
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

-- a per-table checksum aggregate
SELECT CHECKSUM_AGG(BINARY_CHECKSUM(*)) AS TableChecksum
FROM dbo.Orders;
