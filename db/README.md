# Database Setup

SQL schema for UTStatsDB, targeting MySQL/MariaDB.

## Files

| File | Description |
|------|-------------|
| `schema.sql` | Combined schema — all tables + seed data in dependency order |
| `setup.sh` | Shell script: creates DB, user, and imports schema |
| `*.sql` | Individual table files (same as `/tables/mysql/` in the PHP project) |

All files use `%dbpre%` as the table name prefix placeholder (default: `ut_`).

## macOS: mysql not found in PATH

If you get `command not found: mysql`, the client is installed via Homebrew but not linked. Either:

```bash
# Option 1 — add to PATH permanently (add to ~/.zshrc or ~/.bashrc)
export PATH="/opt/homebrew/opt/mysql-client/bin:$PATH"

# Option 2 — use full path inline
/opt/homebrew/opt/mysql-client/bin/mysql -u USER -p DATABASE < db/schema.sql
```

The `setup.sh` script detects both locations automatically.

## Quick Setup

### Option A — setup script (recommended)

```bash
chmod +x db/setup.sh

# With defaults (db=utstatsdb, user=utstats, pass=statspass, prefix=ut_)
./db/setup.sh

# With custom values
DB_NAME=mydb DB_USER=myuser DB_PASS=secret DB_PREFIX=ut_ ./db/setup.sh
```

### Option B — manual

```sql
-- 1. Create database and user (run as MySQL root)
CREATE DATABASE utstatsdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
GRANT SELECT,INSERT,UPDATE,DELETE,CREATE,DROP,ALTER,INDEX,CREATE TEMPORARY TABLES
  ON utstatsdb.* TO 'utstats'@'localhost' IDENTIFIED BY 'statspass';
FLUSH PRIVILEGES;
```

```bash
# 2. Import schema (substitutes %dbpre% → ut_)
sed 's/%dbpre%/ut_/g' db/schema.sql | mysql -u utstats -p utstatsdb
```

### Custom prefix

```bash
sed 's/%dbpre%/myprefix_/g' db/schema.sql | mysql -u USER -p DATABASE
```

Then set `DB_PREFIX=myprefix_` in your `.env`.

## Connecting to an existing UTStatsDB

If you already have the PHP UTStatsDB running with data, just point the `.env` at that same database — no migration needed. The Nuxt app is read-only.
