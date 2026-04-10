#!/usr/bin/env bash
# PostToolUse hook: lint Ruby files after Write/Edit
set -euo pipefail

FILE=$(jq -r '.tool_response.filePath // .tool_input.file_path // empty' 2>/dev/null)

# Only lint .rb files
if [[ -z "$FILE" || "$FILE" != *.rb ]]; then
  exit 0
fi

cd "$CLAUDE_PROJECT_DIR"
bundle exec rubocop --autocorrect "$FILE" 2>/dev/null || true
