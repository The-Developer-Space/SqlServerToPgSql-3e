-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.9  |  Section 8.7 Triggers, revisited
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

-- statement-level trigger with a transition table,
-- for logic that needs to see the whole affected batch at once
CREATE OR REPLACE FUNCTION recalc_category_totals() RETURNS TRIGGER AS $$
BEGIN
    UPDATE category_totals ct
    SET total = (SELECT SUM(order_total) FROM orders o WHERE o.category_id = ct.category_id)
    FROM (SELECT DISTINCT category_id FROM new_rows) affected
    WHERE ct.category_id = affected.category_id;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_recalc_category_totals
AFTER INSERT ON orders
REFERENCING NEW TABLE AS new_rows
FOR EACH STATEMENT EXECUTE FUNCTION recalc_category_totals();
