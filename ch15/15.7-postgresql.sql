-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 15.7  |  Section 15.5 Common post-migration performance patterns
-- Target: PostgreSQL 19
-- License: MIT (see LICENSE).

-- indexes on the same table with the same columns, operator classes, expressions, and predicate
SELECT indrelid::regclass AS table_name,
       array_agg(indexrelid::regclass) AS same_definition
FROM pg_index
GROUP BY indrelid, indkey::text, indclass::text, indisunique,
         coalesce(indexprs::text, ''), coalesce(indpred::text, '')
HAVING count(*) > 1;
