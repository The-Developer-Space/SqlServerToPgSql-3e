-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 4.1  |  Section 4.2 Inventorying what you actually have
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

-- a first-pass feature inventory for one database
SELECT 'CLR assemblies' AS Feature, COUNT(*) AS Count FROM sys.assemblies WHERE is_user_defined = 1
UNION ALL
SELECT 'Service Broker queues', COUNT(*) FROM sys.service_queues WHERE is_ms_shipped = 0
UNION ALL
SELECT 'Linked servers', COUNT(*) FROM sys.servers WHERE is_linked = 1
UNION ALL
SELECT 'Partitioned tables', COUNT(DISTINCT object_id) FROM sys.partitions WHERE partition_number > 1
UNION ALL
SELECT 'FILESTREAM columns', COUNT(*) FROM sys.columns WHERE is_filestream = 1
UNION ALL
SELECT 'Always Encrypted columns', COUNT(*) FROM sys.columns WHERE encryption_type IS NOT NULL
UNION ALL
SELECT 'SQL Server Agent jobs', COUNT(*) FROM msdb.dbo.sysjobs;
