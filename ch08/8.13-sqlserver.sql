-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.13  |  Section 8.9 Cursors and PL/pgSQL alternatives
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- Licence: MIT (see LICENSE).

DECLARE @OrderId INT, @Total NUMERIC(10,2);
DECLARE OrderCursor CURSOR FOR
    SELECT OrderId, OrderTotal FROM Orders WHERE Status = 'pending';

OPEN OrderCursor;
FETCH NEXT FROM OrderCursor INTO @OrderId, @Total;
WHILE @@FETCH_STATUS = 0
BEGIN
    EXEC RecalculateOrderTotal @OrderId, @Total;
    FETCH NEXT FROM OrderCursor INTO @OrderId, @Total;
END;
CLOSE OrderCursor;
DEALLOCATE OrderCursor;
