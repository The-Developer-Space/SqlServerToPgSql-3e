-- Migrate Your SQL Server Workloads to PostgreSQL, Third Edition
-- Listing 2.5  |  Section 2.9 The extension ecosystem
-- Target: PostgreSQL 19
-- Licence: MIT (see LICENSE).

-- store and query vector embeddings alongside relational data
CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE product_embeddings (
    product_id BIGINT PRIMARY KEY REFERENCES products(id),
    embedding VECTOR(1536)
);

-- Find the 5 most similar products by embedding distance
SELECT product_id
FROM product_embeddings
ORDER BY embedding <=> '[0.012, -0.034, ...]'
LIMIT 5;
