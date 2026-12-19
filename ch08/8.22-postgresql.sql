-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.22  |  Section 8.15 Testing converted procedural code
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Needs: pgTAP must be installed.
-- Licence: MIT (see LICENSE).

-- pgTAP: verify update_loyalty_tier (Section 8.4) sets the right tier
SELECT plan(1);

INSERT INTO customers (customer_id, customer_name) VALUES (999, 'Test Customer');
INSERT INTO orders (customer_id, order_total) VALUES (999, 12000);

CALL update_loyalty_tier(999);

SELECT is(
    (SELECT loyalty_tier FROM customers WHERE customer_id = 999),
    'platinum',
    'Customer with $12,000 spend should be platinum tier'
);

SELECT * FROM finish();
