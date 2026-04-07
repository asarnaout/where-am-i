#!/usr/bin/env bash
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SETTINGS_DIR="$SCRIPT_DIR/.claude"
SETTINGS_FILE="$SETTINGS_DIR/settings.json"

mkdir -p "$SETTINGS_DIR"

if command -v python3 &>/dev/null; then
  PYTHON=python3
elif command -v python &>/dev/null; then
  PYTHON=python
else
  echo "Error: python is required but not found." >&2
  exit 1
fi

$PYTHON "$SCRIPT_DIR/_statusline_helper.py" "$SETTINGS_FILE"

if [ $? -ne 0 ]; then
  echo "Error: failed to update settings." >&2
  exit 1
fi
