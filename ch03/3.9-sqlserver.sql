-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.9  |  Section 3.8 Triggers
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

-- inline trigger body, statement-level, batch of rows in `inserted`
CREATE TRIGGER TR_AuditCustomers ON Customers AFTER UPDATE AS
BEGIN
    INSERT INTO CustomerAudit (CustomerId, ChangedAt)
    SELECT CustomerId, GETDATE() FROM inserted;
END;
