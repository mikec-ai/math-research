# Square review · 20 December 2026

**Verdict.** Three fresh Codex reviewers found no counterexample to the [corrected square argument](https://github.com/mikec-ai/math-research/blob/c5f90da587bc64f9ca4de6b9c350d6e2d3759d3b/constructions/atg/SQUARE.md). The results concern the three-entry tensor $T_0$. The strongest additional conclusion is a strict upper bound for **every preflat**. A short [certificate](Seven.lean) checks the finite cover and its cost. See the [revised argument](SQUARE.md#bounds-for-the-missing-corner) for its mathematical dependencies.

The reviews came from separate contexts in the same model family. One reviewer derived the integral before seeing the proposed formulas. These are internal adversarial checks. No human referee, independent publication decision or full Lean proof is represented here.

## What each review tested

| Reviewer | Main challenge | Outcome |
|---|---|---|
| Axioms and literature | Does grouping work for arbitrary leg maps, trivial parties and rational input? Are zero quantum weights permitted? | The axioms check out. The write-up now states the maps, field extension, normalization and zero convention explicitly. This reviewer supplied the seven rectangles and traced the earlier construction in Eto. |
| Independent calculation | Can one recover the correction term from the definition and from actual grouped tensors? | Recovered the same coefficient, including the switch at π/6. The separate implementation matched all 1,021 nonempty supports of sizes 3×3, 2×4 and 4×2 with one signed coefficient assignment per support. |
| Copying and bounds | Does the argument spend a sum law where only preflat rules are available? Can the support deletion fail? | The proof uses the sum law only for the sharper flat upper bound. This reviewer also checked the seven-rectangle argument separately and supplied the greedy packing lower bound. The axioms reviewer obtained the same lower rate by random packing. |

## What changed

* **Scope.** The fixed-width measurement is a variant of [Eto, Appendix B.3](https://hexagonmath.org/pdf/2612.04265v1#page=52). Evaluating Eto's existing rotation-invariant construction already gives separation from the Crofton preflat on this example. The comparison is useful without a priority claim.
* **A sharp distinction.** A small three-site direct sum violates the sum law for both witnesses. Both attain the full price on genuine inputs to [Problem 7.13](https://hexagonmath.org/pdf/2612.04265v1#page=35), in agreement with [Remark C.15](https://hexagonmath.org/pdf/2612.04265v1#page=62). This closes the route of adjusting cut spacing to refute that problem.
* **Stronger bounds.** At the missing corner, the common lower bound is approximately 3.174783 bits. The upper bound is approximately 3.980133 bits for every preflat and 3.747740 bits for every flat. The two distinct numerical witness values are examples within these bounds. The extremal preflat values and the exact answer for flats are undetermined here.
* **Reproducibility.** Added the rectangle packing and cover tests, changed interpolation nodes to nonzero rationals and checked the second filter on two copies with negative local exponents. The first estimate of the mixed offset length was wrong above π/6. [Angular.lean](Angular.lean) now refutes that version at the point (4/5,3/5) and integrates the corrected length directly.

## Independent numerical replay

Run the following from the repository root with NumPy installed. We used Python 3.12.12 and NumPy 2.3.5.

```sh
OPENBLAS_NUM_THREADS=1 python3 -B constructions/atg/referee.py
```

[referee.py](referee.py) is the independent calculation adapted for repeat runs, with a further comparison to the rotating construction. It partitions the full circle at every crossing of the offset boundaries and uses trigonometric antiderivatives for each interval. It computes actual matrix ranks, normalizes a witness, diagonalizes the outer reduced density matrices and compares the entropy with the upper bound. It uses the original formula and quadrature as targets for comparison only.

Across 1,021 masks, the maximum absolute errors in nats were below 0.000000000000003 for Cr and B and below 0.000000000000001 for the gap in Eto's construction. The run used floating-point arithmetic. It did not optimize over every invertible map. The upper bound comes from [CVZ, Corollary 3.31](https://arxiv.org/pdf/1709.07851v3#page=27) and the written restriction.

## Formal and finite checks

The [main replay](README.md#checks) uses only Lean, built Mathlib and Python's standard library. The [verification log](verification.txt) includes sixteen Lean declarations across the campaign, seven added for this review. The extraction argument, the preflat axioms for the witnesses, the optimized entropy value, and the asymptotic bounds still rely on written proofs. A Lean check of the 64 coefficients in the cover is distinct from a formal construction of the map between tensors.

A future challenge should target an unproved step with a different mechanism. For $T_0$, one concrete question is whether the two integral witnesses are extremal among preflats. For Problem 7.13 a proposed counterexample must evade the class in Remark C.15. A missing odd entry fails the hypothesis immediately.
