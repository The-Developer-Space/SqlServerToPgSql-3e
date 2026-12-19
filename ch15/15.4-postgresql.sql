-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.4  |  Section 15.5 Common post-migration performance patterns
-- Target: PostgreSQL 19
-- Requires: pg_plan_advice is new in PostgreSQL 19.
-- Licence: MIT (see LICENSE).

LOAD 'pg_plan_advice';

EXPLAIN (COSTS OFF, PLAN_ADVICE)
SELECT * FROM join_fact f JOIN join_dim d ON f.dim_id = d.id;
