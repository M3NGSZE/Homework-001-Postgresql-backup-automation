#!/bin/bash

DB_NAME="jobbridge"
BACKUP_DIR="/opt/postgres"
BACKUP_FILE="$1"

if [ -z "$BACKUP_FILE" ]; then
  echo "❌ Please provide backup filename"
  exit 1
fi

FULL_PATH="$BACKUP_DIR/$BACKUP_FILE"

if [ ! -f "$FULL_PATH" ]; then
  echo "❌ File not found: $FULL_PATH"
  exit 1
fi

echo "⚠️ Terminating active connections..."

psql -U postgres -c "
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE datname = '$DB_NAME';
"

echo "⚠️ Dropping database..."

psql -U postgres -c "DROP DATABASE IF EXISTS $DB_NAME;"

echo "🟢 Creating database..."

psql -U postgres -c "CREATE DATABASE $DB_NAME;"

echo "🔄 Restoring backup..."

gunzip -c "$FULL_PATH" | psql -U postgres -d $DB_NAME

echo "✅ Restore completed successfully"
