#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 2.6  |  Section 2.10 Setting up a local PostgreSQL environment for migration testing
# Licence: MIT (see LICENSE).

# Start a local PostgreSQL 18 instance for testing
docker run --name pg-migration-test \
    -e POSTGRES_PASSWORD=change_me \
    -p 5432:5432 \
    -d postgres:18

# Connect with psql from the host
psql -h localhost -U postgres
