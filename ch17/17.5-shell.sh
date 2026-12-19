#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 17.5  |  Section 17.6 The decommissioning decision
# License: MIT (see LICENSE).

# A final, complete backup of the SQL Server instance, retained per
# the organization's data retention policy, before the instance
# itself is retired
sqlcmd -S sourceserver -Q "BACKUP DATABASE OrdersDB TO DISK = 'final_ordersdb_backup.bak' WITH INIT, COMPRESSION, CHECKSUM"
