-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.12  |  Section 3.11 Data type mapping
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

CREATE TYPE dbo.Ssn FROM varchar(11) NOT NULL;
GO

CREATE TABLE dbo.Employees (
  EmployeeId int PRIMARY KEY,
  TaxId dbo.Ssn
);
