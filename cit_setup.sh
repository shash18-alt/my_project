#!/usr/bin/env bash

set -euo pipefail

# =========================
# Tool definitions
# =========================

declare -A PACKAGE_MAP=(
  [git]="git"
  [curl]="curl"
  [wget]="wget"
  [jq]="jq"
  [gcc]="gcc"
  [g++]="g++"
  [make]="make"
  [python3]="python3"
  [pip3]="python3-pip"
  [unzip]="unzip"
)

TOOLS=(
  git curl wget jq gcc g++ make python3 pip3 unzip
)

declare -A RESULTS

APT_UPDATED=0

# =========================
# Functions
# =========================

update_apt() {
  if [[ $APT_UPDATED -eq 0 ]]; then
    echo "Updating apt package index..."
    sudo apt-get update -y
    APT_UPDATED=1
  fi
}

install_tool() {
  local tool="$1"
  local package="${PACKAGE_MAP[$tool]}"

  if command -v "$tool" >/dev/null 2>&1; then
    return 0
  fi

  update_apt

  echo "Installing missing tool: $tool ($package)"
  sudo apt-get install -y "$package"
}

verify_tool() {
  local tool="$1"

  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Verification failed: $tool not found"
    return 1
  fi

  # Capture version safely
  local VERSION
  VERSION=$($tool --version 2>&1 | head -1 || true)

  if [[ -z "$VERSION" ]]; then
    echo "Verification failed: $tool version not detected"
    return 1
  fi

  echo "$tool => $VERSION"
  return 0
}

# =========================
# Main execution
# =========================

echo "Starting CI setup...\n"

for tool in "${TOOLS[@]}"; do
  echo "Processing: $tool"

  install_tool "$tool"

  if verify_tool "$tool"; then
    RESULTS["$tool"]="PASS"
  else
    RESULTS["$tool"]="FAIL"
  fi

  echo ""
done

# =========================
# Summary table
# =========================

echo "========================="
echo "FINAL RESULTS"
echo "========================="
printf "%-20s %-10s\n" "TOOL" "STATUS"
printf "%-20s %-10s\n" "--------------------" "----------"

for tool in "${TOOLS[@]}"; do
  printf "%-20s %-10s\n" "$tool" "${RESULTS[$tool]}"
done

echo "========================="
