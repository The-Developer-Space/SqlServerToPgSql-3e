#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 7.2  |  Section 7.3 Bulk loading with COPY
# Licence: MIT (see LICENSE).

# export a table to a pipe-delimited file with bcp
bcp dbo.Orders out orders_export.csv -c -t "|" -S servername -d OrdersDB -T
