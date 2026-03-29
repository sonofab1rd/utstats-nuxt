#!/bin/bash
# UTStatsDB — MySQL database setup script
#
# Creates the database, user, and all tables.
# Run once before starting the Nuxt app for the first time.
#
# Usage:
#   chmod +x db/setup.sh
#   ./db/setup.sh
#
# You will be prompted for your MySQL root password.

set -e

DB_NAME="${DB_NAME:-utstatsdb}"
DB_USER="${DB_USER:-utstats}"
DB_PASS="${DB_PASS:-statspass}"
DB_HOST="${DB_HOST:-localhost}"
DB_PREFIX="${DB_PREFIX:-ut_}"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SCHEMA="$SCRIPT_DIR/schema.sql"

echo "=== UTStatsDB Setup ==="
echo "Database : $DB_NAME"
echo "User     : $DB_USER"
echo "Host     : $DB_HOST"
echo "Prefix   : $DB_PREFIX"
echo ""
echo "You will be prompted for the MySQL ROOT password."
echo ""

# Create database and user
mysql -u root -p -h "$DB_HOST" << SQL
CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS '${DB_USER}'@'${DB_HOST}' IDENTIFIED BY '${DB_PASS}';
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, ALTER, INDEX, CREATE TEMPORARY TABLES
  ON \`${DB_NAME}\`.*
  TO '${DB_USER}'@'${DB_HOST}';
FLUSH PRIVILEGES;
SQL

echo "Database and user created."

# Apply schema with prefix substitution
echo "Applying schema with prefix '${DB_PREFIX}'..."
sed "s/%dbpre%/${DB_PREFIX}/g" "$SCHEMA" | mysql -u root -p -h "$DB_HOST" "$DB_NAME"

echo ""
echo "Done! Database '${DB_NAME}' is ready."
echo ""
echo "Copy .env.example to .env and set:"
echo "  DB_NAME=$DB_NAME"
echo "  DB_USER=$DB_USER"
echo "  DB_PASS=$DB_PASS"
echo "  DB_HOST=$DB_HOST"
echo "  DB_PREFIX=$DB_PREFIX"
