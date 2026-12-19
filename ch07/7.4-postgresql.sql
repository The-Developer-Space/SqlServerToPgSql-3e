-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 7.4  |  Section 7.4 Handling constraints and identity values during load
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: reads /data/orders_export.csv, a file the reader provides.
-- Licence: MIT (see LICENSE).

-- load with foreign keys unchecked (superuser or SET privilege)
BEGIN;
SET LOCAL session_replication_role = replica;
COPY orders FROM '/data/orders_export.csv' WITH (FORMAT csv, HEADER true);
COPY order_items FROM '/data/order_items_export.csv' WITH (FORMAT csv, HEADER true);
COMMIT;

-- or: add the constraint without scanning, then validate it later
ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_orders
    FOREIGN KEY (order_id) REFERENCES orders (order_id) NOT VALID;
ALTER TABLE order_items VALIDATE CONSTRAINT fk_order_items_orders;

-- every constraint that still has unchecked rows behind it
SELECT conrelid::regclass AS table_name, conname
FROM pg_constraint
WHERE NOT convalidated;
