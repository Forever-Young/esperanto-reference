#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if git -C "$ROOT" symbolic-ref -q HEAD >/dev/null &&
    ! git -C "$ROOT" rev-parse --verify HEAD >/dev/null 2>&1; then
  printf '%s\n' '0.0.0-draft'
  exit 0
fi
BASE=0.0.0
# Try patterns from nearest to farthest, ignoring tags outside vX.Y.Z.
EXCLUDES=(--exclude '*-*')
while TAG="$(git -C "$ROOT" describe --tags --abbrev=0 --match 'v[0-9]*.[0-9]*.[0-9]*' "${EXCLUDES[@]}" 2>/dev/null)"; do
  if [[ "$TAG" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    BASE="${TAG#v}"
    break
  fi
  EXCLUDES+=(--exclude "$TAG")
done
HASH="$(git -C "$ROOT" rev-parse --short=7 HEAD)"
printf '%s-%s\n' "$BASE" "$HASH"
