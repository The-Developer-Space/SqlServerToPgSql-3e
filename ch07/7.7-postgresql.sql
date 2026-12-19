-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 7.7  |  Section 7.8 Validating data type fidelity with targeted spot-checks
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

-- spot-check trailing-space sensitivity on a migrated join key
SELECT o.order_id, o.customer_id
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;
