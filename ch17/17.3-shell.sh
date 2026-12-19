#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 17.3  |  Section 17.5 A rollback drill: testing the documentation, not just writing it
# License: MIT (see LICENSE).

# A lightweight rollback-readiness check: run the reverse schema
# script against a disposable snapshot, inside a transaction that's
# rolled back regardless of outcome, confirming it still applies
# cleanly against the schema as it exists today
psql -d ordersdb_snapshot -v ON_ERROR_STOP=1 <<'SQL'
BEGIN;
\i rollback/01_recreate_sqlserver_compatible_schema.sql
ROLLBACK;
SQL
