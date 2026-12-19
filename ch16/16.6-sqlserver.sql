-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 16.6  |  Section 16.4 A cutover runbook
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

-- hard backstop, revoke write access during the freeze window
DENY INSERT, UPDATE, DELETE ON SCHEMA::dbo TO AppUser;
