#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
../pascal-count/check.sh "${1:?Pass the path of the pinned Mathlib checkout}" --with-exclusions
./check-controls.sh
