#!/usr/bin/env bash
# Export one Palomar entry as the root of a standalone repository.
#
# Palomar checks every .lean file of a submitted repository for a `module` header. The archival files in
# lefttosolve/ (Lean v4.33.1) have none and must stay byte for byte, so a submission cannot come from this
# repository as a whole. This script copies palomar/<entry>/ plus LICENSE and NOTICE into <dest>, creates a
# git repository there, and runs the same module-header and line-count check as PalomarTemplate.
# Usage: scripts/export-palomar-entry.sh <entry> <dest>      (nothing is pushed)
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
entry="$1"; dest="$2"
src="$here/palomar/$entry"
[ -f "$src/comparator.json" ] || { echo "no such entry: $entry" >&2; exit 1; }
[ ! -e "$dest" ] || { echo "$dest exists" >&2; exit 1; }
mkdir -p "$dest"
git -C "$here" ls-files -- "palomar/$entry" | while read -r f; do
  rel="${f#palomar/$entry/}"; mkdir -p "$dest/$(dirname "$rel")"; cp "$here/$f" "$dest/$rel"
done
cp "$here/LICENSE" "$here/NOTICE" "$dest/"
printf '.lake/\n' > "$dest/.gitignore"
python3 - "$dest" <<'PY'
import os, re, sys
root = sys.argv[1]; bad = 0
for d, subs, names in os.walk(root):
    subs[:] = [s for s in subs if s not in (".git", ".lake")]
    for n in names:
        if not n.endswith(".lean"): continue
        t = open(os.path.join(d, n), encoding="utf-8").read()
        body = re.sub(r"/-(?![-!]).*?-/", "", t, count=1, flags=re.S).lstrip()
        if n != "lakefile.lean" and not body.startswith("module"):
            print("no module header:", os.path.join(d, n)); bad = 1
        if t.count("\n") > 10000: print("over 10,000 lines:", n); bad = 1
sys.exit(bad)
PY
git -C "$dest" init -q -b main
echo "exported $entry to $dest (not committed). Submit with project path '.' and comparator path 'comparator.json'."
