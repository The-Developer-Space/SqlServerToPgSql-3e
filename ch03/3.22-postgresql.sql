-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.22  |  Section 3.15 Where PostgreSQL scores better
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (placeholder column list "( ... )").
-- License: MIT (see LICENSE).

CREATE TABLE IF NOT EXISTS customers ( ... );
