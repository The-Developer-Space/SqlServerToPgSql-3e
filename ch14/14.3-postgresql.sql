-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 14.3  |  Section 14.3 Logical replication: PostgreSQL's answer to transactional replication
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

-- on the publisher (source) side
CREATE PUBLICATION orders_pub FOR TABLE orders, order_items;
