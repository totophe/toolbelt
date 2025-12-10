FROM postgres:15

# Install PostGIS and pgvector extensions
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        postgresql-15-postgis-3 \
        postgresql-15-postgis-3-scripts \
        postgresql-15-pgvector \
    && rm -rf /var/lib/apt/lists/*

# Create initialization script to enable extensions
RUN mkdir -p /docker-entrypoint-initdb.d
COPY init-extensions.sql /docker-entrypoint-initdb.d/
RUN chmod 644 /docker-entrypoint-initdb.d/init-extensions.sql

LABEL org.opencontainers.image.source="https://github.com/totophe/toolbelt"
LABEL org.opencontainers.image.description="PostGIS 3.4 with pgvector extension on PostgreSQL 15"
LABEL org.opencontainers.image.licenses="MIT"
