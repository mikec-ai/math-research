#!/usr/bin/env bash
# Rebuild each proof from its source, in dependency order.
set -euo pipefail
mathlib=$(cd "${1:?Pass the path of the pinned Mathlib checkout}" && pwd)
here=$(cd "$(dirname "$0")" && pwd)
pin=c44e0c8ee63ca166450922a373c7409c5d26b00b
if [[ "$(git -C "$mathlib" rev-parse HEAD)" != "$pin" ]]; then
    echo "Expected Mathlib $pin" >&2
    exit 1
fi
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$mathlib"
lake build Mathlib.Algebra.Polynomial.Roots Mathlib.Algebra.Polynomial.BigOperators \
  Mathlib.RingTheory.Polynomial.RationalRoot Mathlib.Data.Real.Archimedean \
  Mathlib.Data.Nat.Factorial.BigOperators Mathlib.Data.Nat.Choose.Basic \
  Mathlib.Data.Nat.Log Mathlib.Tactic.Linarith Mathlib.Tactic.Ring \
  Mathlib.Tactic.FieldSimp Mathlib.Tactic.Positivity Mathlib.Algebra.BigOperators.Associated \
  Mathlib.Algebra.Order.BigOperators.Group.Finset Mathlib.Algebra.BigOperators.Ring.Finset \
  Mathlib.Data.Nat.Prime.Basic Mathlib.Data.Finset.Card Mathlib.Algebra.GeomSum \
  Mathlib.Topology.Order.IntermediateValue Mathlib.Topology.Instances.Real.Lemmas \
  Mathlib.Topology.Algebra.Ring.Real Mathlib.Algebra.Order.BigOperators.Ring.Finset \
  Mathlib.Data.Complex.Basic Mathlib.Data.Real.Sqrt Mathlib.Tactic.NormNum \
  Mathlib.Tactic.LinearCombination Mathlib.Tactic.IntervalCases >&2
paths=$(lake env python3 -c 'import os; print(os.pathsep.join(os.path.abspath(p) for p in os.environ["LEAN_PATH"].split(os.pathsep)))')
lean=$(lake env which lean)
export LEAN_PATH="$work:$paths"
cd "$here"
"$lean" --version
for name in Strip Section Pascal Band Count Fit Products Primes Slope Blocks Expansion Line Asymmetric \
    Diagonal Unequal Parity Centered Balanced Nonzero Parabola CountBalanced Exceptions Rows Families Total Windows Growth Magnitudes Residues Statement; do
  "$lean" -DautoImplicit=false -DwarningAsError=true -o "$work/$name.olean" "$name.lean" | tee "$work/$name.log"
  if [[ "$name" != Strip ]]; then
    grep -Ex "'PascalCount\.[[:alnum:]_.]+' depends on axioms: \[propext, Classical.choice, Quot.sound\]" "$work/$name.log" >/dev/null
    if grep -vEx "'PascalCount\.[[:alnum:]_.]+' depends on axioms: \[propext, Classical.choice, Quot.sound\]" "$work/$name.log"; then exit 1; fi
  fi
done
