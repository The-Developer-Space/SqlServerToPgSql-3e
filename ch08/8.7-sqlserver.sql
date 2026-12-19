-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.7  |  Section 8.6 MERGE, OUTPUT, and upsert patterns
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

-- MERGE used purely for an upsert
MERGE dbo.InventoryCounts AS target
USING (SELECT @ProductId AS ProductId, @Delta AS Delta) AS source
ON target.ProductId = source.ProductId
WHEN MATCHED THEN
    UPDATE SET Quantity = target.Quantity + source.Delta
WHEN NOT MATCHED THEN
    INSERT (ProductId, Quantity) VALUES (source.ProductId, source.Delta);
