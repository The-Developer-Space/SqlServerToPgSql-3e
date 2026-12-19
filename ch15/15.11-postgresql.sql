-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.11  |  Section 15.10 Resource Governor
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

ALTER ROLE reporting_svc SET statement_timeout = '30s';
ALTER ROLE reporting_svc SET work_mem = '64MB';
ALTER ROLE reporting_svc CONNECTION LIMIT 10;
