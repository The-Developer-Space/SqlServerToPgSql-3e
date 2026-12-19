#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 13.12  |  Section 13.8 Assembling a monitoring stack
# Licence: MIT (see LICENSE).

# is the exporter answering, and which metric names does this version expose?
curl -s http://localhost:9187/metrics | grep '^pg_' | cut -d'{' -f1 | sort -u | head -40
