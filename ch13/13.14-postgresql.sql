-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.14  |  Section 13.11 Replacing maintenance plans and DBCC CHECKDB
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

CREATE EXTENSION amcheck;

-- lightweight: same lock as a plain SELECT
SELECT bt_index_check(index => 'orders_pkey'::regclass, heapallindexed => true);

-- thorough: blocks writes while it runs
SELECT bt_index_parent_check(index => 'orders_pkey'::regclass, heapallindexed => true);

-- one row for each corruption found in the table
SELECT * FROM verify_heapam('orders');
