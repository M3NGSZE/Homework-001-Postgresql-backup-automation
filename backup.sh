#!/bin/bash

DB_NAME="jobbridge"
BACKUP_DIR="/opt/postgres/backup"
DATE=$(date +%Y-%m-%d_%H-%M-%S)

mkdir -p "$BACKUP_DIR"

echo "🔄 Creating backup for $DB_NAME ..."

pg_dump "$DB_NAME" | gzip > "$BACKUP_DIR/${DB_NAME}_${DATE}.sql.gz"

if [ $? -eq 0 ]; then
  echo "✅ Backup successful: ${DB_NAME}_${DATE}.sql.gz"
else
  echo "❌ Backup failed"
fi
