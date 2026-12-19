-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 9.2  |  Section 9.2 Migrating CLR functions and procedures
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

COPY staging_orders
FROM PROGRAM 'gunzip -c /data/inbox/orders.csv.gz'
WITH (FORMAT csv, HEADER true);
