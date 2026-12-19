-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 9.5  |  Section 9.4 Distributed transactions
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

CREATE TABLE saga_instance (
    saga_id     uuid PRIMARY KEY,
    saga_type   text NOT NULL,
    step        int NOT NULL DEFAULT 0,
    status      text NOT NULL DEFAULT 'running'
        CHECK (status IN ('running', 'compensating',
                          'completed', 'failed')),
    updated_at  timestamptz NOT NULL DEFAULT now()
);

-- One step: change, saga state, next command
BEGIN;
UPDATE invoice SET state = 'reserved'
WHERE invoice_id = 42;
UPDATE saga_instance SET step = 1, updated_at = now()
WHERE saga_id = :'saga_id';
INSERT INTO outbox (saga_id, event_type, payload)
VALUES (:'saga_id', 'ReserveStock',
        '{"invoice_id": 42}');
COMMIT;
