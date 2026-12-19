-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.21  |  Section 3.13 Collation, case sensitivity, and string comparison
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

CREATE COLLATION case_insensitive (provider = icu, locale = 'und-u-ks-level2', deterministic = false);

CREATE TABLE users (
    user_id   bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_name text COLLATE case_insensitive NOT NULL UNIQUE
);
