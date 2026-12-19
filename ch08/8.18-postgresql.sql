-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.18  |  Section 8.12 Transactions, savepoints, and nested-transaction emulation
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: this listing is meant to fail. The second INSERT raises a duplicate key error and the transaction can only be rolled back.
-- License: MIT (see LICENSE).

BEGIN;
INSERT INTO orders (order_id, customer_id) VALUES (1, 501);
-- fails with a duplicate key error if order 1 already exists
INSERT INTO orders (order_id, customer_id) VALUES (1, 502);
-- rejected: current transaction is aborted, commands ignored until end of transaction block
INSERT INTO orders (order_id, customer_id) VALUES (2, 503);
ROLLBACK;
