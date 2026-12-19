-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.23  |  Section 8.16 A worked example: BillingDB's tax calculation and payment queue
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- tax calculation, converted from the CLR assembly
CREATE OR REPLACE FUNCTION calculate_order_tax(p_order_total NUMERIC, p_jurisdiction VARCHAR)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    v_rate NUMERIC;
BEGIN
    SELECT rate INTO v_rate FROM tax_rates WHERE jurisdiction = p_jurisdiction;
    IF v_rate IS NULL THEN
        RAISE EXCEPTION 'No tax rate configured for jurisdiction %', p_jurisdiction;
    END IF;
    RETURN ROUND(p_order_total * v_rate, 2);
END;
$$;
