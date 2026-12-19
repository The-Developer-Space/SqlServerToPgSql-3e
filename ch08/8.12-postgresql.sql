-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 8.12  |  Section 8.8 Error handling and dynamic SQL
-- Target: PostgreSQL 19
-- Note: a fragment that shows the idea; it does not run on its own (PL/pgSQL body or statement that needs variables and parameters declared by its surrounding function).
-- Licence: MIT (see LICENSE).

-- safe dynamic SQL using format()'s %I/%L placeholders
EXECUTE format('UPDATE %I SET status = %L WHERE order_id = %L', p_table_name, p_status, p_order_id);
