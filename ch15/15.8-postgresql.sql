-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.8  |  Section 15.6 Vacuum and autovacuum tuning in depth
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

-- more aggressive autovacuum settings for a specific high-churn table
ALTER TABLE orders SET (
    autovacuum_vacuum_scale_factor = 0.02,
    autovacuum_vacuum_cost_limit = 2000
);
