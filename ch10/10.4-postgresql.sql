-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 10.4  |  Section 10.7 A worked example: ReportingDB's nightly SSIS package
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

-- the extraction step, using postgres_fdw against OrdersDB
-- (Chapter 3, Section 3.1 covers the CREATE SERVER/USER MAPPING setup)
INSERT INTO raw_orders_staging
SELECT * FROM orders_fdw.orders
WHERE order_date >= CURRENT_DATE - INTERVAL '1 day';
