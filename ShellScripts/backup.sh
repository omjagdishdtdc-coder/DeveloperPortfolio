#!/bin/bash

SOURCE_DIR="$HOME"
BACKUP_DIR="$HOME/backups"

mkdir -p "$BACKUP_DIR"

BACKUP_FILE="$BACKUP_DIR/home_backup_$(date +%Y%m%d_%H%M%S).tar.gz"

tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .

if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
    echo "Backup location: $BACKUP_FILE"
else
    echo "Backup failed!"
fi
