#!/bin/bash
# Author: Anjali Sharma
# Description: Creates a compressed backup of a folder

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: folder '$1' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILENAME="backup_${TIMESTAMP}.tar.gz"

if tar -czf "$BACKUP_DIR/$FILENAME" -C "$(dirname "$1")" "$(basename "$1")"; then
    SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)
    echo "Backup successful: $FILENAME (Size: $SIZE)"
    echo "$TIMESTAMP - SUCCESS - $FILENAME ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    echo "$TIMESTAMP - FAILED - $1" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
