#!/usr/bin/env bash
set -euo pipefail

DRY_RUN=0

usage() {
  cat <<USAGE
Usage: scripts/tag_release.sh [--dry-run]

Creates and pushes the package tag steward_cli-vX.Y.Z and the public Skill
Steward release tag vX.Y.Z from packages/steward_cli/pubspec.yaml (version
SSOT; package.json and the other changesets.yaml version_files are synced
from it). Pushing the package tag triggers the Publish workflow on a
maintainer-authenticated push; use workflow_dispatch on Publish for recovery.
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

pubspec_version="$(sed -nE "s/^version:[[:space:]]*([^[:space:]]+).*$/\1/p" packages/steward_cli/pubspec.yaml | head -n1)"
if [[ -z "$pubspec_version" ]]; then
  echo "Could not resolve packages/steward_cli/pubspec.yaml version." >&2
  exit 1
fi

if [[ ! "$pubspec_version" =~ ^v?[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.-]+)?(\+[0-9A-Za-z.-]+)?$ ]]; then
  echo "pubspec.yaml version is not valid semver: $pubspec_version" >&2
  exit 1
fi

version="$pubspec_version"
package_json_version="$(node -p "require('./package.json').version")"
if [[ "$package_json_version" != "$version" ]]; then
  echo "package.json version ($package_json_version) does not match pubspec version ($version)." >&2
  echo "Run: pnpm changesets:version" >&2
  exit 1
fi

bash packages/steward_cli/tool/contracts/check_mcp_registry.sh

version_no_prefix="${version#v}"
package_tag="steward_cli-v${version_no_prefix}"
tag="v${version_no_prefix}"

if ! grep -Eq "^##[[:space:]]+$version([[:space:]]|$)" CHANGELOG.md; then
  echo "CHANGELOG.md does not contain a release section for $version." >&2
  echo "Run: pnpm changesets:version" >&2
  exit 1
fi

head_sha="$(git rev-parse HEAD)"
for release_tag in "$package_tag" "$tag"; do
  if git rev-parse -q --verify "refs/tags/$release_tag" >/dev/null; then
    tag_sha="$(git rev-list -n 1 "$release_tag")"
    if [[ "$tag_sha" != "$head_sha" ]]; then
      echo "Local release tag $release_tag already points to $tag_sha, not HEAD $head_sha." >&2
      exit 1
    fi
  fi
  remote_tag_sha=""
  if remote_tag_sha="$(git ls-remote --tags origin "refs/tags/$release_tag" 2>/dev/null | awk '{print $1}' | head -n1)" && [[ -n "$remote_tag_sha" ]]; then
    if [[ "$remote_tag_sha" != "$head_sha" ]]; then
      echo "Remote release tag $release_tag already points to $remote_tag_sha, not HEAD $head_sha." >&2
      exit 1
    fi
  fi
done

if [[ "$DRY_RUN" -eq 1 ]]; then
  echo "release tags: $package_tag $tag"
  echo "release version: $version"
  echo "dry run: would create missing tags at HEAD and push origin $package_tag $tag"
  exit 0
fi

for release_tag in "$package_tag" "$tag"; do
  if git rev-parse -q --verify "refs/tags/$release_tag" >/dev/null; then
    echo "Release tag already exists at HEAD: $release_tag"
  else
    git tag "$release_tag"
    echo "Created release tag: $release_tag"
  fi
  if git ls-remote --exit-code --tags origin "refs/tags/$release_tag" >/dev/null 2>&1; then
    echo "Remote release tag already exists at HEAD: $release_tag"
  else
    git push origin "$release_tag"
  fi
done

echo "If both tags already existed remotely, dispatch Publish with the product tag to rebuild assets."
