-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 12.4  |  Section 12.2 Roles and permissions in practice
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

SELECT sp.name AS LoginName, sp.type_desc, sp.is_disabled, rp.name AS ServerRole
FROM sys.server_principals AS sp
LEFT JOIN sys.server_role_members AS srm ON srm.member_principal_id = sp.principal_id
LEFT JOIN sys.server_principals AS rp ON rp.principal_id = srm.role_principal_id
WHERE sp.type IN ('S', 'U', 'G')   -- SQL login, Windows login, Windows group
  AND sp.name NOT LIKE '##%'
ORDER BY sp.name;
