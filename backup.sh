#!/bin/bash

SOURCE=$1
DEST=$2

if [ -z "$SOURCE" ] || [ -z "$DEST" ]; then
    echo "Usage: ./backup.sh source_folder backup_folder"
    exit 1
fi

if [ ! -d "$SOURCE" ]; then
    echo "Error: $SOURCE does not exist"
    exit 1
fi

mkdir -p "$DEST"

NAME=backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz

if tar -czf "$DEST/$NAME" "$SOURCE"; then
    echo "$(date) SUCCESS $NAME" >> "$DEST/backup.log"
else
    echo "$(date) FAILED $SOURCE" >> "$DEST/backup.log"
    exit 1
fi
