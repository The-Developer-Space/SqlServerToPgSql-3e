-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing C.1  |  Section C.2 The three options
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- Option 2 in practice, two workloads as separate
-- databases in one shared instance
CREATE DATABASE ordersdb;
CREATE DATABASE reportingdb;
