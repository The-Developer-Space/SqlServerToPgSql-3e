#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 2.3  |  Section 2.8 Configuration and finding your way around
# License: MIT (see LICENSE).

psql -X -1 -v ON_ERROR_STOP=1 \
  -f migrate_orders.sql \
  "postgresql://app@db1/orders?sslmode=require"
# exit status 3: ON_ERROR_STOP stopped the script
