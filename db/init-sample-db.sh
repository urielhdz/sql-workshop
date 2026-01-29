#!/bin/bash
set -e
# Runs on first container start when data directory is empty.
# Restores the PostgreSQL Sample Database (webshop) into myDatabaseName.
cd /app/PostgreSQLSampleDatabase && ./restore.sh myDatabaseName
