FROM postgres:16-bookworm

# Install git and ca-certificates to clone the sample database repo over HTTPS
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Clone the PostgreSQL Sample Database repo (webshop: customers, products, orders)
RUN git clone https://github.com/JannikArndt/PostgreSQLSampleDatabase.git /app/PostgreSQLSampleDatabase

# Ensure restore script is executable
RUN chmod +x /app/PostgreSQLSampleDatabase/restore.sh

# Use Unix socket during init (localhost TCP not ready in docker-entrypoint-initdb.d)
RUN sed -i 's/ -h localhost -p 5432//g' /app/PostgreSQLSampleDatabase/restore.sh

# Copy init script: runs on first start when data dir is empty, restores sample DB
COPY init-sample-db.sh /docker-entrypoint-initdb.d/init-sample-db.sh
RUN chmod +x /docker-entrypoint-initdb.d/init-sample-db.sh
