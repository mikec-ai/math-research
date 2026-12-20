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
export LEAN_PATH="$scratch:$LEAN_PATH"
trap 'rm -rf "$scratch"' EXIT
for module in Copy Gap Fibers Center Angular Seven Orbit Reach \
  PowerSlice PowerMaps FirstLetter Primitive Auxiliary SharpAux \
  Contraction Detector Crossed Closure Cycle Divisor BinaryLift Limits \
  Classification Weighted Activation Single Saturation CZFour Walsh Cube \
  Six Three Join Coordinates; do
  lean +leanprover/lean4:v4.19.0 -DwarningAsError=true -o "$scratch/$module.olean" "$module.lean" | tee "$scratch/log"
  python3 - "$scratch/log" "$module" <<'VERIFY'
import re
import sys
from pathlib import Path
expected = {
    "PowerSlice": ["PowerSlice.vanishes", "PowerSlice.sparse_singular", "PowerSlice.singular",
        "PowerSlice.combine_left", "PowerSlice.combination_singular",
        "PowerSlice.second_combination_singular"],
    "PowerMaps": ["PowerSlice.output_eq_slice", "PowerSlice.contraction",
        "PowerSlice.common_singular"],
    "FirstLetter": ["PowerSlice.atZero_rank", "PowerSlice.mapped_atZero_rank",
        "PowerSlice.common_mapped_rank", "PowerSlice.common_rank",
        "PowerSlice.common_rank_all"],
    "Primitive": ["PowerSlice.primitive_scale", "PowerSlice.nonsingular_slice",
        "PowerSlice.primitive_obstruction"],
    "Auxiliary": ["PowerSlice.auxOutput_eq", "PowerSlice.aux_common_rank",
        "PowerSlice.auxiliary_of_support", "PowerSlice.auxiliary_obstruction"],
    "SharpAux": ["PowerSlice.auxiliary_selection", "PowerSlice.auxiliary_twice",
        "PowerSlice.auxiliary_upper", "PowerSlice.auxiliary_sharp"],
    "Contraction": ["Contraction.minor_obstruction", "Contraction.rank_obstruction",
        "Contraction.no_maps_of_minor", "Contraction.no_maps_of_rank"],
    "Detector": ["Detector.detector_act", "Detector.detector_one", "Detector.detector_map",
        "Detector.det_zero_preserved", "Detector.det_reduces_to_one", "Detector.dvd_card_pow",
        "Detector.dvd_card_pow_of_act", "Detector.two_three"],
    "Crossed": ["Detector.common_column", "Detector.crossed", "Detector.powers"],
    "Closure": ["Detector.evaluate", "Detector.closure_zero"],
    "Cycle": ["Detector.binary_singular"],
    "Divisor": ["Detector.dvd_scalar", "Detector.dvd_card", "Detector.dvd_card_lift",
        "Detector.binary_dvd_two"],
    "BinaryLift": ["Detector.binary_mod", "Detector.binary_orbit", "Detector.binary_lift"],
    "Limits": ["Detector.relation", "Detector.obstruction", "Detector.no_common_lift",
        "Detector.large_exclusion", "Detector.binary_only"],
    "Classification": ["Detector.classification"],
    "Weighted": ["Detector.weighted_dvd", "Detector.weighted_block_dets",
        "Detector.weighted_block_zero"],
    "Activation": ["Detector.Activation.witness_mod", "Detector.Activation.witness_orbit",
        "Detector.Activation.positive"],
    "Single": ["Detector.Activation.single_impossible", "Detector.Activation.activation"],
    "Saturation": ["CZ.bound", "CZ.reduction"],
    "CZFour": ["CZ.block_sums", "CZ.three_copies", "CZ.expand", "CZ.pair", "CZ.four"],
    "Walsh": ["CZ.walsh_no"],
    "Cube": ["CZ.cube_no"],
    "Six": ["CZ.six_no"],
    "Three": ["CZ.no_four_five", "CZ.yes_four_four", "CZ.no_three_six", "CZ.maximum_product"],
    "Join": ["Excitation.join_top", "Excitation.join_higher", "Excitation.entry_top",
        "Excitation.entry_higher", "Excitation.join_power"],
    "Coordinates": ["Contraction.coord_no", "Contraction.coord_certificate"],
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
python3 -B cz_check.py
python3 -B excitation.py
python3 -B check_search.py "$scratch"
python3 -B trace.py --check
