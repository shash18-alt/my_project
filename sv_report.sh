#!/usr/bin/env bash

set -euo pipefail

SEARCH_DIR="${1:-.}"

printf "%-20s %-20s %-10s %-10s %-10s\n" \
"FILE" "MODULE" "INPUTS" "OUTPUTS" "LINES"

printf "%-20s %-20s %-10s %-10s %-10s\n" \
"--------------------" "--------------------" "----------" "----------" "----------"

find "$SEARCH_DIR" -type f -name "*.sv" | while read -r file; do

  # Extract module names (take first module in file)
  MODULE=$(grep -Eo "^module[[:space:]]+[a-zA-Z_][a-zA-Z0-9_]*" "$file" \
    | head -1 \
    | awk '{print $2}')

  # If no module found
  if [[ -z "${MODULE:-}" ]]; then
    MODULE="N/A"
  fi

  # Count inputs/outputs (simple keyword count)
  INPUTS=$(grep -c "input" "$file" || true)
  OUTPUTS=$(grep -c "output" "$file" || true)

  # Line count
  LINES=$(wc -l < "$file")

  printf "%-20s %-20s %-10s %-10s %-10s\n" \
    "$(basename "$file")" \
    "$MODULE" \
    "$INPUTS" \
    "$OUTPUTS" \
    "$LINES"

done
