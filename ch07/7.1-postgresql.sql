-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 7.1  |  Section 7.3 Bulk loading with COPY
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: reads /data/orders_export.csv, a file the reader provides.
-- Licence: MIT (see LICENSE).

-- bulk load from a CSV file exported from SQL Server
COPY orders (order_id, customer_id, order_date, order_total, status)
FROM '/data/orders_export.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
