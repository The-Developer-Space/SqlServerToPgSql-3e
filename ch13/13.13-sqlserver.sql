-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 13.13  |  Section 13.10 Extended Events
-- Target: SQL Server 2025 (17.x)
-- Licence: MIT (see LICENSE).

CREATE EVENT SESSION SlowQueries ON SERVER
ADD EVENT sqlserver.sql_statement_completed(
    ACTION (sqlserver.sql_text, sqlserver.database_name)
    WHERE duration > 1000000) -- microseconds
ADD TARGET package0.event_file(SET filename = 'slow_queries.xel');

ALTER EVENT SESSION SlowQueries ON SERVER STATE = START;
