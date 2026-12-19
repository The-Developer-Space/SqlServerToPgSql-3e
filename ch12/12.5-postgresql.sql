-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.5  |  Section 12.2 Roles and permissions in practice
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- group roles first, then login roles, then membership
CREATE ROLE report_readers NOLOGIN;
GRANT pg_read_all_data TO report_readers;

CREATE ROLE svc_orders LOGIN;          -- set the password from the secrets manager
GRANT report_readers TO svc_orders;
