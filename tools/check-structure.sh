#!/usr/bin/env bash
# Structure guard: fail if any file or directory lands loose at the repo root
# that is not on the allowed list. To add a root entry on purpose, add it to
# the allowed list below in the same change.
set -u

cd "$(dirname "$0")/.." || exit 2

allowed=(
  ".claude"
  ".fallowrc.json"
  ".git"
  ".gitattributes"
  ".github"
  ".gitignore"
  "CHANGELOG.md"
  "CONTRIBUTING.md"
  "FEATURES.md"
  "FORK_CHANGES.md"
  "LICENSE"
  "README.md"
  "client"
  "docker-compose-dev.yml"
  "docker-compose.yml"
  "docs"
  "env.example"
  "plugins"
  "proxmox"
  "screenshots"
  "server"
  "tools"
)

is_allowed() {
  local entry="$1"
  local a
  for a in "${allowed[@]}"; do
    if [ "$a" = "$entry" ]; then
      return 0
    fi
  done
  return 1
}

failed=0
shopt -s dotglob nullglob
for path in ./*; do
  entry="${path#./}"
  if ! is_allowed "$entry"; then
    echo "FAIL: unexpected root entry: $entry"
    failed=1
  fi
done

if [ "$failed" -ne 0 ]; then
  echo "Structure guard failed: new root entries must be added to the allowed list in tools/check-structure.sh"
  exit 1
fi

echo "Structure guard passed: all root entries are on the allowed list."
exit 0
