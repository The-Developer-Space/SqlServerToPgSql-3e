DO $$ DECLARE r text; BEGIN
  FOREACH r IN ARRAY ARRAY['reporting_role','reporting','support_readonly','app_user','deploy','report_reader','readonly'] LOOP
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = r) THEN EXECUTE format('DROP OWNED BY %I', r); EXECUTE format('DROP ROLE %I', r); END IF;
  END LOOP; END $$;
