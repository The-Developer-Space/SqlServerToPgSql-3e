#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 14.7  |  Section 14.6 Backup strategy and point-in-time recovery
# Licence: MIT (see LICENSE).

# pgBackRest: one-time repository init, then a scheduled full/incremental cycle
pgbackrest --stanza=ordersdb stanza-create
pgbackrest --stanza=ordersdb --type=full backup
pgbackrest --stanza=ordersdb --type=incr backup

# restore.conf: point-in-time recovery to a specific timestamp
pgbackrest --stanza=ordersdb --type=time \
    --target="2026-09-13 04:00:00" restore
