-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 6.6  |  Section 6.12 Linked servers and cross-database queries
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

CREATE EXTENSION IF NOT EXISTS postgres_fdw;

CREATE SERVER orders_link FOREIGN DATA WRAPPER postgres_fdw
    OPTIONS (host 'orders-db.internal', dbname 'ordersdb', port '5432');

CREATE USER MAPPING FOR reporting_svc SERVER orders_link
    OPTIONS (user 'reporting_ro', password 'redacted');

IMPORT FOREIGN SCHEMA public
    LIMIT TO (orders)
    FROM SERVER orders_link INTO reporting_staging;

SELECT order_id, order_total
FROM reporting_staging.orders
WHERE order_date >= now() - interval '7 days';
