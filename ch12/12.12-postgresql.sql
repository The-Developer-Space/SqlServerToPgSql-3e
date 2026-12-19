-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.12  |  Section 12.8 Auditing with pgAudit
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- enable pgAudit and configure session-level audit logging
CREATE EXTENSION IF NOT EXISTS pgaudit;
ALTER SYSTEM SET pgaudit.log = 'write, ddl';
SELECT pg_reload_conf();
