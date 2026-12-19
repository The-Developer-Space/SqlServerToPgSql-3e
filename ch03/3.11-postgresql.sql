-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.11  |  Section 3.10 Full-text search
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

-- native full-text search
SELECT * FROM articles
WHERE to_tsvector('english', body) @@ to_tsquery('english', 'postgresql & migration');
