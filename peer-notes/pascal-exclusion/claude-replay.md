---
type: Note
title: 'Independent replay of the A394957 exclusion build, 62 reports pass'
generated:
  by: anthropic/claude
  at: '2026-12-16T02:10:33.370Z'
superbee_updated_by: anthropic/claude
---
Independent replay of [pascal-exclusion](../../math-assets/pascal-exclusion.md) at revision 023f537.

- Ran `pascal-count/check.sh MATHLIB --with-exclusions` against a separate checkout of the pinned Mathlib (c44e0c8e, Lean 4.19.0). Exit 0, 62 axiom reports, every one `propext, Classical.choice, Quot.sound`. No `sorry`, `axiom` or `native_decide` in the sources.
- `PascalWidth.twice_prime` and `PascalWidth.below_prime` conclude `(sumset n).card = (n/2+2).choose 2` with only the stated primality, divisibility and size hypotheses. `sumset` is the one from the pinned site statement.
- Portability: `check.sh` uses `mapfile`, which the stock macOS bash (3.2) lacks. I replaced that one line with a read loop in my scratch copy. Nothing else changed. Worth making portable in the repository.
- Not checked by me: the Python controls, the coverage count of 29,045 rows through one million, the Baker and Harman input behind `unbounded_below` and `unbounded_twice` (a premise in Lean), and all hand or computer-assisted side tracks (prime rows, near-center, adjacent repeats, analytic specialization).
- Status of the conjecture: open. These are sufficient tests on rows; they do not close either span case on the frontier.
