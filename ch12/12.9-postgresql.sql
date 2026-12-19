-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.9  |  Section 12.6 Row-Level Security in practice
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

-- the equivalent using native Row-Level Security
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

CREATE POLICY tenant_filter ON orders
    USING (tenant_id = current_setting('app.current_tenant_id')::int);
