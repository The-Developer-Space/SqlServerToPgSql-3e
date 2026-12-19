-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.8  |  Section 8.6 MERGE, OUTPUT, and upsert patterns
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (PL/pgSQL body or statement that needs variables and parameters declared by its surrounding function).
-- License: MIT (see LICENSE).

-- RETURNING OLD/NEW, a closer match to OUTPUT inserted/deleted
UPDATE orders
SET status = 'shipped'
WHERE order_id = p_order_id
RETURNING OLD.status AS previous_status, NEW.status AS new_status;
