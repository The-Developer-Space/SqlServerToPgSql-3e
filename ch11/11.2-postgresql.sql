-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 11.2  |  Section 11.5 A worked example: catching a hallucinated function mapping
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

-- Corrected during review, per Chapter 3, Section 3.12
SELECT customer_id FROM customers WHERE LENGTH(display_name) > 50;
