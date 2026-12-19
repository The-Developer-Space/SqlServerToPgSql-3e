#!/usr/bin/env bash
# Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
# Listing 5.1  |  Section 5.3 Self-managed PostgreSQL
# License: MIT (see LICENSE).

# how many huge pages this configuration needs (the documentation's example prints 3170)
postgres -D $PGDATA -C shared_memory_size_in_huge_pages

# apply, then add the same entries to /etc/sysctl.conf so they survive a reboot
sysctl -w vm.overcommit_memory=2
sysctl -w vm.nr_hugepages=3170
