#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 14.6  |  Section 14.6 Backup strategy and point-in-time recovery
# Target: PostgreSQL 19
# Licence: MIT (see LICENSE).

# Take a full base backup
pg_basebackup -D /backups/base -Fp -Xs -P
