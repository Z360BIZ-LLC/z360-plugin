#!/usr/bin/env bash
# Export upstream skills for review without replacing the portable plugin skills.
# Usage: scripts/sync-skills.sh [agent-layer path] [git ref]
set -euo pipefail

AGENT_LAYER="${1:-../agent-layer}"
REF="${2:-origin/main}"
SRC="agents/text/src/deep_agent/skills/system"
SKILLS=(customer-communication harness-migration product-model workspace-management)

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

git -C "$AGENT_LAYER" archive "$REF" "$SRC" | tar -x -C "$TMP"

for skill in "${SKILLS[@]}"; do
  test -f "$TMP/$SRC/$skill/SKILL.md"
done

OUTPUT="$(mktemp -d "${TMPDIR:-/tmp}/z360-upstream-skills.XXXXXX")"
mkdir -p "$OUTPUT/skills"
for skill in "${SKILLS[@]}"; do
  cp -R "$TMP/$SRC/$skill" "$OUTPUT/skills/$skill"
done

# Agent paths become relative to the document containing each reference.
while IFS= read -r -d '' file; do
  relative_root="$(realpath --relative-to="$(dirname "$file")" "$OUTPUT/skills")"
  sed -i "s|/skills/system/|$relative_root/|g" "$file"
done < <(find "$OUTPUT/skills" -type f -name '*.md' -print0)

echo "Exported upstream skills to $OUTPUT/skills"
echo "Review the diff and port selected changes manually; installed plugin skills were not modified."
