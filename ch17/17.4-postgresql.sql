-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 17.4  |  Section 17.5 A rollback drill: testing the documentation, not just writing it
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- no other session may be connected to the source database
CREATE DATABASE ordersdb_drill TEMPLATE ordersdb STRATEGY FILE_COPY;

-- when the drill is finished
DROP DATABASE ordersdb_drill;
