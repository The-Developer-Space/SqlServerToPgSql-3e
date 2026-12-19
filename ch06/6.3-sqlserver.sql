-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 6.3  |  Section 6.10 A worked example: converting OrdersDB's core table
-- Target: SQL Server 2025 (17.x)
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-sqlserver.sql first.
-- License: MIT (see LICENSE).

CREATE TABLE dbo.Orders (
    OrderId INT IDENTITY(1,1) PRIMARY KEY,
    CustomerId INT NOT NULL,
    OrderDate DATETIME2(3) NOT NULL DEFAULT GETDATE(),
    OrderTotal DECIMAL(10,2) NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'pending',
    ShipDate DATE,
    IsRush AS (CASE WHEN OrderTotal > 500 THEN 1 ELSE 0 END) PERSISTED,
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerId)
        REFERENCES dbo.Customers (CustomerId) ON DELETE CASCADE
);

CREATE INDEX IX_Orders_OpenOrders ON dbo.Orders (OrderDate)
    WHERE Status <> 'completed';
