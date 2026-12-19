-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 6.8  |  Section 6.14 Managing schema changes going forward
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

SET lock_timeout = '3s';   -- give up and retry instead of queueing every query behind us

-- 1. add the rule without scanning, then prove it
ALTER TABLE orders
    ADD CONSTRAINT orders_ship_date_set CHECK (ship_date IS NOT NULL) NOT VALID;
ALTER TABLE orders VALIDATE CONSTRAINT orders_ship_date_set;

-- 2. the valid CHECK proves there are no NULLs, so the table scan is skipped
ALTER TABLE orders ALTER COLUMN ship_date SET NOT NULL;
ALTER TABLE orders DROP CONSTRAINT orders_ship_date_set;
