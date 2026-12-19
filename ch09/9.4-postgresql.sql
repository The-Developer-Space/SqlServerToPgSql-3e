-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 9.4  |  Section 9.3 Replacing Service Broker
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- A listening session (application code, or another database session)
LISTEN order_placed;
