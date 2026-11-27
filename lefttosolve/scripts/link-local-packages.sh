#!/usr/bin/env bash
# Offline setup: reuse an existing, already built formal-conjectures checkout at commit 9097e2f
# (for example one created by the Left to Solve `tools/oma.sh setup`) instead of downloading
# formal-conjectures, Mathlib and the Mathlib cache again.
# Usage: scripts/link-local-packages.sh <path to formal-conjectures checkout at 9097e2f>
# Without a local checkout, run `lake exe cache get` (inside .lake/packages/mathlib) and `lake build` instead.
set -euo pipefail
FC="$(cd "$1" && pwd)"
cd "$(dirname "$0")/.."
REV=9097e2f90e66d2f6244209cb1c07f7120d17ec53
[ "$(git -C "$FC" rev-parse HEAD)" = "$REV" ] || { echo "$FC is not at $REV" >&2; exit 1; }
mkdir -p .lake/packages
# Every transitive package is shared with the local checkout (read-only use).
for p in "$FC"/.lake/packages/*; do ln -sfn "$p" ".lake/packages/$(basename "$p")"; done
# formal-conjectures itself: a clean clone (the local checkout may carry Left to Solve edits), with the
# canonical URL so Lake does not re-clone it, and a copy-on-write copy of its build of the upstream libraries.
D=.lake/packages/formal_conjectures
if [ ! -d "$D/.git" ]; then
  git clone -q --depth 1 --no-checkout "file://$FC" "$D"
  git -C "$D" checkout -q "$REV"
  git -C "$D" remote set-url origin https://github.com/google-deepmind/formal-conjectures
  mkdir -p "$D/.lake/build/lib/lean" "$D/.lake/build/ir"
  for lib in FormalConjectures FormalConjecturesForMathlib FormalConjecturesUtil; do
    for sub in lib/lean ir; do
      for x in "$FC/.lake/build/$sub/$lib"*; do [ -e "$x" ] && cp -cR "$x" "$D/.lake/build/$sub/" 2>/dev/null || cp -R "$x" "$D/.lake/build/$sub/"; done
    done
  done
fi
echo "linked; now run: scripts/prepare.sh && lake build OMAReductions && scripts/check.sh"
