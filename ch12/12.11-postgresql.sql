-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.11  |  Section 12.6 Row-Level Security in practice
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- a post-deploy check for RLS-enabled tables with no
-- policies defined, the specific gap the field note above describes
SELECT c.relname
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE c.relrowsecurity = true
  AND n.nspname = 'public'
  AND NOT EXISTS (
      SELECT 1 FROM pg_policies p
      WHERE p.schemaname = n.nspname AND p.tablename = c.relname
  );
-- Any row returned here is a table denying all access by default,
-- intentionally or not; treat a non-empty result as a failed deploy.
