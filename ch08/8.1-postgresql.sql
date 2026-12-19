-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.1  |  Section 8.2 Built-in functions and operators
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (first statement is meant to fail (comment says so)).
-- License: MIT (see LICENSE).

-- fails: operator does not exist: integer = text
SELECT o.* FROM orders AS o JOIN staging_ids AS s ON o.customer_id = s.customer_id_text;

-- works: cast the text side, not the indexed column
SELECT o.* FROM orders AS o JOIN staging_ids AS s ON o.customer_id = s.customer_id_text::integer;
