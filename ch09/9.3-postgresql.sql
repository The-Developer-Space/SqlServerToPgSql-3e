-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 9.3  |  Section 9.3 Replacing Service Broker
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- a simple notification, no durability guarantee
NOTIFY order_placed, '12345';
