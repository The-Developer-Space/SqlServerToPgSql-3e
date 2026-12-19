-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 7.6  |  Section 7.7 Validating with checksums
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

-- a comparable aggregate, hashing each row's text representation
SELECT SUM(('x' || substr(md5(t::text), 1, 8))::bit(32)::int) AS table_checksum
FROM orders t;
