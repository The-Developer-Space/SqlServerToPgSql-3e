-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.12  |  Section 3.11 Data type mapping
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

CREATE DOMAIN ssn AS varchar(11) NOT NULL;

CREATE TABLE employees (
  employee_id integer PRIMARY KEY,
  tax_id ssn
);
