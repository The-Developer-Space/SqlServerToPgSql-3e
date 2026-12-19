-- Sample schema that the book's SQL Server listings assume. Loaded into each bookverify_<chapter> database before its listings run.
CREATE TABLE dbo.Customers (CustomerId int IDENTITY(1,1) PRIMARY KEY, CustomerName nvarchar(100) NOT NULL DEFAULT 'x', DisplayName nvarchar(100), FullName nvarchar(100),
  Email nvarchar(200), Phone nvarchar(30), City nvarchar(60), PostalCode nvarchar(20), LoyaltyTier nvarchar(20) DEFAULT 'standard', LifetimeValue decimal(12,2) DEFAULT 0, TierReviewDue bit DEFAULT 0);
CREATE TABLE dbo.Orders (OrderId int IDENTITY(1,1) PRIMARY KEY, CustomerId int REFERENCES dbo.Customers, OrderRef nvarchar(30), OrderDate datetime2 DEFAULT SYSDATETIME(),
  OrderTotal decimal(12,2) NOT NULL DEFAULT 0, Status nvarchar(20) DEFAULT 'new', InternalNotes nvarchar(max), ShipDate date, TenantId int);
CREATE TABLE dbo.Users (Id int PRIMARY KEY, UserName nvarchar(60), Name nvarchar(100), Email nvarchar(200));
CREATE TABLE dbo.JobQueue (Id bigint IDENTITY(1,1) PRIMARY KEY, Status nvarchar(20) DEFAULT 'pending', Payload nvarchar(max), StartedAt datetime2);
CREATE TABLE dbo.InventoryCounts (ProductId int PRIMARY KEY, Quantity int);
CREATE TABLE dbo.CustomerAudit (CustomerId int, ChangedAt datetime2);
CREATE TABLE dbo.Accounts (CustomerId int PRIMARY KEY, Balance decimal(12,2) DEFAULT 0);
SET IDENTITY_INSERT dbo.Customers ON; INSERT INTO dbo.Customers (CustomerId, CustomerName) VALUES (100,'Test A'),(501,'Test B'),(999,'Test C'); SET IDENTITY_INSERT dbo.Customers OFF;
