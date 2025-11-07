#!/bin/bash

# Auto backup and cleanup setup for Q CLI

timestamp=$(date +'%Y-%m-%d_%H-%M-%S')
backup_dir='./backups'
mkdir -p $backup_dir

# Create compressed snapshot (excluding heavy folders and backups)
tar --exclude='./node_modules' --exclude='./build' --exclude='./.git' --exclude='./backups' \
    -czf $backup_dir/site-backup-$timestamp.tar.gz .

echo "✅ Backup created at: $backup_dir/site-backup-$timestamp.tar.gz"

# Keep only 5 most recent backups
cd $backup_dir
ls -t site-backup-*.tar.gz 2>/dev/null | tail -n +6 | xargs -r rm --
echo "🧹 Old backups cleaned — retained 5 most recent copies."
