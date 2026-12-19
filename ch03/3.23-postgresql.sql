-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.23  |  Section 3.15 Where PostgreSQL scores better
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (bulk insert into a customers(id, name) table that the example assumes).
-- Licence: MIT (see LICENSE).

INSERT INTO customers (id, name)
SELECT id, md5(random()::text)
FROM generate_series(1, 1000000) AS id;
