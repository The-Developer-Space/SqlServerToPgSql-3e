-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.17  |  Section 3.12 CTEs: materialization and recursive syntax
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (assumes an employees table with manager_id; Listing 3.14 defines a different employees table).
-- Licence: MIT (see LICENSE).

-- RECURSIVE is required, or this is just a syntax error
WITH RECURSIVE org_chart AS (
    SELECT employee_id, manager_id, 0 AS level FROM employees WHERE manager_id IS NULL
    UNION ALL
    SELECT e.employee_id, e.manager_id, oc.level + 1
    FROM employees e JOIN org_chart oc ON e.manager_id = oc.employee_id
)
SELECT * FROM org_chart;
