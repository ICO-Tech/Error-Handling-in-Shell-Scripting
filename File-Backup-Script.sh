#!/bin/bash
set -e
trap 'echo "❌ Error occurred on line $LINENO. Exiting..."; exit 1' ERR

SOURCE_DIR="$HOME/Documents"
BACKUP_DIR="$HOME/Backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

echo "📂 Starting backup process..." | tee -a "$LOG_FILE"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source directory $SOURCE_DIR does not exist." | tee -a "$LOG_FILE"
  exit 1
fi

# Ensure backup directory exists
if [ ! -d "$BACKUP_DIR" ]; then
  echo "ℹ️ Backup directory not found. Creating it..." | tee -a "$LOG_FILE"
  mkdir -p "$BACKUP_DIR"
fi

# Create backup
echo "🗜️ Creating backup archive..." | tee -a "$LOG_FILE"
tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" . || {
  echo "Error: Failed to create backup archive." | tee -a "$LOG_FILE"
  exit 1
}

# Verify backup file
if [ -f "$BACKUP_FILE" ]; then
  echo "✅ Backup completed successfully at $BACKUP_FILE" | tee -a "$LOG_FILE"
else
  echo "❌ Backup failed: No file created." | tee -a "$LOG_FILE"
  exit 1
fi

