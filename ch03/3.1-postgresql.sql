-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.1  |  Section 3.1 Database structure
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- query a table in another database as if it were local
CREATE EXTENSION IF NOT EXISTS postgres_fdw;

CREATE SERVER reporting_db
    FOREIGN DATA WRAPPER postgres_fdw
    OPTIONS (host 'reporting-db.internal', dbname 'reporting', port '5432');

CREATE USER MAPPING FOR CURRENT_USER
    SERVER reporting_db
    OPTIONS (user 'app_reader', password 'change_me');

IMPORT FOREIGN SCHEMA public
    LIMIT TO (daily_totals)
    FROM SERVER reporting_db INTO local_reporting;

-- daily_totals now queries exactly like a local table
SELECT * FROM local_reporting.daily_totals WHERE report_date = CURRENT_DATE;
