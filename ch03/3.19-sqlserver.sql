-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.19  |  Section 3.13 Collation, case sensitivity, and string comparison
-- Target: SQL Server 2025 (17.x)
-- Licence: MIT (see LICENSE).

-- TRUE, trailing space is insignificant for VARCHAR comparison
SELECT CASE WHEN 'abc' = 'abc ' THEN 'TRUE' ELSE 'FALSE' END;

-- PostgreSQL returns FALSE for varchar and text, because trailing space is significant:
-- SELECT 'abc'::varchar = 'abc '::varchar;
