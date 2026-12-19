-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 14.4  |  Section 14.3 Logical replication: PostgreSQL's answer to transactional replication
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- on the subscriber (target) side
CREATE SUBSCRIPTION orders_sub
    CONNECTION 'host=publisher.internal dbname=ordersdb user=replicator'
    PUBLICATION orders_pub;
