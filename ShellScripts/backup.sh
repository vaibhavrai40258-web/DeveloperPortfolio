#!/usr/bin/env bash
# Author: Vaibhav Rai (Roll No: 2601730412)
# Description: Folder backup utility script

if [ -z "$1" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_DIR="$1"
if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Directory '$SOURCE_DIR' does not exist."
  exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date '+%Y-%m-%d_%H-%M-%S')
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

if tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
  SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
  echo "Backup successful: $ARCHIVE_NAME (Size: $SIZE)"
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: $ARCHIVE_NAME ($SIZE) from $SOURCE_DIR" >> "$LOG_FILE"
else
  echo "Error: Backup failed for '$SOURCE_DIR'."
  echo "[$(date '+%Y-%m-%d %H:%M-%S')] FAILED: $SOURCE_DIR" >> "$LOG_FILE"
  exit 1
fi
