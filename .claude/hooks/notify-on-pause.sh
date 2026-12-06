#!/bin/bash
# Fires on the Notification hook event — sends a desktop notification when
# Claude needs user input (waiting for approval, asking a question, etc.).
set -euo pipefail

INPUT=$(cat)
MESSAGE=$(printf '%s' "$INPUT" | jq -r '.message // "Claude needs your input"')
TITLE=$(printf '%s' "$INPUT" | jq -r '.title // "Claude Code"')

# Try notify-send (Linux/freedesktop), fall back silently if unavailable.
if command -v notify-send > /dev/null 2>&1; then
  notify-send --urgency=normal --icon=dialog-information "$TITLE" "$MESSAGE" 2>/dev/null || true
fi

exit 0
