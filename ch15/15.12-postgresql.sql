-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.12  |  Section 15.11 Parameter sniffing, prepared statements, and plan caching
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

PREPARE orders_by_status (text) AS
    SELECT order_id, order_total FROM orders WHERE status = $1;

-- a generic plan shows $1, a custom plan shows the value
EXPLAIN (COSTS OFF) EXECUTE orders_by_status('pending');

SELECT name, generic_plans, custom_plans FROM pg_prepared_statements;

-- the OPTION (RECOMPILE) equivalent, scoped to one role
ALTER ROLE reporting_svc SET plan_cache_mode = force_custom_plan;
