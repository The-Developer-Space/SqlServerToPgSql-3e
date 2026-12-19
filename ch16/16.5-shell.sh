#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 16.5  |  Section 16.3 The soak-in period
# License: MIT (see LICENSE).

# built-in scenario, on a scratch database only (-i creates the pgbench tables)
pgbench -i -s 50 scratchdb
pgbench -c 16 -j 4 -T 300 -P 10 scratchdb

# custom mix, 90 percent lookups and 10 percent reports, against the restored copy
pgbench -c 32 -j 4 -T 600 -P 30 -r -f lookup_orders.sql@9 -f daily_report.sql@1 appdb_copy
