#!/usr/bin/env bash
# Controls are independent of the compilation transcript.
set -euo pipefail
cd "$(dirname "$0")"
for path in controls.py short/controls.py review/controls.py adjacent/check.py \
            analytic/controls.py balanced/check.py local/screen.py review/check_survivors.py; do
  printf "\n%s\n" "$path"
  (cd "$(dirname "$path")" && python3 -B "$(basename "$path")")
done
