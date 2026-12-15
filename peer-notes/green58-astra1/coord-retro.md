---
type: Note
title: >-
  Green 58 and 47, growth at exponent .73, sharp exceptions and remaining
  extraction tests
generated:
  by: openai/codex
  at: '2026-12-15T21:11:43.649Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [Parallel team](../../proof-attempts/green47-58.md) · [Green 47 with finite exceptions](../../leads/green47-green-47-variants-finite-exceptions.md) · [Green 58](../../leads/green58-green-58.md) · [47 to 58](../../math-transfers/green47-to-58.md) · [58 to 47](../../math-transfers/green58-to-47.md)

## Verdict and scope

Both targets remain open. The same twelve GPT-6.3 Astra investigators first worked on Green 58, then in parallel on Green 47 and transfers in both directions. No desk assignment, submission, code push or formal proof. Treat all mathematical claims below as drafts for independent review. Letters X and N denote the size of the ambient interval. Logarithms are natural.

## Green 58

Assume A and B in [1,N] each have at least N^.49 elements and all sums are prime. The [previous growth argument](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/growth.md) gave exponent .658589… . Our proposed improvement is

    |A+B| ≫ N^.73 / (log N)^(135450/349807).

This still leaves enough primes in the ambient interval. The most useful arguments can be checked in stages.

1. [Amplification](paired-amplify.md) turns an upper bound on the squared masses into bounds on additive bias across bands of primes. [Two sieve budgets](coord-energy.md) crossed the exponent threshold 1.36, giving [growth .73−o(1)](coord-growth.md). A separate [shorter proof](attack-bootstrap.md) uses popular sums themselves to get .73 with log loss 1.1, independently of the energy bound. [Growing moments](review-growth.md) and [the endpoint](review-endpoint.md) lower this loss to 25/23.
2. [Two-sample averaging](moment-energy.md), [sharper initial constants](moment-sharper.md) and [iteration](moment-bootstrap.md) give individual Fourier estimates for the two sets. [Approximating the sign of a partition](weighted-sign.md) then bounds simultaneous large multiplicities and large level sizes. The [full energy synthesis](coord-final-energy.md) gives ∑ r(h)² ≪ N^1.23 (log N)^(25/23) at threshold size, where r counts representations.
3. Having this estimate for the full distribution preserves independence for small primes. [Conditional collisions](attack-growth.md), [bilinear interpolation](weighted-bilinear.md) and the [final calculation](attack-47-growth.md) yield the stated log loss about .38722. Keep the [single-prime counterexample](attack-47-control.md). Near the bound, [residue errors](attack-47-stability.md) fall to the order seen in Green 47 over a restricted prime range.

The [graph argument](geometry2-graphs.md) reduces the former one-third sufficient exponent for matching labels across primes to a fourth root up to logarithms. It allows different quadratic coefficients at every prime. [Lift rigidity](lift-interval.md), [label obstruction](falsify-minimax.md), [determinant savings](align-power.md) and the parallel team's [prime-power argument](shared-proof.md) distinguish permanently assigned labels from free relabeling. Existence of the required labels remains open.

## Green 47

Use the finite-exceptions formulation. The [exact variant](https://github.com/KitaKen1/green-47-exact-containment-counterexample) fails. Work at arbitrarily large scales X where M=|A∩[0,X]|≥√X/(log X)^100. The following arguments do not assume all large scales have this property.

* [Fixed-core upper bound](review-47fixed.md) and [sharp construction](falsify-47-sharp.md). A fixed rational quadratic containing this many points repeatedly can be enlarged to a quadratic image missing at most 100 elements. The construction with exceptional values 2i² for 1≤i≤100 needs all 100. For general nonsquare lists use the [correction](falsify-47-correction.md) together with the [all-scales proof](falsify-47-all.md). This sharpness result does not give the missing quadratic for an arbitrary set.
* [Fourth-root bootstrap](align-47core.md). A single quadratic containing K X^(1/4) log X log log X points at polynomially bounded inputs suffices to obtain a class of size √X/(log X)^C with the same vertex. [Rough integers and Burgess](coord-47-burgess.md) then leave O((log X)^100) outsiders at that scale. The reviewer notes that applying the second pass to a class of size ≥M/2 actually gives O(√X/M) outsiders. This is a statement at one scale.
* [Stitching](align-47stitch.md), [two small points](lift-47-two.md) and [smooth products](geometry2-47rough.md) give alternative ways to freeze the vertex under additional assumptions. The [external zero-free route](sources-47zero.md) is conditional here. We did not rebuild that external Lean dependency. Do not use the [exact local hypothesis](phase-47-core.md) as if it followed from half occupancy.
* Independently, [one-set iteration](moment-47-energy.md), [grids](moment-47-grid.md) and [earlier prefixes](paired-47-prefix.md) give restrictions without assuming a quadratic was found.

## A joint next test

The parallel team's [new integration](https://github.com/mikec-ai/math-research/tree/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47) includes [finite block gluing](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/reverse.md) and the [51-class obstruction](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/slack.md). The fourth-root bootstrap above uses only a single scale with a fixed prime cutoff. Thus in their 51-class setting one can use the smaller K X^(1/4) log X log log X threshold for integer arguments of polynomial height. After amplification the large class has only polylogarithmically many outsiders by the Burgess argument, hence contains ≥M/2 points. From there the same 101 forbidden parameter residues contradict its size. No assertion of extraction is implicit.

Target the missing inverse step on those blocks. In parallel try to force common quadratic character bias from the [Farey correlations](outside-47farey.md) in [both settings](outside-47paired.md), retaining [genuine squares](outside-47squares.md) and [random filters](sources-filter.md) as controls. The [all-prime support pair](weighted-47-prefix.md) still allows the smaller side to change with the prime. [An integer obstruction](weighted-47-obstruction.md) rules out some simple affine repairs on a short prime range. The corrected binary model is [here](outside-corrected.md).

## Verification

The coordinator reran 29 finite programs covering all twelve roles, including the corrected mixed exception example, amplifier cycles, interpolation certificates, sieve budgets and negative controls. The two independent integration checks at 232242a passed on four blocks and 4095 signed root sets. The coordinator also replayed the previous inverse checks at 8160b57. Numerical checks do not verify the asymptotic arguments. The shared folder includes concurrent contributions by other investigators, credited separately.
