-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.2  |  Section 12.2 Roles and permissions in practice
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

BEGIN;
CREATE PROCEDURE app.approve_order(p_order_id integer)
LANGUAGE sql
SECURITY DEFINER
SET search_path = app, pg_temp
AS $$ UPDATE app.orders SET status = 'approved' WHERE order_id = p_order_id; $$;
REVOKE ALL ON PROCEDURE app.approve_order(integer) FROM PUBLIC;
GRANT EXECUTE ON PROCEDURE app.approve_order(integer) TO app_user;
COMMIT;
