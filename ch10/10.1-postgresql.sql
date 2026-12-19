-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 10.1  |  Section 10.3 pg_cron in practice
-- Target: PostgreSQL 19
-- Needs: pg_cron must be installed and preloaded.
-- Licence: MIT (see LICENSE).

-- enable pg_cron, then schedule a nightly cleanup
CREATE EXTENSION IF NOT EXISTS pg_cron;

SELECT cron.schedule(
    'nightly-session-cleanup',
    '0 2 * * *',
    $$DELETE FROM sessions WHERE expires_at < now() - INTERVAL '7 days'$$
);
