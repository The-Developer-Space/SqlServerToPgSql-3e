-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.11  |  Section 13.8 Assembling a monitoring stack
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

CREATE ROLE postgres_exporter LOGIN PASSWORD 'replace-with-a-secret';
GRANT pg_monitor TO postgres_exporter;
