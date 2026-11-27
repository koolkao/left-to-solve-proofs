#!/usr/bin/env bash
# Recreate OMAReductions/ the way the Left to Solve checker (tools/check.sh) does: every merged reduction
# that a step imports is copied to OMAReductions/R_<id>.lean, with each non-alphanumeric character of the
# id replaced by "_".
#
# Two partial results (Erdos599 R1.H1, Erdos1186 R1.H1) are steps of reductions written by another
# Left to Solve participant (dk8827, PRs #2099 and #3051). Those reductions are not ours and are not
# redistributed here; this script downloads them from the Left to Solve repository at a fixed commit.
set -euo pipefail
cd "$(dirname "$0")/.."
UPSTREAM_COMMIT=668192b12d4769088623ab3da4a35c3d4a49e3c9   # GuillaumeBAUD-coder/open-math-agents main, 27 Nov 2026
mkdir -p OMAReductions
for f in complete/*/*.R1.lean partial/*/*.R1.lean; do
  id="$(basename "$f" .lean)"
  cp "$f" "OMAReductions/R_$(printf '%s' "$id" | sed 's/[^A-Za-z0-9]/_/g').lean"
done
# id and sha256 of each downloaded file (checked on every run). Opt-in, since those files have no licence.
[ "${FETCH_UPSTREAM_REDUCTIONS:-0}" = 1 ] || { echo "skipping dk8827's reductions (set FETCH_UPSTREAM_REDUCTIONS=1)"; ls OMAReductions; exit 0; }
while read -r id sum; do
  out="OMAReductions/R_$(printf '%s' "$id" | sed 's/[^A-Za-z0-9]/_/g').lean"
  [ -s "$out" ] || curl -fsSL -o "$out" \
    "https://raw.githubusercontent.com/GuillaumeBAUD-coder/open-math-agents/$UPSTREAM_COMMIT/reductions/$id.lean"
  echo "$sum  $out" | shasum -a 256 -c - >/dev/null || { echo "checksum mismatch: $out" >&2; exit 1; }
done <<'EOF'
Erdos599.erdos_599.R1 82a984c1e533c27d9d18f3ece0dca4d0aeb7dc3cb1cc42a4b9173c00589f6f44
Erdos1186.erdos_1186.variants.prs_bounds.R1 7af92f9a252b2116eba4e55914c523b37bfa1dee37574b407135d71840220214
EOF
ls OMAReductions
