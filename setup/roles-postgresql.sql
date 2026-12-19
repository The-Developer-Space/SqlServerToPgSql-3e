-- dummy NOLOGIN roles that listings in chapters 12 to 15 grant to; removed again by pg_roles_drop.sql at the end of the run
DO $$ DECLARE r text; BEGIN
  FOREACH r IN ARRAY ARRAY['reporting_role','reporting','support_readonly','app_user','deploy','report_reader','readonly'] LOOP
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = r) THEN EXECUTE format('CREATE ROLE %I NOLOGIN', r); END IF;
  END LOOP; END $$;
