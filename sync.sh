#!/bin/bash

DIR="${1:-$HOME/backup}"
DRIVE_DIR="/home/al-mehdi/drive"

# Create required directories
mkdir -p "$DIR/documents" "$DIR/screenshot" "$DIR/image"
mkdir -p "$DRIVE_DIR"

# Move PDF and TXT files
find "$DIR" -maxdepth 1 -type f \
    \( -iname "*.pdf" -o -iname "*.txt" \) \
    -exec mv -n {} "$DIR/documents/" \;

# Move screenshots BEFORE general images
find "$DIR" -maxdepth 1 -type f -iname "Screenshot*" \
    -exec mv -n {} "$DIR/screenshot/" \;

# Move remaining image files
find "$DIR" -maxdepth 1 -type f \
    \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" \) \
    -exec mv -n {} "$DIR/image/" \;

# Copy organized backup into local drive directory
rsync -a "$DIR/" "$DRIVE_DIR/"

# Upload local drive directory to Google Drive
rclone copy "$DRIVE_DIR/" googledrive:Backup --update
