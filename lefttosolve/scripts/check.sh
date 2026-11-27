#!/usr/bin/env bash
# Compile every archived file the way the Left to Solve CI does (`lake env lean <file>` with
# `#print axioms <theorem>` appended) and report the axioms of each main theorem.
# Usage: scripts/check.sh [file ...]   (default: every file under complete/ and partial/)
# Run scripts/prepare.sh and `lake build OMAReductions` first.
set -uo pipefail
cd "$(dirname "$0")/.."
files=("$@"); [ ${#files[@]} -gt 0 ] || files=(complete/*/*.lean partial/*/*.lean)
status=0
for f in "${files[@]}"; do
  case "$(basename "$f")" in
    *.R1.lean) thm="OMA.$(basename "$f" .lean | sed 's/[^A-Za-z0-9]/_/g; s/^/R_/').main" ;;
    *) thm="OMA.solution" ;;
  esac
  tmp="$(mktemp "${TMPDIR:-/tmp}/oma-check.XXXXXX").lean"
  { cat "$f"; printf '\n#print axioms %s\n' "$thm"; } > "$tmp"
  log="$(timeout 1800 lake env lean "$tmp" 2>&1)"; rc=$?
  rm -f "$tmp"
  ax="$(printf '%s\n' "$log" | tr '\n' ' ' | grep -oE "'$thm' (does not depend on any axioms|depends on axioms: \[[^]]*\])" || true)"
  if [ $rc -ne 0 ] || printf '%s\n' "$log" | grep -qE '(^|:)[0-9]+:[0-9]+: error'; then
    echo "FAIL  $f"; printf '%s\n' "$log" | tail -20; status=1
  else
    echo "OK    $f :: ${ax:-no axiom report}"
  fi
done
exit $status
