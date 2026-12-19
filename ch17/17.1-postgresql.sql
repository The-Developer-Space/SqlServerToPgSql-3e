-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 17.1  |  Section 17.2 Correctness validation under real production load
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

-- a post-cutover sanity check comparing each day's order
-- volume and total against the trailing 90-day pattern, rather than
-- assuming every day should match an arbitrary fixed threshold
SELECT
    order_date,
    COUNT(*)         AS order_count,
    SUM(order_total)  AS daily_total,
    AVG(SUM(order_total)) OVER (
        ORDER BY order_date
        ROWS BETWEEN 90 PRECEDING AND 1 PRECEDING
    )                 AS trailing_90d_avg_daily_total
FROM orders
WHERE order_date >= '2026-01-15'  -- cutover date
GROUP BY order_date
ORDER BY order_date;
