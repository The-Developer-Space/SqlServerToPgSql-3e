-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.4  |  Section 3.5 Case sensitivity of object names
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- in psql: write the words that need quoting to a file
\copy (SELECT word FROM pg_get_keywords() WHERE catcode IN ('R', 'T') ORDER BY word) TO 'pg_reserved.csv' CSV
