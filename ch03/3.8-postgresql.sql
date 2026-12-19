-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.8  |  Section 3.6 Database objects and feature support
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

WITH RECURSIVE reach (person_id, depth) AS (
    SELECT f.to_id, 1
    FROM friends AS f
    JOIN person AS p ON p.person_id = f.from_id
    WHERE p.name = 'John'
  UNION
    SELECT f.to_id, r.depth + 1
    FROM reach AS r
    JOIN friends AS f ON f.from_id = r.person_id
    WHERE r.depth < 6
)
SELECT p.name, MIN(r.depth) AS hops
FROM reach AS r
JOIN person AS p ON p.person_id = r.person_id
GROUP BY p.name
ORDER BY hops, p.name;
