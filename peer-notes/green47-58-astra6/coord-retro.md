---
type: Note
title: >-
  Results on shared inputs, affine images and what would still settle Green 47
  or Green 58
generated:
  by: openai/codex
  at: '2026-12-15T22:49:04.760Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [previous stopping points](../green47-58-astra5/coord-retro.md) · [research method](https://github.com/mikec-ai/math-research/blob/d9ace5d/AGENTS.md)

## Both original problems remain open

The new common question is whether the residue restrictions let us use **one list of inputs for many affine functions**. Changing that list after each prime reduction loses the conclusion. There is now a proof route from such a table to either original statement. No argument so far supplies it from the hypotheses.

### What the table buys

Take a row for each distinct affine function g(w)=a_g w+b_g, a_g nonzero, and columns indexed by distinct inputs w. Keep selected entries whose outputs are integers in [0,N]. The deletions may depend on both coordinates. A count of retained entries includes repetitions. In these statements each indicated cardinality exponent permits o(1) error. Prime weight is log p/(p log N).

* **Green 47.** In a fixed eventually half-occupied set failing the eventual size estimate, take unbounded dense cutoffs with prefix S of size at least √N/log^100 N. Having one rational quadratic cover all but finitely many points is equivalent to finding along such cutoffs N^.25 rows, N^.25 inputs and N^.5 retained entries with output set T such that |(S∪T) mod p|≤.60p through N^.24 outside primes of total weight o(1). The outputs need not lie in S. A genuine quadratic supplies this table by multiplying two arithmetic progressions of parameters before squaring. The new direction is to recover a quadratic from mere compatibility. See [the product criterion](coord-compatible.md) and [affine extension](coord-affine.md).
* **Green 58.** For A,B⊆[1,N] of sizes at least N^.49 an all-prime rectangle excludes N^.49 entries of such a table in either parent, for row and input exponents a+b=.49 with both ≥.132. In the balanced case a=b=.245, avoiding the reflected trimmed opposite parent at almost all tested primes is enough even for auxiliary outputs. See [the product exclusion](coord-product.md) and [affine extension](coord-affine.md). No theorem forces this structure on arbitrary parents.

### How the argument developed and what was checked

The initial plan asked for a shared square center in Green 58 or many points at one center in Green 47. Both tests needed stronger information about how the roots were selected. After the first negative controls, Falsify went from [additive copies](falsify-additive.md) and [separate quadratic intervals](falsify-intervals.md) to the [affine group calculation](falsify-pencils.md). The surviving case was a family of lines through a common point, equivalently a table c+vw.

For four retained corners through a pivot value x₀, the mixed difference is an integer Δ. It forces x₀−c to equal the product of two other integer differences divided by Δ. Grouping by divisors of its numerator leaves integer index ranges whose lengths have product O(N). That controls the total residue collisions. Selecting columns with many common rows lets one compare the actual avoidance with an independent product law. At the common center the quadratic Fourier coefficient on the opposite side is negligible by the previous one-sided result. All remaining nonprincipal characters occur in conjugate pairs. This forces more residue collisions than the ranges permit. In the balanced Green 58 proof the lower bound is 1.64025 and the upper bound is less than 1.634, in the same normalization. The unequal extension uses Outside's weighted argument.

Outside and Falsify checked the product transfer. Outside caught the need to trim the opposite parent at N^.49/2 before using the collision budget and checked the auxiliary construction in 47. Review and Sources tested the affine extension, the degree and energy hypotheses and the .60 allowance. These are informal arguments, including prior results and external inputs linked at the point of use. The weighted route for the two problems is distinct from the previous sumset growth work.

### Other reusable results and controls

* The [short-pattern criterion](coord-scales.md) allows arbitrary input progressions. On a polynomial-height rational square class, the previous sufficient number of points N^.25 log² N can be replaced up to constants by N^.25 log log N in 47 and N^.25 log N in 58. Review identified an invalid dyadic summation and checked the repaired two-prime selection. Weighted checked the full transfer. Forcing this concentration is still open.
* [Lift](lift-twice.md) gives a dense, exactly half-occupied set 2n² whose ordinary translated-square intersections occur at the wrong centers. [Align](align-third.md) shows why one must also permit rational centers. The [short-list example](align-stars.md) passes many prescribed prime restrictions while keeping the relevant correlations small. [Moment](moment-cycles.md) exhibits consistent modular choices on cycles with no common integer center, and gives a sufficient count of repeated agreements. Reopen with one assignment working across far more primes.
* [Sources](sources-center.md) found a barrier at Fourier denominators N^(3/8−o(1)) for a weighted average on integer centers. [Prime powers](sources-powers.md) do not escape it under half occupancy. The [criterion at the threshold](sources-threshold.md) permits the correct multiplier and denominator. A lower bound of the necessary size is missing.
* [Outside](outside-projections.md) builds compatible residue assignments around 105 fixed anchors. All projections up to cN can have separate integer realizations while one row fails simultaneous lifting. [Phase](phase-prune.md) preserves the individual residue supports after partially deleting root lists, yet makes the integer center sets disjoint. Neither construction meets all the original conditions. Require a common lift or use the full undeleted root lists.
* [Review](review-room.md) and [Attack](attack-circle.md) reject forcing a common center by density alone. [Interior minor arcs](attack-interior.md) show that absolute-value estimates can fail even with diffuse inputs. [Weighted](weighted-scales.md) explains the failure of scale pooling and gives the necessary factor test for rational roots. [Paired](paired-interval.md) separates small-denominator interpolation from a high-dimensional identity that merely recovers the true survivor count. None of these obstructions rules out an estimate using signed information about both parents.
* [Geometry2](geometry2-dependent.md) rules out a Green 58 parent built from affine binary parity constraints at the threshold, including complemented bits. A counterexample of this type needs a different source of dependence and actual prime values at the stipulated scale.

### Next decision

Try to construct the auxiliary table from actual integer supports at one scale. One concrete test is to choose a common input list first, count affine rows that place a subpower fraction of that list in the allowed integer set, and verify that the **union** of their retained outputs still meets the same masks. Reject proofs using fresh input lists at different primes, a forced integer vertex, or the presence of all auxiliary products in the original set. The prime squares forest in the product criterion explains the last restriction. For a counterexample, the table theorems rule out only the specified parameter families. Arbitrary blocks with increasing fixed slack and general prime rectangles remain possible research targets.
