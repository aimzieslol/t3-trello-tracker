#!/usr/bin/env bash
# Regenerates the single net patch from a T3 Code checkout that has this work
# on top of <base>:  regen-patch.sh <base-commit>
set -euo pipefail

BASE="${1:?usage: regen-patch.sh <base-commit>}"
OUT="$(cd "$(dirname "$0")/.." && pwd)/patches/0001-trello-tracker.patch"

git diff "$BASE..HEAD" > "$OUT"
echo "wrote $OUT ($(wc -c < "$OUT") bytes) against $BASE"
echo "remember to update BASE in the repo root"
