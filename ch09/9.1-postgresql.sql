-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 9.1  |  Section 9.2 Migrating CLR functions and procedures
-- Target: PostgreSQL 19
-- Needs: PL/Python (plpython3u) must be installed.
-- Licence: MIT (see LICENSE).

CREATE EXTENSION IF NOT EXISTS plpython3u;

CREATE FUNCTION predict_churn(features jsonb)
RETURNS numeric
LANGUAGE plpython3u
AS $$
    import json
    data = json.loads(features)
    return score_model(data)
$$;

SELECT customer_id, predict_churn(feature_vector)
FROM customer_features;
