-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.10  |  Section 3.9 Table partitioning
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- range-partitioned by month
CREATE TABLE events (
    id BIGINT,
    event_time TIMESTAMPTZ NOT NULL,
    payload JSONB
) PARTITION BY RANGE (event_time);

CREATE TABLE events_2026_01 PARTITION OF events
    FOR VALUES FROM ('2026-01-01') TO ('2026-02-01');
