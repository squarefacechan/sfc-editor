#!/usr/bin/env bash
set -euo pipefail

# sfc-editor one-command safe installer (read-only skill + optional revocable MCP config)
# Usage:
#   bash scripts/install.sh
#   bash scripts/install.sh --dry-run
#   bash scripts/install.sh --mcp-url "https://<APPROVED_DOMAIN>/mcp" --token "<REVOCABLE_TOKEN>"

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DRY_RUN=false
MCP_URL=""
MCP_TOKEN=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      DRY_RUN=true
      shift
      ;;
    --mcp-url)
      MCP_URL="${2:-}"
      shift 2
      ;;
    --token)
      MCP_TOKEN="${2:-}"
      shift 2
      ;;
    -h|--help)
      echo "Usage: bash scripts/install.sh [--dry-run] [--mcp-url <HTTPS_URL> --token <TOKEN>]"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 2
      ;;
  esac
done

SKILL_SRC="$REPO_DIR/skills/sfc-editor"
TARGETS=("$HOME/.agents/skills/sfc-editor")
[[ -d "$HOME/.claude/skills" ]] && TARGETS+=("$HOME/.claude/skills/sfc-editor")
[[ -d "$HOME/.codex/skills" ]] && TARGETS+=("$HOME/.codex/skills/sfc-editor")

echo "[sfc-editor] Version: $(cat "$REPO_DIR/VERSION")"
echo "[sfc-editor] Mode: $([[ "$DRY_RUN" == true ]] && echo "DRY-RUN (no changes)" || echo "INSTALL")"

for dst in "${TARGETS[@]}"; do
  if [[ "$DRY_RUN" == true ]]; then
    echo "  [dry-run] Would install skill to: $dst"
  else
    mkdir -p "$(dirname "$dst")"
    rm -rf "$dst"
    cp -R "$SKILL_SRC" "$dst"
    cp "$REPO_DIR/skills/sfc-editing-skill-v0.1-candidate.md" "$dst/"
    cp "$REPO_DIR/rules/content-routing-rules-v1.md" "$dst/"
    cp "$REPO_DIR/templates/seven-platform-editing-decision-template-v1.md" "$dst/"
    echo "  [ok] Installed skill -> $dst"
  fi
done

if [[ -n "$MCP_URL" || -n "$MCP_TOKEN" ]]; then
  if [[ -z "$MCP_URL" || -z "$MCP_TOKEN" ]]; then
    echo "Error: --mcp-url and --token must be provided together." >&2
    exit 2
  fi
  if [[ "$MCP_URL" != https://* ]]; then
    echo "Error: --mcp-url must use https://" >&2
    exit 2
  fi
  CFG_OUT="$REPO_DIR/mcp/gemini-mcp-config.json"
  if [[ "$DRY_RUN" == true ]]; then
    echo "  [dry-run] Would write local-only MCP config (chmod 600, gitignored) -> $CFG_OUT"
  else
    cat > "$CFG_OUT" <<EOF
{
  "mcpServers": {
    "sfc_editor": {
      "url": "$MCP_URL",
      "headers": {
        "Authorization": "Bearer $MCP_TOKEN"
      }
    }
  }
}
EOF
    chmod 600 "$CFG_OUT"
    echo "  [ok] Wrote local-only MCP config (chmod 600, gitignored) -> $CFG_OUT"
  fi
else
  echo "  [info] No --mcp-url/--token supplied. Ready for Mode A (No-MCP Gemini workflow)."
fi

echo "[sfc-editor] Done."
