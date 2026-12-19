-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.6  |  Section 3.5 Case sensitivity of object names
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

CREATE TABLE audit_log (id int, "user" text);
INSERT INTO audit_log VALUES (1, 'alice');

SELECT user   FROM audit_log;   -- the current role in every row, not 'alice'
SELECT "user" FROM audit_log;   -- alice

-- after conversion: any object or column that still carries a reserved name
SELECT n.nspname, c.relname, a.attname, k.catdesc
FROM pg_attribute AS a
JOIN pg_class AS c ON c.oid = a.attrelid
JOIN pg_namespace AS n ON n.oid = c.relnamespace
JOIN pg_get_keywords() AS k ON k.word = a.attname
WHERE a.attnum > 0 AND NOT a.attisdropped
  AND c.relkind IN ('r', 'v', 'm', 'p', 'f')
  AND n.nspname NOT IN ('pg_catalog', 'information_schema')
  AND k.catcode IN ('R', 'T');
