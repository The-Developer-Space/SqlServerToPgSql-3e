-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.15  |  Section 3.12 CTEs: materialization and recursive syntax
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- Licence: MIT (see LICENSE).

WITH AllUsers AS (SELECT * FROM Users)
SELECT * FROM AllUsers WHERE Id = 100;
