-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.16  |  Section 8.11 Table-valued parameters
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

-- Single-column case: array parameter
CREATE FUNCTION mark_orders_shipped(order_ids INT[])
RETURNS VOID LANGUAGE plpgsql AS $$
BEGIN
    UPDATE orders SET status = 'shipped'
    WHERE order_id = ANY(order_ids);
END;
$$;

-- Multi-column case: jsonb parameter
CREATE FUNCTION bulk_insert_line_items(items jsonb)
RETURNS VOID LANGUAGE plpgsql AS $$
BEGIN
    INSERT INTO order_line_items (order_id, sku, quantity)
    SELECT * FROM jsonb_to_recordset(items)
        AS x(order_id INT, sku TEXT, quantity INT);
END;
$$;
