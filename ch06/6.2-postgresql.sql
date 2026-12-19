-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 6.2  |  Section 6.6 Constraints and referential integrity
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE room_booking (
    booking_id  bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    room_id     integer NOT NULL,
    during      tstzrange NOT NULL,
    EXCLUDE USING gist (room_id WITH =, during WITH &&)
);

-- converting from start and end columns
INSERT INTO room_booking (room_id, during)
SELECT room_id, tstzrange(starts_at, ends_at) FROM staging_booking;
