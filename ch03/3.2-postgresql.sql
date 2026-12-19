-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.2  |  Section 3.2 Concurrency control
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

BEGIN ISOLATION LEVEL REPEATABLE READ READ ONLY;
SELECT count(*), sum(order_total) FROM orders;
SELECT customer_id, order_total FROM orders ORDER BY order_total DESC LIMIT 10;
COMMIT;
