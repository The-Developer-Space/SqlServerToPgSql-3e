#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 16.2  |  Section 16.2 Minimal-downtime data synchronization
# Licence: MIT (see LICENSE).

# AWS CLI: check a DMS replication task's current lag and status
aws dms describe-replication-tasks \
    --filters Name=replication-task-id,Values=ordersdb-cdc-task \
    --query 'ReplicationTasks[0].ReplicationTaskStats'
