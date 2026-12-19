-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.18  |  Section 3.13 Collation, case sensitivity, and string comparison
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

-- LIKE matches only alice, alicia (case-sensitive)
SELECT * FROM Users WHERE UserName LIKE 'alic%';

-- ILIKE matches Alice, Alicia, alice, alicia (case-insensitive)
SELECT * FROM Users WHERE UserName ILIKE 'alic%';
