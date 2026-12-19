-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing C.2  |  Section C.2 The three options
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (creates empty schemas, then queries tables that the text only describes).
-- Licence: MIT (see LICENSE).

-- Option 3 in practice, the same two workloads as
-- schemas in a single database, joinable directly with no
-- postgres_fdw step at all
CREATE SCHEMA orders;
CREATE SCHEMA reporting;

SELECT o.order_id, s.summary_date
FROM orders.orders o
JOIN reporting.daily_order_summary s ON s.order_date = o.order_date;
