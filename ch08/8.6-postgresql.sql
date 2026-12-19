-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.6  |  Section 8.5 Returning result sets: procedures vs. functions
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

-- must be a FUNCTION with an explicit return type to hand back rows
CREATE OR REPLACE FUNCTION get_top_customers(p_min_spend NUMERIC)
RETURNS TABLE (customer_id INT, customer_name VARCHAR, total_spend NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN
    RETURN QUERY
    SELECT cs.customer_id, cs.customer_name, cs.total_spend
    FROM customer_summary cs
    WHERE cs.total_spend >= p_min_spend
    ORDER BY cs.total_spend DESC;
END;
$$;

-- Called from a query, not with CALL
SELECT * FROM get_top_customers(1000);
