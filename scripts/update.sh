#!/usr/bin/env bash
set -euo pipefail

# sfc-editor one-command safe updater (preserves local mcp/gemini-mcp-config.json)
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

echo "[sfc-editor] Pulling latest changes from private GitHub repository..."
if [[ -d ".git" ]]; then
  git pull --ff-only
else
  echo "[warn] Not a git clone; re-download the latest Release ZIP from GitHub to update."
fi

echo "[sfc-editor] Re-syncing installed skill files (local MCP token config untouched)..."
bash "$REPO_DIR/scripts/install.sh"

echo "[sfc-editor] Updated to version: $(cat "$REPO_DIR/VERSION")"
