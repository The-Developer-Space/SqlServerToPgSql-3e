-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.5  |  Section 8.4 Translating a stored procedure: control flow and variables
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

CREATE PROCEDURE dbo.UpdateLoyaltyTier
    @CustomerId INT
AS
BEGIN
    DECLARE @TotalSpend DECIMAL(10,2);
    DECLARE @Tier VARCHAR(20);

    SELECT @TotalSpend = SUM(OrderTotal)
    FROM dbo.Orders
    WHERE CustomerId = @CustomerId;

    IF @TotalSpend >= 10000
        SET @Tier = 'platinum';
    ELSE IF @TotalSpend >= 2500
        SET @Tier = 'gold';
    ELSE
        SET @Tier = 'standard';

    UPDATE dbo.Customers
    SET LoyaltyTier = @Tier
    WHERE CustomerId = @CustomerId;
END;
