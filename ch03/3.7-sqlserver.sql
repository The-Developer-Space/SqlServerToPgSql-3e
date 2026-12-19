-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.7  |  Section 3.6 Database objects and feature support
-- Target: SQL Server 2025 (17.x)
-- License: MIT (see LICENSE).

-- friends of John, from a node table and an edge table
SELECT Person2.Name
FROM Person AS Person1, Friends, Person AS Person2
WHERE MATCH(Person1-(Friends)->Person2)
  AND Person1.Name = 'John';
