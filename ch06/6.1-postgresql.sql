-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 6.1  |  Section 6.2 Data types in practice
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

CREATE TYPE order_status AS ENUM ('new', 'paid', 'shipped', 'cancelled');
ALTER TYPE order_status ADD VALUE 'refunded' AFTER 'shipped';

SELECT unnest(enum_range(NULL::order_status));   -- values in sort order
