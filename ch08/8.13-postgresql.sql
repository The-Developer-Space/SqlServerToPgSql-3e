-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.13  |  Section 8.9 Cursors and PL/pgSQL alternatives
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

DO $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN SELECT order_id, order_total FROM orders WHERE status = 'pending'
    LOOP
        PERFORM recalculate_order_total(r.order_id, r.order_total);
    END LOOP;
END;
$$;
