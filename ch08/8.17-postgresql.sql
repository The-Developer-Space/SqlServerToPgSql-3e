-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.17  |  Section 8.12 Transactions, savepoints, and nested-transaction emulation
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

-- 1. Explicit savepoint
BEGIN;
INSERT INTO orders (customer_id, order_total)
    VALUES (501, 249.00);
SAVEPOINT before_payment;
UPDATE accounts SET balance = balance - 249.00
    WHERE customer_id = 501;
-- if the UPDATE fails, the application sends:
--   ROLLBACK TO SAVEPOINT before_payment;
--   UPDATE orders SET status = 'payment_failed'
--       WHERE customer_id = 501;
RELEASE SAVEPOINT before_payment;
COMMIT;

-- 2. The same logic in PL/pgSQL
BEGIN;
INSERT INTO orders (customer_id, order_total)
    VALUES (501, 249.00);
DO $$
BEGIN
    UPDATE accounts SET balance = balance - 249.00
        WHERE customer_id = 501;
    IF (SELECT balance FROM accounts
            WHERE customer_id = 501) < 0 THEN
        RAISE EXCEPTION 'insufficient funds';
    END IF;
EXCEPTION WHEN raise_exception THEN
    -- the block's implicit savepoint undid the UPDATE
    UPDATE orders SET status = 'payment_failed'
        WHERE customer_id = 501;
END;
$$;
COMMIT;
