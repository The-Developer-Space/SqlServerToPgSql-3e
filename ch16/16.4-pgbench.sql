-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 16.4  |  Section 16.3 The soak-in period
-- Licence: MIT (see LICENSE).

-- lookup_orders.sql
\set cust random(1, 100000)
SELECT order_id, order_total FROM orders WHERE customer_id = :cust ORDER BY order_date DESC LIMIT 20;
