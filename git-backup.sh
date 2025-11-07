#!/bin/bash
cd /Users/azizcamara/Desktop/cas-advisory-website-backup-nov5
git add .
git commit -m "Auto-backup $(date +'%Y-%m-%d %H:%M:%S')"
git push origin main
