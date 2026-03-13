#!/usr/bin/env bash
set -euo pipefail

SOURCE="${1:-skills}"
TARGET="${2:-.agents/skills}"

if [[ ! -d "$SOURCE" ]]; then
  echo "Source path not found: $SOURCE" >&2
  exit 1
fi

mkdir -p "$TARGET"
find "$TARGET" -mindepth 1 -maxdepth 1 -type d -exec rm -rf {} +

for d in "$SOURCE"/*; do
  [[ -d "$d" ]] || continue
  cp -R "$d" "$TARGET/"
done

echo "Synced skills from '$SOURCE' to '$TARGET'."
