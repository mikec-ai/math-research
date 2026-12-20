#!/usr/bin/env bash
# Run against an existing, built Mathlib checkout. No lake update or clone.
set -euo pipefail
lib=$(cd "${1:?Pass the path of a built Mathlib v4.19.0 checkout}" && pwd)
cd "$(dirname "$0")"
expected=c44e0c8ee63ca166450922a373c7409c5d26b00b
if [[ "$(git -C "$lib" rev-parse HEAD)" != "$expected" ]]; then
  echo "Expected Mathlib $expected" >&2
  exit 1
fi
unset LEAN_SRC_PATH LEAN_SYSROOT
export LEAN_PATH="$lib/.lake/build/lib/lean"
for path in "$lib"/.lake/packages/*/.lake/build/lib/lean; do
  if [[ -d "$path" ]]; then export LEAN_PATH="$LEAN_PATH:$path"; fi
done
lean +leanprover/lean4:v4.19.0 --version
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
for module in Copy Gap Fibers Center; do
  lean +leanprover/lean4:v4.19.0 -DwarningAsError=true -o "$scratch/$module.olean" "$module.lean" | tee "$scratch/log"
  python3 - "$scratch/log" "$module" <<'VERIFY'
import re
import sys
from pathlib import Path
expected = {
    "Copy": ["SharedIndex.select", "SharedIndex.amplify", "SharedIndex.reweight"],
    "Center": ["FixedProduct.same_center"],
    "Gap": ["TwoCuts.strict_corner", "TwoCuts.excess_cost"],
    "Fibers": ["TwoCuts.regular", "TwoCuts.collision_test", "TwoCuts.binary_test"],
}
log = " ".join(Path(sys.argv[1]).read_text().split())
names = re.findall(r"'([^']+)' depends on axioms: \[propext, Classical.choice, Quot.sound\]", log)
if names != expected[sys.argv[2]] or "sorryAx" in log:
    raise SystemExit("Missing theorem or unexpected axiom set")
VERIFY
done
python3 -B audit.py
python3 -B matrix.py
python3 -B trace.py --check
