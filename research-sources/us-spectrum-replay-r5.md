---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Source
title: R5 exact arithmetic and conditional spectral arguments
citation: >-
  math-research 46e003c6c5d1b6aab6823a9e188e5e02fc730403
  unique-sums/positivity-r5.md and tests/spectrum.py
inspection_state: inspected
source_url: >-
  https://github.com/mikec-ai/math-research/blob/46e003c6c5d1b6aab6823a9e188e5e02fc730403/unique-sums/positivity-r5.md
independence_group: us-spectrum-r5
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:15:10.528Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# Identity and scope

Published research branch at 46e003c6c5d1b6aab6823a9e188e5e02fc730403. The [proofs](https://github.com/mikec-ai/math-research/blob/46e003c6c5d1b6aab6823a9e188e5e02fc730403/unique-sums/positivity-r5.md), [exact controls](https://github.com/mikec-ai/math-research/blob/46e003c6c5d1b6aab6823a9e188e5e02fc730403/unique-sums/tests/spectrum.py) and [run log](https://github.com/mikec-ai/math-research/blob/46e003c6c5d1b6aab6823a9e188e5e02fc730403/unique-sums/verification.txt) concern upper-only relaxations, plus a finite check on class energies. The [stationary consequences](https://github.com/mikec-ai/math-research/blob/46e003c6c5d1b6aab6823a9e188e5e02fc730403/unique-sums/spectrum-r5.md) are conditional paper arguments.

# Inspection and access

Run python3 -B unique-sums/tests/spectrum.py with the standard library. Rebuild all proofs with python3 -B unique-sums/verify.py --mathlib PATH using the pinned checkout. The combined run passed 41 declaration checks. These concern the Lean files and exclude the new analytic arguments.

# Limits

The finite optima concern the relaxed shared budget with cyclic positivity. The constructions need no convolution root. No result here proves H2.
