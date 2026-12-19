-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.15  |  Section 12.11 Dynamic Data Masking
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (needs psql variable :salt and the anon extension).
-- License: MIT (see LICENSE).

-- on the staging copy, never on production
UPDATE customers
SET email = 'user_' || substr(md5(customer_id::text || :'salt'), 1, 12) || '@example.test',
    phone = NULL;

-- or, with the extension preloaded, declare rules and apply them
SECURITY LABEL FOR anon ON COLUMN customers.full_name
    IS 'MASKED WITH FUNCTION anon.dummy_name()';
SELECT anon.anonymize_database();
