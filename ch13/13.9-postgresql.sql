-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.9  |  Section 13.6 Table and index bloat
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Requires: REPACK is new in PostgreSQL 19.
-- License: MIT (see LICENSE).

-- rewrite a bloated table; ACCESS EXCLUSIVE lock for the whole operation
REPACK orders;

-- the same rewrite while reads and writes continue
REPACK (CONCURRENTLY) orders;

-- rewrite in index order, as CLUSTER did
REPACK orders USING INDEX orders_pkey;
