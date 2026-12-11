#!/usr/bin/env bash
set -euo pipefail

# Generate deterministic authorship provenance manifest (Version + Git Commit + SHA-256)
# Usage: bash scripts/generate-provenance.sh

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

VERSION_STR="$(tr -d '\r\n' < "$REPO_DIR/VERSION")"
NOW_UTC="$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
if [[ -d ".git" ]]; then
  GIT_COMMIT="$(git rev-parse HEAD 2>/dev/null || echo "uncommitted")"
  GIT_TAG="$(git describe --tags --exact-match 2>/dev/null || echo "untagged")"
else
  GIT_COMMIT="pre-git-staged-candidate"
  GIT_TAG="untagged"
fi

OUT_FILE="$REPO_DIR/PROVENANCE.md"
TMP_LIST="$(mktemp)"
trap 'rm -f "$TMP_LIST"' EXIT

# Deterministic sorted list of tracked/publishable files (excluding .git, PROVENANCE.md, local secrets)
find . -type f \
  ! -path './.git/*' \
  ! -name 'PROVENANCE.md' \
  ! -name '.DS_Store' \
  ! -name '*.local.json' \
  ! -name 'gemini-mcp-config.json' \
  | sed 's|^\./||' | sort > "$TMP_LIST"

MASTER_INPUT=""
ROWS=""
while IFS= read -r rel; do
  [[ -z "$rel" ]] && continue
  hash_val="$(shasum -a 256 "$rel" | awk '{print $1}')"
  bytes_val="$(wc -c < "$rel" | tr -d ' ')"
  MASTER_INPUT+="${hash_val}  ${rel}"$'\n'
  ROWS+="| \`${rel}\` | ${bytes_val} | \`${hash_val}\` |"$'\n'
done < "$TMP_LIST"

MASTER_SHA="$(printf '%s' "$MASTER_INPUT" | shasum -a 256 | awk '{print $1}')"

cat > "$OUT_FILE" <<EOF
# 原創發布存證 / Release Authorship Provenance

- **項目 / Package**：\`sfc-editor\`
- **官方作者 / Author**：Square Face Chan（方面陳）
- **官方來源 / Official GitHub**：\`https://github.com/squarefacechan/sfc-editor\`
- **版本 / Version**：\`${VERSION_STR}\`
- **Git Commit**：\`${GIT_COMMIT}\`（Tag: \`${GIT_TAG}\`）
- **存證時間（UTC）**：\`${NOW_UTC}\`
- **全倉總指紋（Master Manifest SHA-256）**：\`${MASTER_SHA}\`

## 各檔 SHA-256 雜湊清單

| 檔案路徑 | 位元組數 | SHA-256 |
|---|---:|---|
${ROWS}
EOF

echo "[provenance] Generated $OUT_FILE (master_sha256=$MASTER_SHA)"
