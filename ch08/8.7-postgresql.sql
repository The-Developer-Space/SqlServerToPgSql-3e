-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.7  |  Section 8.6 MERGE, OUTPUT, and upsert patterns
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (PL/pgSQL body or statement that needs variables and parameters declared by its surrounding function).
-- License: MIT (see LICENSE).

-- ON CONFLICT expresses the same upsert more directly
INSERT INTO inventory_counts (product_id, quantity)
VALUES (p_product_id, p_delta)
ON CONFLICT (product_id)
DO UPDATE SET quantity = inventory_counts.quantity + EXCLUDED.quantity;
