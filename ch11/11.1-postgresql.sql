-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 11.1  |  Section 11.5 A worked example: catching a hallucinated function mapping
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

-- Generated, incorrect: OCTET_LENGTH returns byte length, not character length
SELECT customer_id FROM customers WHERE OCTET_LENGTH(display_name) > 50;
