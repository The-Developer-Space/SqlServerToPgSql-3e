-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.16  |  Section 3.12 CTEs: materialization and recursive syntax
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

-- force non-materialization (usually the default anyway on 12+)
WITH AllUsers AS NOT MATERIALIZED (SELECT * FROM Users)
SELECT * FROM AllUsers WHERE Id = 100;
