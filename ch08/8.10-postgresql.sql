-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.10  |  Section 8.7 Triggers, revisited
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

CREATE FUNCTION block_drop_table() RETURNS event_trigger AS $$
BEGIN
    RAISE EXCEPTION 'Dropping tables is not allowed here (%).', TG_TAG;
END;
$$ LANGUAGE plpgsql;

CREATE EVENT TRIGGER trg_block_drop_table
    ON ddl_command_start
    WHEN TAG IN ('DROP TABLE')
    EXECUTE FUNCTION block_drop_table();
