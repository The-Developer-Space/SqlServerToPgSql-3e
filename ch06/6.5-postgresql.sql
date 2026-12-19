-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 6.5  |  Section 6.11 Validating the converted schema
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- the equivalent counts
SELECT table_type, COUNT(*) FROM information_schema.tables
WHERE table_schema = 'public'
GROUP BY table_type;

SELECT COUNT(*) AS constraint_count, constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'public'
GROUP BY constraint_type;
