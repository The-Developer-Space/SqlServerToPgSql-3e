-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.18  |  Section 3.13 Collation, case sensitivity, and string comparison
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

-- matches Alice, Alicia, alice, alicia
SELECT * FROM Users WHERE UserName LIKE 'alic%';
