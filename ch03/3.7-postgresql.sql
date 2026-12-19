-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.7  |  Section 3.6 Database objects and feature support
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

CREATE TABLE person (person_id bigint PRIMARY KEY, name text NOT NULL);
CREATE TABLE friends (
    from_id bigint NOT NULL REFERENCES person,
    to_id bigint NOT NULL REFERENCES person,
    start_date date,
    PRIMARY KEY (from_id, to_id)
);
CREATE INDEX friends_to_idx ON friends (to_id);

SELECT p2.name
FROM person AS p1
JOIN friends AS f ON f.from_id = p1.person_id
JOIN person AS p2 ON p2.person_id = f.to_id
WHERE p1.name = 'John';
