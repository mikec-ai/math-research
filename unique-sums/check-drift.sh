#!/usr/bin/env bash
# Run from the study directory with the pinned compiler on PATH.
set -euo pipefail
fc=$(cd "${1:?Supply a Formal Conjectures checkout}" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp "$(dirname "$0")/lean/Drift.lean" "$(dirname "$0")/lean/Energy.lean" "$work"
unset LEAN_PATH LEAN_SRC_PATH LEAN_SYSROOT
cd "$fc"
test "$(git rev-parse HEAD)" = 9097e2f90e66d2f6244209cb1c07f7120d17ec53
test -z "$(git status --short --untracked-files=no)"
lean --version | grep 'version 4.33.1,'
lake --keep-toolchain build Mathlib.Algebra.Order.BigOperators.Ring.Finset Mathlib.Data.Finset.Prod Mathlib.Order.Interval.Finset.Nat Mathlib.Tactic.Linarith
python3 -I - <<'PY'
import json,pathlib,subprocess
for p in json.load(open('lake-manifest.json'))['packages']:
    path=pathlib.Path('.lake/packages')/p['name']
    def git(*args):
        return subprocess.check_output(['git','-C',str(path),*args],text=True).strip()
    if git('rev-parse','HEAD')!=p['rev'] or git('status','--short','--untracked-files=no'):
        raise SystemExit('Pin mismatch for '+p['name'])
    print(p['name'],p['rev'])
PY
export LEAN_PATH="$work:$(lake env printenv LEAN_PATH)"
cd "$work"
for m in Drift Energy; do
    sha256sum "$m.lean"
    lean -DautoImplicit=false -DrelaxedAutoImplicit=false -o "$m.olean" "$m.lean" | tee "$m.log"
    if grep -Eq 'warning:|error:|sorryAx' "$m.log"; then exit 1; fi
    leanchecker -v "$m"
done
