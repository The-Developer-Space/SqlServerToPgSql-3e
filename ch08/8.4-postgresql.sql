-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.4  |  Section 8.3 SQL syntax differences
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- License: MIT (see LICENSE).

SELECT t.sku, t.qty
FROM order_xml AS d,
     XMLTABLE('/order/line' PASSING d.doc
              COLUMNS sku text PATH '@sku', qty integer PATH '@qty') AS t;
