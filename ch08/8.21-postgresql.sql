-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.21  |  Section 8.13 System variables: @@ROWCOUNT, @@ERROR, and identity functions
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (PL/pgSQL body or statement that needs variables and parameters declared by its surrounding function).
-- Licence: MIT (see LICENSE).

INSERT INTO orders (customer_id, order_total)
VALUES (501, 249.00)
RETURNING order_id INTO v_new_id;

GET DIAGNOSTICS v_rows = ROW_COUNT;
