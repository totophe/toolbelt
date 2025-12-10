-- Initialize PostGIS and pgvector extensions
-- This script runs automatically when the database is first created

CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS postgis_topology;
CREATE EXTENSION IF NOT EXISTS vector;
