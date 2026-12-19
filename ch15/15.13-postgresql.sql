-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.13  |  Section 15.12 Planner statistics beyond ANALYZE
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

-- tell the planner that city and postal_code are not independent
CREATE STATISTICS customers_city_zip (dependencies, mcv) ON city, postal_code FROM customers;
ANALYZE customers;

-- more detail for one skewed column
ALTER TABLE orders ALTER COLUMN status SET STATISTICS 1000;
ANALYZE orders;
