-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 1.1  |  Section 1.10 A first taste: the same query, both platforms
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

SELECT
    c.customer_id,
    c.customer_name,
    SUM(o.order_total) AS total_spend
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_date >= NOW() - INTERVAL '90 days'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spend DESC
LIMIT 10;
