#!/bin/bash

# === Configuration ===
SOURCE_DIR="/home/youruser/documents"
BACKUP_DIR="/home/youruser/backups"
LOG_FILE="/home/youruser/backup.log"

# === Timestamp ===
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"

# === Check if source exists ===
if [ ! -d "$SOURCE_DIR" ]; then
    echo "[$DATE] ERROR: Source directory '$SOURCE_DIR' does not exist." | tee -a "$LOG_FILE"
    exit 1
fi

# === Create backup directory if it doesn't exist ===
if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
    echo "[$DATE] INFO: Backup directory '$BACKUP_DIR' created." | tee -a "$LOG_FILE"
fi

# === Create the backup ===
tar -czf "$BACKUP_FILE" "$SOURCE_DIR" 2>>"$LOG_FILE"

# === Log success or failure ===
if [ $? -eq 0 ]; then
    echo "[$DATE] SUCCESS: Backup created at '$BACKUP_FILE'" | tee -a "$LOG_FILE"
else
    echo "[$DATE] ERROR: Backup failed." | tee -a "$LOG_FILE"
fi
