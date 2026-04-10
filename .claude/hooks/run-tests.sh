#!/usr/bin/env bash
# Stop hook: run Rails tests when Claude stops
set -euo pipefail

cd "$CLAUDE_PROJECT_DIR"
source .env 2>/dev/null || true

bin/rails test 2>&1 || true
