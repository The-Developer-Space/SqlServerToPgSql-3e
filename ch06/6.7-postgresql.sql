-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 6.7  |  Section 6.14 Managing schema changes going forward
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

-- V17__add_orders_priority_column.sql (Flyway naming convention)
ALTER TABLE orders
    ADD COLUMN priority SMALLINT NOT NULL DEFAULT 0;

CREATE INDEX ix_orders_priority ON orders (priority)
    WHERE priority > 0;
