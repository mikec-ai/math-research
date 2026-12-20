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
for module in Copy Gap Fibers Center Angular Seven Orbit Reach; do
  lean +leanprover/lean4:v4.19.0 -DwarningAsError=true -o "$scratch/$module.olean" "$module.lean" | tee "$scratch/log"
  python3 - "$scratch/log" "$module" <<'VERIFY'
import re
import sys
from pathlib import Path
expected = {
    "Angular": ["TwoCuts.integral_overlap", "TwoCuts.offset", "TwoCuts.rejects_old",
                "TwoCuts.endpoints", "TwoCuts.octant_pos"],
    "Reach": ["SquareReach.movement", "SquareReach.exact_price"],
    "Orbit": ["EdgePairs.slice", "EdgePairs.two_products", "EdgePairs.obstruction",
              "EdgePairs.permutations", "EdgePairs.sharp",
              "EdgePairs.expansion", "EdgePairs.classification"],
    "Seven": ["Seven.certificate", "Seven.strict_cost"],
    "Copy": ["SharedIndex.select", "SharedIndex.amplify", "SharedIndex.reweight"],
    "Center": ["FixedProduct.same_center"],
    "Gap": ["TwoCuts.strict_corner", "TwoCuts.excess_cost"],
    "Fibers": ["TwoCuts.regular", "TwoCuts.collision_test", "TwoCuts.binary_test"],
}
log = " ".join(Path(sys.argv[1]).read_text().split())
checked = re.findall(r"'([^']+)' depends on axioms: \[([^\]]+)\]", log)
allowed = {"propext", "Classical.choice", "Quot.sound"}
if ([name for name, _ in checked] != expected[sys.argv[2]]
        or any(not set(deps.split(", ")).issubset(allowed) for _, deps in checked)
        or "sorryAx" in log):
    raise SystemExit("Missing theorem or unexpected axiom set")
VERIFY
done
python3 -B audit.py
python3 -B rectangles.py
python3 -B cover_dual.py
python3 -B crossing.py
python3 -B line_prices.py
python3 -B matrix.py
python3 -B trace.py --check
