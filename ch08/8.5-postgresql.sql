-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.5  |  Section 8.4 Translating a stored procedure: control flow and variables
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

CREATE OR REPLACE PROCEDURE update_loyalty_tier(p_customer_id INT)
LANGUAGE plpgsql
AS $$
DECLARE
    v_total_spend NUMERIC(10,2);
    v_tier VARCHAR(20);
BEGIN
    SELECT SUM(order_total) INTO v_total_spend
    FROM orders
    WHERE customer_id = p_customer_id;

    IF v_total_spend >= 10000 THEN
        v_tier := 'platinum';
    ELSIF v_total_spend >= 2500 THEN
        v_tier := 'gold';
    ELSE
        v_tier := 'standard';
    END IF;

    UPDATE customers
    SET loyalty_tier = v_tier
    WHERE customer_id = p_customer_id;
END;
$$;
