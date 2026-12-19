-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.3  |  Section 15.4 Reading EXPLAIN
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

EXPLAIN (ANALYZE, BUFFERS)
SELECT c.customer_name, SUM(o.order_total)
FROM customers c JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_date >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY c.customer_name;
