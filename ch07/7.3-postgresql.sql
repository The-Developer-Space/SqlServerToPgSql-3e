-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 7.3  |  Section 7.4 Handling constraints and identity values during load
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: reads /data/orders_export.csv, a file the reader provides.
-- Licence: MIT (see LICENSE).

-- defer constraint checking to the end of the transaction
BEGIN;
SET CONSTRAINTS ALL DEFERRED;
COPY orders FROM '/data/orders_export.csv' WITH (FORMAT csv, HEADER true);
COPY order_items FROM '/data/order_items_export.csv' WITH (FORMAT csv, HEADER true);
COMMIT;
