#!/usr/bin/env bash
set -euo pipefail

ARCHIVE="${1:?Usage: extract-atlas.sh <archive.zip> <work-directory>}"
WORK_DIR="${2:?Usage: extract-atlas.sh <archive.zip> <work-directory>}"

if [[ ! -f "$ARCHIVE" ]]; then
  echo "Archive not found: $ARCHIVE" >&2
  exit 1
fi

if ! command -v unzip >/dev/null 2>&1; then
  echo "The unzip utility is required." >&2
  exit 1
fi

# Reject absolute paths and parent-directory traversal before extraction.
if unzip -Z1 "$ARCHIVE" | grep -Eq '(^/|(^|/)\.\.(/|$))'; then
  echo "Unsafe ZIP entry detected; refusing to extract." >&2
  exit 1
fi

mkdir -p "$WORK_DIR"
SOURCE_DIR="$WORK_DIR/source"
rm -rf "$SOURCE_DIR"
mkdir -p "$SOURCE_DIR"
unzip -q "$ARCHIVE" -d "$SOURCE_DIR"

PACKAGE_JSON="$(find "$SOURCE_DIR" -type f -name package.json -not -path '*/node_modules/*' -print -quit)"
if [[ -z "$PACKAGE_JSON" ]]; then
  echo "Could not find package.json in the extracted archive." >&2
  exit 1
fi

PROJECT_DIR="$(dirname "$PACKAGE_JSON")"
if [[ ! -f "$PROJECT_DIR/package-lock.json" ]]; then
  echo "package-lock.json is missing from $PROJECT_DIR; npm ci requires the lockfile." >&2
  exit 1
fi

printf '%s\n' "$PROJECT_DIR"
