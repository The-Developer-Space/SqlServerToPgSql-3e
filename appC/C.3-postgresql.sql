-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing C.3  |  Section C.4 The decision, and why
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- confirming a shared instance's actual database layout,
-- worth running against any environment you've inherited rather
-- than assuming from documentation alone
SELECT datname FROM pg_database WHERE NOT datistemplate;
--  datname
-- ------------
--  ordersdb
--  reportingdb
-- (billingdb is not here; it lives on its own separate instance)
