#!/usr/bin/env bash
# Supply a built Mathlib v4.19.0 checkout. This script makes no network calls.
set -euo pipefail
base=$(cd "$(dirname "$0")" && pwd)
lib=$(cd "${1:?Supply the path to the Mathlib v4.19.0 checkout}" && pwd)
test "$(git -C "$lib" rev-parse HEAD)" = c44e0c8ee63ca166450922a373c7409c5d26b00b
unset LEAN_SRC_PATH LEAN_SYSROOT
export LEAN_PATH="$lib/.lake/build/lib/lean"
for path in "$lib"/.lake/packages/*/.lake/build/lib/lean; do
  if [ -d "$path" ]; then export LEAN_PATH="$LEAN_PATH:$path"; fi
done
cd "$base"
lean +leanprover/lean4:v4.19.0 --version
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
for module in CommonCenter Green60; do
  lean +leanprover/lean4:v4.19.0 -DwarningAsError=true -o "$scratch/$module.olean" "$module.lean" | tee "$scratch/log"
  python3 - "$scratch/log" <<'VERIFY'
from pathlib import Path
import sys
log = " ".join(Path(sys.argv[1]).read_text().split())
if "depends on axioms: [propext, Classical.choice, Quot.sound]" not in log or "sorryAx" in log:
    raise SystemExit("Unexpected axioms")
VERIFY
done
python3 -B common_center.py
python3 -B squares_and_codes.py
