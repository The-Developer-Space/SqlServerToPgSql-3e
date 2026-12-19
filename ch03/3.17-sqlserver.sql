-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.17  |  Section 3.12 CTEs: materialization and recursive syntax
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- Licence: MIT (see LICENSE).

-- no special keyword needed
WITH OrgChart AS (
    SELECT EmployeeId, ManagerId, 0 AS Level FROM Employees WHERE ManagerId IS NULL
    UNION ALL
    SELECT e.EmployeeId, e.ManagerId, oc.Level + 1
    FROM Employees e JOIN OrgChart oc ON e.ManagerId = oc.EmployeeId
)
SELECT * FROM OrgChart;
