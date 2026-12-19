-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.14  |  Section 12.11 Dynamic Data Masking
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

CREATE VIEW customers_masked AS
SELECT
    customer_id,
    regexp_replace(email, '^(.).*(@.*)$', '\1***\2') AS email,
    'XXX-XXX-' || right(phone, 4) AS phone
FROM customers;

REVOKE SELECT ON customers FROM support_readonly;
GRANT SELECT ON customers_masked TO support_readonly;
