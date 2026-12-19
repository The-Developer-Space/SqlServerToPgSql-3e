-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 7.8  |  Section 7.8 Validating data type fidelity with targeted spot-checks
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (placeholder inside IN ( /* a sample of IDs */ )).
-- Licence: MIT (see LICENSE).

-- check exact textual representation of a sample of timestamps
SELECT order_id, order_date::text
FROM orders
WHERE order_id IN (/* a sample of IDs, including some near midnight */)
ORDER BY order_id;
