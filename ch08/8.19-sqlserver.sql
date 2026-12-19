-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.19  |  Section 8.12 Transactions, savepoints, and nested-transaction emulation
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

BEGIN TRAN;
DECLARE @Rc int;
EXEC @Rc = sp_getapplock @Resource = 'nightly_close', @LockMode = 'Exclusive',
     @LockOwner = 'Transaction', @LockTimeout = 0;
IF @Rc < 0 ROLLBACK;
