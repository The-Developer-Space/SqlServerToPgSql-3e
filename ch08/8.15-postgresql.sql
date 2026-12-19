-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.15  |  Section 8.10 Table variables vs. temporary tables
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (PL/pgSQL body or statement that needs variables and parameters declared by its surrounding function).
-- License: MIT (see LICENSE).

-- a table from a query
CREATE TEMPORARY TABLE staging AS
SELECT customer_id, order_total FROM orders WHERE order_date >= since_date;

-- inside PL/pgSQL: assign a variable, and fail if the row is missing or ambiguous
SELECT order_total INTO STRICT v_total FROM orders WHERE order_id = p_order_id;
