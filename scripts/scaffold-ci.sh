#!/usr/bin/env bash
set -euo pipefail

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE="$SKILL_DIR/templates/laravel-migrate-workflow.yml"
TARGET_DIR="${GITHUB_WORKSPACE:-$PWD}/.github/workflows"
TARGET_FILE="$TARGET_DIR/laravel-migrate.yml"

mkdir -p "$TARGET_DIR"

if [[ -f "$TARGET_FILE" ]]; then
  echo "Backing up existing $TARGET_FILE to $TARGET_FILE.bak"
  cp "$TARGET_FILE" "$TARGET_FILE.bak"
fi

cp "$TEMPLATE" "$TARGET_FILE"
echo "✅ Laravel migration CI workflow written to $TARGET_FILE"
