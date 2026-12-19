-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.3  |  Section 8.3 SQL syntax differences
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

SELECT l.sku, l.qty
FROM order_docs AS d
CROSS JOIN LATERAL
  jsonb_to_recordset(d.doc -> 'lines')
  AS l(sku text, qty integer);
