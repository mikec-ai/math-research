#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
here=$PWD
if [[ $# != 1 ]]; then
    echo "Usage: $0 MATHLIB | --controls" >&2
    exit 2
fi
unset PYTHONOPTIMIZE
if [[ $1 != --controls ]]; then
    pin=c44e0c8ee63ca166450922a373c7409c5d26b00b
    cd "$1"
    [[ $(git rev-parse HEAD) == "$pin" ]] || { echo "Expected Mathlib $pin" >&2; exit 1; }
    lake build Mathlib.Data.Fintype.Powerset Mathlib.Data.Fintype.Prod Mathlib.Data.Finset.Max \
        Mathlib.RingTheory.Coprime.Lemmas Mathlib.Data.Real.Archimedean \
        Mathlib.Algebra.Order.BigOperators.Ring.Finset Mathlib.Tactic.Linarith >&2
    paths=$(lake env python3 -c 'import os; print(os.pathsep.join(os.path.abspath(p) for p in os.environ["LEAN_PATH"].split(os.pathsep)))')
    lean=$(lake env which lean)
    cd "$here"
    "$lean" --version
    for source in Transport Prune; do
        result=$(LEAN_PATH="$paths" "$lean" -DautoImplicit=false -DwarningAsError=true "$source.lean") ||
        { echo "$result" >&2; exit 1; }
        echo "$result"
        if [[ $source == Transport ]]; then names="divide eliminate"; else names="prune"; fi
        for name in $names; do
            grep -Fxq "'PascalTransport.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" <<< "$result"
        done
    done
fi
for file in check_transport.py audit/check_{jets,lines,centers}.py {grid,global,real,height}/check.py; do
    echo "=== $file"
    (cd "$(dirname "$file")" && python3 -B "$(basename "$file")")
done
