-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.6  |  Section 8.5 Returning result sets: procedures vs. functions
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

-- an ad hoc result set from a stored procedure
CREATE PROCEDURE dbo.GetTopCustomers
    @MinSpend DECIMAL(10,2)
AS
BEGIN
    SELECT CustomerId, CustomerName, TotalSpend
    FROM dbo.CustomerSummary
    WHERE TotalSpend >= @MinSpend
    ORDER BY TotalSpend DESC;
END;
