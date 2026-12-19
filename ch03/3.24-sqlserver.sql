-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.24  |  Section 3.16 Where SQL Server scores better
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- Licence: MIT (see LICENSE).

DECLARE @MeanAge INT = 100;
IF EXISTS (SELECT * FROM Users WHERE Age > @MeanAge)
    SELECT 'Yes';
ELSE
    SELECT 'No';
