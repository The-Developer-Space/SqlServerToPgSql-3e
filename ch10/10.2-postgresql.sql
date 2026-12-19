-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 10.2  |  Section 10.3 pg_cron in practice
-- Target: PostgreSQL 19
-- Needs: pg_cron must be installed and preloaded.
-- License: MIT (see LICENSE).

-- check recent run history and failures for a job
SELECT jobid, status, return_message, start_time, end_time
FROM cron.job_run_details
WHERE jobid = (SELECT jobid FROM cron.job WHERE jobname = 'nightly-session-cleanup')
ORDER BY start_time DESC
LIMIT 10;
