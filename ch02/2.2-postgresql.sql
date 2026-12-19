-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 2.2  |  Section 2.4 Release cadence and supported versions
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- exact version and build details
SELECT version();

-- A cleaner, more scriptable form
SHOW server_version;
