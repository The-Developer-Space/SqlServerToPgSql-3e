-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.10  |  Section 15.7 Cost optimization: right-sizing
-- Target: PostgreSQL 19
-- Needs: pg_cron must be installed and preloaded.
-- License: MIT (see LICENSE).

CREATE TABLE capacity_history (
    captured_at timestamptz NOT NULL DEFAULT now(),
    database_name name NOT NULL,
    size_bytes bigint NOT NULL
);

-- every day at 02:00
SELECT cron.schedule('capacity-snapshot', '0 2 * * *',
  $$INSERT INTO capacity_history (database_name, size_bytes)
    SELECT datname, pg_database_size(datname) FROM pg_database WHERE NOT datistemplate$$);

-- growth per day over the last 90 days, and days until a 2 TB volume is full
SELECT database_name,
       pg_size_pretty((regr_slope(size_bytes, extract(epoch FROM captured_at)) * 86400)::bigint) AS growth_per_day,
       round((2e12 - max(size_bytes)) / NULLIF(regr_slope(size_bytes, extract(epoch FROM captured_at)) * 86400, 0)) AS days_until_full
FROM capacity_history
WHERE captured_at > now() - interval '90 days'
GROUP BY database_name;
