-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.11  |  Section 8.8 Error handling and dynamic SQL
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Note: a fragment that shows the idea; it does not run on its own (PL/pgSQL body or statement that needs variables and parameters declared by its surrounding function).
-- Licence: MIT (see LICENSE).

BEGIN
    INSERT INTO orders (customer_id, order_total) VALUES (p_customer_id, p_total);
EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'Customer % does not exist, skipping', p_customer_id;
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Unexpected error inserting order: % (SQLSTATE %)', SQLERRM, SQLSTATE;
END;
