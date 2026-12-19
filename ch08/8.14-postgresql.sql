-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.14  |  Section 8.10 Table variables vs. temporary tables
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (ON COMMIT DROP table needs an open transaction block).
-- License: MIT (see LICENSE).

CREATE TEMPORARY TABLE staging (customer_id INT, new_tier VARCHAR(20))
    ON COMMIT DROP;

INSERT INTO staging
SELECT customer_id, calculate_tier(lifetime_value)
FROM customers WHERE tier_review_due;
