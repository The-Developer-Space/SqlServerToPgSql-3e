-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.14  |  Section 8.10 Table variables vs. temporary tables
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- Licence: MIT (see LICENSE).

DECLARE @Staging TABLE (CustomerId INT, NewTier VARCHAR(20));

INSERT INTO @Staging
SELECT CustomerId, dbo.CalculateTier(LifetimeValue)
FROM Customers WHERE TierReviewDue = 1;
