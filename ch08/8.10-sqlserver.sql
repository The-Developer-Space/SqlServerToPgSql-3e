-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.10  |  Section 8.7 Triggers, revisited
-- Target: SQL Server 2025 (17.x)
-- Licence: MIT (see LICENSE).

CREATE TRIGGER TR_BlockDropTable ON DATABASE
FOR DROP_TABLE
AS
BEGIN
    RAISERROR ('Dropping tables is not allowed here.', 16, 1);
    ROLLBACK;
END;
