-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.10  |  Section 12.6 Row-Level Security in practice
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- the application sets this once per session, after authenticating
SET app.current_tenant_id = '42';
