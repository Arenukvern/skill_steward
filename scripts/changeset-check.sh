#!/usr/bin/env bash
# Require a changeset when PR diffs touch consumer-facing paths.
# Usage: scripts/changeset-check.sh [base-ref]
set -euo pipefail

BASE="${1:-origin/main}"
ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

if [[ "${SKIP_CHANGESET_CHECK:-}" == "1" ]]; then
  echo "changeset-check: skipped (SKIP_CHANGESET_CHECK=1)"
  exit 0
fi

if git rev-parse --verify "$BASE" >/dev/null 2>&1; then
  RANGE="$BASE...HEAD"
else
  RANGE="HEAD~1...HEAD"
fi

needs=false
while IFS= read -r f; do
  case "$f" in
    skills/*|plugins/*|docs/*|packages/steward_cli/*|steward.yaml|package.json|pnpm-lock.yaml|changesets.yaml|skills.sh.json|README.md|AGENTS.md|docs.json|CONTRIBUTING.md|CHANGELOG.md|scripts/*|.github/workflows/*)
      needs=true
      break
      ;;
  esac
done < <(git diff --name-only "$RANGE" 2>/dev/null || true)

if [[ "$needs" != true ]]; then
  exit 0
fi

shopt -s nullglob
files=(.changesets/*.md)
shopt -u nullglob
count=0
for f in "${files[@]}"; do
  [[ "$(basename "$f")" == "README.md" ]] && continue
  count=$((count + 1))
done

if [[ "$count" -eq 0 ]]; then
  echo "changeset-check: no changeset found for consumer-facing changes." >&2
  echo "  Add one: pnpm changesets:add" >&2
  echo "  See docs/DX_FAQ.mdx (Release desk) and docs/decisions/0029-adopt-dart-changesets-for-steward-cli.mdx" >&2
  exit 1
fi

echo "changeset-check: ok ($count changeset file(s))"

# Fail fast when changeset frontmatter names unknown workspace packages.
for f in "${files[@]}"; do
  [[ "$(basename "$f")" == "README.md" ]] && continue
  awk -v file="$f" '
    { sub(/\r$/, "") }
    /^---[[:space:]]*$/ { fm++; next }
    fm == 1 {
      line = $0
      sub(/:.*/, "", line)
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", line)
      gsub(/^["\047]+|["\047]+$/, "", line)
      if (line == "" || line ~ /^#/) next
      if (line != "steward_cli") {
        printf "changeset-check: unknown package \"%s\" in %s; expected \"steward_cli\".\n", line, file > "/dev/stderr"
        exit 1
      }
    }
  ' "$f" || exit 1
done

dart run dart_changesets@^1.0.4 status
