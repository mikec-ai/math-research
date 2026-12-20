---
type: Note
title: Tensor geometry · What do the geometric laws imply?
generated:
  by: openai/codex
  at: '2026-12-20T16:34:05.463Z'
superbee_updated_by: openai/codex
---
# Does tensor geometry force arithmetic?

A small working model for [Eto, Sections 3, 5 and 8](https://hexagonmath.org/pdf/2612.04265v1#page=37). The records below describe **one functional at a time** on the entire Euclidean plane, over rational tensors. They separate rules, counterexamples and unanswered implications. An arrow is a sufficient condition. A missing arrow proves nothing.

**The decision.** Test a consequence shared by both arithmetic hypotheses. An integral $U\equiv X_Q\bmod 2$ and a genuine plane flat pricing $U$ below $4\log |Q|$ would refute modularity and the uniform estimate for that flat. For the homogeneous version of Question L the counterexample must also be homogeneous. A proof that the exact square law holds would leave both converses unproved. A tensor orbit exclusion gives no price inequality by itself.

**Vocabulary.** A preflat has zero, monotonicity, product, grouping and Euclidean wire normalization. Adding the sum law gives a flat. Homogeneity concerns scaling placements. Modularity requires monotonicity for the arithmetic comparison of integral tensors. A1 compares simultaneous prime-power precision to the log of the entrywise one-norm, uniformly in the sense of [Definition 5.2(b)](https://hexagonmath.org/pdf/2612.04265v1#page=21). ErrorSquare is the version allowing a controlled error. ExactSquare quantifies over all integral lifts on the square, whereas PairedSquare concerns nonzero pair coefficients with no additional entries.

## Query the model

From the repository root use `python3 -B constructions/atg/domain.py ExactSquare --given flat`. Add `--dir "$BOARD"` for the live Superbee table or `--check` to run the scope tests. Run `A1 --given preflat homogeneous` and `A1 --given flat homogeneous` to see how adding one law changes what the known countermodel establishes.

## Implication records

| Status | Requires | Conclusion | Evidence | Scope |
|---|---|---|---|---|
| proved | flat | preflat | [Eto 3.2](https://hexagonmath.org/pdf/2612.04265v1#page=9) | Drop the sum law. |
| proved | flat | sum | [Eto 3.1](https://hexagonmath.org/pdf/2612.04265v1#page=8) | Ordinary entrywise sums with the binary fee. |
| proved | preflat sum | flat | [Eto 3.2](https://hexagonmath.org/pdf/2612.04265v1#page=9) | Constant placements already cost zero. |
| proved | preflat | width | [Eto 3.4](https://hexagonmath.org/pdf/2612.04265v1#page=9) | Shared label on any finite set. |
| proved | preflat | PairedSquare | [Eto 7.8](https://hexagonmath.org/pdf/2612.04265v1#page=33) | Full support on the paired letters only. |
| proved | flat modular | ErrorSquare | [Eto 8.4(a)](https://hexagonmath.org/pdf/2612.04265v1#page=38) | Arithmetic monotonicity supplies the error estimate. |
| proved | flat ErrorSquare | ExactSquare | [Eto 8.4(a)](https://hexagonmath.org/pdf/2612.04265v1#page=38) | Amplify a lift by taking powers. |
| proved | flat A1 | ExactSquare | [Eto 8.4(b)](https://hexagonmath.org/pdf/2612.04265v1#page=38) | Independent route using a grid of translated cells. |
| proved | flat ExactSquare | binaryW | [Eto 7.14](https://hexagonmath.org/pdf/2612.04265v1#page=36) | W here means two edge pairings on four legs after binary flips. |
| refuted | preflat homogeneous | sum | [Crofton, Eto B.3](https://hexagonmath.org/pdf/2612.04265v1#page=52) | Integrated cut rank violates the sum law. |
| refuted | preflat homogeneous | A1 | [Eto 6.2(c)](https://hexagonmath.org/pdf/2612.04265v1#page=29) | The same homogeneous Crofton countermodel fails at two primes. It is outside the flat class. |
| open | flat | modular | [Question M](https://hexagonmath.org/pdf/2612.04265v1#page=37) | Need a proof for every arithmetic comparison or a genuine violating flat. |
| open | flat homogeneous | A1 | [Question L(a)](https://hexagonmath.org/pdf/2612.04265v1#page=37) | Uniformity over alphabets is essential. |
| open | flat | ExactSquare | [Problem 7.13](https://hexagonmath.org/pdf/2612.04265v1#page=35) | Extra even entries are the unresolved case. |
| open | flat | binaryW | [Eto 7.14](https://hexagonmath.org/pdf/2612.04265v1#page=36) | An explicit test instance, not the whole question. |

## A falsifiable approach

For a proposed strict violation at **one specified tensor and placement**, fix a positive rational gap in bits. Use price variables in bits for placed tensors with rational coordinates. Include all rational local restrictions, products, push, normalization, zero, constant placements and the sum law, adding homogeneity for rational dilations when testing that class. Bound each variable between zero and the cost of transporting the legs from the origin. A valid upper bound at rational sites is the sum over legs of their distances to the origin times the ceiling of the binary log of their alphabet size.

Each finite fragment is a finite union of closed linear feasibility problems with algebraic coefficients. The maximum in the sum law can be split into two branches. Infeasibility in **all** branches excludes that gap globally. A feasible finite sample is weak evidence. Only simultaneous feasibility of every finite fragment implies a global countermodel. Indeed the bounds give a product of compact intervals. The constraints are closed, so the finite intersection property applies. The wire transport bound gives a Lipschitz extension in the placement coordinates, preserving the laws by continuity. All finite alphabets and leg sets may be enumerated up to relabeling by monotonicity and grouping. This is a compactness argument, with no guarantee that the search terminates.

**Held-out test.** Start from geometric laws only and try to exclude a fixed deficit for the binary edge tensor. Keep modularity, A1, ErrorSquare and ExactSquare out of the inputs. A single gap exclusion tests the machinery. To settle the value, derive a uniform argument for arbitrarily small gaps or an extendible strict counterexample. Reject any proposed new axiom that merely restates the target. Do not count additional lift obstructions as evidence about this implication.

## How to maintain the model

Use the source version and statement number, field, placement scope, quantifier, and strength of the allowed transformations. Keep unpublished deductions in the candidate register until checked. Equivalence requires two implications with the same hypotheses. A countermodel to a weaker implication does not refute a stronger one. The three-leg single-excitation tensor and the four-leg sum of pairings are unrelated uses of the letter W.

The companion query reads this table from the repo or from Superbee through its CLI. It lists one-assumption routes within the recorded rules. Predicates listed as open or refuted never become inference rules. To test whether a new bundle earns its cost, have a fresh agent recover both routes to ExactSquare, explain the Crofton exception and identify which direction remains open. Expand only where a new source changes a concrete inference, countermodel or proposed test.
