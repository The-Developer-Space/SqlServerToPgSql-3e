-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.20  |  Section 3.13 Collation, case sensitivity, and string comparison
-- Target: PostgreSQL 19
-- Note: needs a database named appdb and an old collation version; run by hand.
-- Licence: MIT (see LICENSE).

-- collations whose recorded version differs from the library in use
SELECT c.collname, c.collversion, pg_collation_actual_version(c.oid) AS actual_version
FROM pg_collation AS c
WHERE c.collversion <> pg_collation_actual_version(c.oid);

-- after rebuilding the dependent indexes
REINDEX DATABASE CONCURRENTLY appdb;
ALTER COLLATION "und-x-icu" REFRESH VERSION;
