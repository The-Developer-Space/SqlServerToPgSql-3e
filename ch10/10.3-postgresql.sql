-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 10.3  |  Section 10.3 pg_cron in practice
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Needs: pg_cron must be installed and preloaded.
-- License: MIT (see LICENSE).

-- a multi-step job as one function, scheduled once
CREATE OR REPLACE FUNCTION nightly_reconciliation() RETURNS void AS $$
BEGIN
    -- Step 1: flag stale orders
    UPDATE orders SET status = 'stale' WHERE status = 'pending' AND order_date < now() - INTERVAL '3 days';

    -- Step 2: only proceed to the summary rebuild if step 1 succeeded
    REFRESH MATERIALIZED VIEW daily_order_summary;
END;
$$ LANGUAGE plpgsql;

SELECT cron.schedule('nightly-reconciliation', '0 1 * * *', 'SELECT nightly_reconciliation()');
