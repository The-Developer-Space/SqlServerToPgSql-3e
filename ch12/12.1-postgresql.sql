-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.1  |  Section 12.2 Roles and permissions in practice
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

-- column-level grants replace a SQL Server DENY-based exception
GRANT SELECT (customer_id, order_date, order_total) ON orders TO reporting_role;
-- reporting_role can query these three columns but not, say, internal_notes
