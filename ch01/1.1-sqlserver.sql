-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 1.1  |  Section 1.10 A first taste: the same query, both platforms
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- Licence: MIT (see LICENSE).

SELECT TOP 10
    c.CustomerId,
    c.CustomerName,
    SUM(o.OrderTotal) AS TotalSpend
FROM Customers c
JOIN Orders o ON o.CustomerId = c.CustomerId
WHERE o.OrderDate >= DATEADD(day, -90, GETDATE())
GROUP BY c.CustomerId, c.CustomerName
ORDER BY TotalSpend DESC;
