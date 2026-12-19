-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing D.1  |  Section D.4 Running the check
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- MULE_INTERNAL databases (encoding removed)
SELECT datname FROM pg_database
WHERE pg_encoding_to_char(encoding)
      = 'MULE_INTERNAL';

-- names that contain a CR or LF
SELECT datname FROM pg_database
WHERE datname ~ '[\r\n]';
SELECT rolname FROM pg_roles
WHERE rolname ~ '[\r\n]';
SELECT spcname FROM pg_tablespace
WHERE spcname ~ '[\r\n]';
