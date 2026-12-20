#!/usr/bin/env bash
# Replay the classification or a generated certificate. Fetch only if
# no built checkout was supplied. All transient products live in scratch.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
expected=c44e0c8ee63ca166450922a373c7409c5d26b00b
work=$(mktemp -d "${TMPDIR:-/tmp}/lifts.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
if (( $# > 2 )); then
  echo "usage: bash check-lifts.sh [path-to-built-mathlib4 [certificate.lean]]" >&2
  exit 2
fi
unset LEAN_PATH LEAN_SRC_PATH LEAN_SYSROOT
modules="PowerSlice PowerMaps FirstLetter Primitive Auxiliary SharpAux Detector Crossed Closure Cycle Divisor BinaryLift Limits Activation Single Classification"
if (( $# == 2 )); then
  cp "$2" "$work/Certificate.lean"
  case "$(head -1 "$work/Certificate.lean")" in
    "import Coordinates") modules="Contraction Coordinates" ;;
    "import Limits") modules="PowerSlice Detector Crossed Closure Cycle Divisor Limits" ;;
    *) echo "Expected certificate from obstruct.py" >&2; exit 2 ;;
  esac
fi
if (( $# == 0 )); then
  lib="$work/mathlib4"
  git clone --quiet --branch v4.19.0 --depth 1 --single-branch \
    https://github.com/leanprover-community/mathlib4.git "$lib"
else
  lib=$(cd "$1" && pwd)
fi
cd "$lib"
if [[ "$(git rev-parse HEAD)" != "$expected" ]]; then
  echo "Expected Mathlib $expected" >&2
  exit 1
fi
if (( $# == 0 )); then
  lake build Cache.Main
  imports=$(for m in $modules; do awk '/^import Mathlib\./{print $2}' "$here/$m.lean"; done | sort -u)
  lake env lean --run Cache/Main.lean get $imports
fi
export LEAN_PATH="$work:$lib/.lake/build/lib/lean"
for path in "$lib"/.lake/packages/*/.lake/build/lib/lean; do
  if [[ -d "$path" ]]; then export LEAN_PATH="$LEAN_PATH:$path"; fi
done
echo "Mathlib $expected"
lean +leanprover/lean4:v4.19.0 --version
cd "$here"
for m in $modules; do
  lean +leanprover/lean4:v4.19.0 -DwarningAsError=true -o "$work/$m.olean" "$m.lean" >"$work/log" || { cat "$work/log" >&2; exit 1; }
  if (( $# < 2 )); then
    case "$m" in
      Primitive) name=PowerSlice.primitive_obstruction ;;
      Auxiliary) name=PowerSlice.auxiliary_obstruction ;;
      SharpAux) name=PowerSlice.auxiliary_sharp ;;
      Single) name=Detector.Activation.activation ;;
      *) continue ;;
    esac
    grep -Fx "'$name' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/log"
  fi
done
name=Detector.classification
if (( $# == 2 )); then
  lean +leanprover/lean4:v4.19.0 -DwarningAsError=true "$work/Certificate.lean" >"$work/log" || { cat "$work/log" >&2; exit 1; }
  name=Generated.excludes
fi
cat "$work/log"
grep -Fqx "'$name' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/log"
