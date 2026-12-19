-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.3  |  Section 12.2 Roles and permissions in practice
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- tables that exist today
GRANT SELECT ON ALL TABLES IN SCHEMA sales TO reporting;

-- tables the deployment role creates from now on
ALTER DEFAULT PRIVILEGES FOR ROLE deploy IN SCHEMA sales GRANT SELECT ON TABLES TO reporting;
