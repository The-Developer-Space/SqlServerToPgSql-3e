-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 3.9  |  Section 3.8 Triggers
-- Target: PostgreSQL 19
-- Setup: where this refers to customers, orders and similar tables, load setup/sample-schema-postgresql.sql first.
-- Licence: MIT (see LICENSE).

-- trigger function (row-level), then the trigger that references it
CREATE FUNCTION audit_customers() RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO customer_audit (customer_id, changed_at)
    VALUES (NEW.customer_id, NOW());
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_audit_customers
AFTER UPDATE ON customers
FOR EACH ROW EXECUTE FUNCTION audit_customers();
