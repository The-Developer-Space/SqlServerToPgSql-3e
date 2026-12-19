#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 13.15  |  Section 13.11 Replacing maintenance plans and DBCC CHECKDB
# Licence: MIT (see LICENSE).

# check every supported object in one database
pg_amcheck orders_db
