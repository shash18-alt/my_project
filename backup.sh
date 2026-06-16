#!/usr/bin/env bash

set -euo pipefail

# =========================
# STEP A: Input validation
# =========================

if [[ $# -ne 2 ]]; then
  echo "Usage: $0 <source_dir> <destination_dir>"
  exit 1
fi

# Resolve absolute paths (IMPORTANT FIX)
SRC="$(realpath "$1" 2>/dev/null || echo "$1")"
DEST="$(realpath "$2" 2>/dev/null || echo "$2")"

# Debug safety (remove later if needed)
# echo "SRC=[$SRC]"
# echo "DEST=[$DEST]"

if [[ ! -d "$SRC" ]]; then
  echo "Error: Source directory does not exist: $SRC"
  exit 1
fi

mkdir -p "$DEST"

# =========================
# STEP B: Create backup
# =========================

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BASENAME=$(basename "$SRC")

ARCHIVE="$DEST/${BASENAME}_${TIMESTAMP}.tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$SRC")" "$BASENAME"

echo "Backup created: $ARCHIVE"

# =========================
# STEP C: Verify backup
# =========================

if tar -tzf "$ARCHIVE" >/dev/null 2>&1; then
  STATUS="SUCCESS"
  echo "Verification: SUCCESS"
else
  STATUS="FAIL"
  echo "Verification: FAIL"
fi

# =========================
# STEP D: Keep only last 5 backups
# =========================

ls -1t "$DEST"/"${BASENAME}"_*.tar.gz 2>/dev/null | tail -n +6 | while read -r old; do
  echo "Deleting old backup: $old"
  rm -f "$old"
done

# =========================
# STEP E: Logging
# =========================

LOGFILE="$HOME/backups.log"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] SRC=$SRC DEST=$DEST FILE=$(basename "$ARCHIVE") STATUS=$STATUS" >> "$LOGFILE"

# =========================
# Final output
# =========================

echo "Backup completed successfully"
echo "Log: $LOGFILE"
