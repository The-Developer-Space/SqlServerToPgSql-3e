-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.2  |  Section 8.3 SQL syntax differences
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

SELECT c.customer_id,
  string_agg(o.order_ref, ', '
             ORDER BY o.order_date) AS refs
FROM customers AS c
LEFT JOIN orders AS o
  ON o.customer_id = c.customer_id
GROUP BY c.customer_id;
