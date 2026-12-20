#!/usr/bin/env bash
# With no argument, use a disposable checkout of the pinned Mathlib.
# With one argument, use an already built checkout without fetching dependencies.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
expected=c44e0c8ee63ca166450922a373c7409c5d26b00b
if (( $# > 1 )); then
  echo "usage: bash check-orbit.sh [path-to-built-mathlib4]" >&2
  exit 2
fi
unset LEAN_PATH LEAN_SRC_PATH LEAN_SYSROOT
work=$(mktemp -d "${TMPDIR:-/tmp}/edge-pairs.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
if (( $# == 0 )); then
  lib="$work/mathlib4"
  git clone --quiet --branch v4.19.0 --depth 1 --single-branch \
      https://github.com/leanprover-community/mathlib4.git "$lib"
else
  lib=$(cd "$1" && pwd)
fi
cd "$lib"
if [[ "$(git rev-parse HEAD)" != "$expected" ]]; then
  echo "Expected Mathlib v4.19.0 at $expected" >&2
  exit 1
fi
if (( $# == 0 )); then
  lake build Cache.Main
  lake env lean --run Cache/Main.lean get Mathlib.Algebra.BigOperators.Ring.Finset \
    Mathlib.Data.Rat.Cast.Order Mathlib.Data.ZMod.Basic Mathlib.Tactic.Ring \
    Mathlib.Tactic.FinCases
fi
echo "Mathlib $expected"
lake env lean --version
lake env lean -DwarningAsError=true "$here/Orbit.lean" | tee "$work/axioms"
for name in slice two_products obstruction permutations sharp expansion classification; do
  grep -Fqx "'EdgePairs.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" \
    "$work/axioms" || { echo "Unexpected axiom report for $name" >&2; exit 1; }
done
