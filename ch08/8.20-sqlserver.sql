-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.20  |  Section 8.12 Transactions, savepoints, and nested-transaction emulation
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

WITH NextJob AS (
    SELECT TOP (1) *
    FROM dbo.JobQueue WITH (UPDLOCK, READPAST, ROWLOCK)
    WHERE Status = 'pending'
    ORDER BY Id
)
UPDATE NextJob SET Status = 'running'
OUTPUT inserted.Id, inserted.Payload;
