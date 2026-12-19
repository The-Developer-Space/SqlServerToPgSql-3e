-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.14  |  Section 3.11 Data type mapping
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

SET TimeZone = 'UTC';
SELECT '2026-12-01 14:00:00+00'::timestamptz;
-- displays as 14:00:00+00

SET TimeZone = 'America/Chicago';
SELECT '2026-12-01 14:00:00+00'::timestamptz;
-- displays as 08:00:00-06, the same instant
