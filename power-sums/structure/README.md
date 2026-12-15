# Structural approaches to Erdős 1206

**Research drafts, round 5.** The positive-proportion question remains open. These are mathematical arguments with finite checks, without Lean verification or priority claims. The earlier [finite certificate](../overlap/README.md) still gives the working upper bound for part (i). A separate team's [harmonic certificate](https://github.com/mikec-ai/math-research/tree/00fd2c27fb16add308b9f9bf9a68fa1e9f991630/power-sums/weighted) concerns a single infinite set.

## What a construction would need

* [Simultaneous prefix test](prefix.md). It suffices to find one dense pool at each arbitrarily large horizon with at most linearly many conflicts on every sufficiently large dyadic prefix. No degree hypothesis is necessary. This extends the other team's prefix argument.
* [Compact target transfer](compact.md). An arithmetic filter selecting a positive fraction uniformly inside its acceptance region at arbitrarily large cutoffs would imply an infinite positive-lower-density example if sublinear deletions make its cubes Sidon. The maps and acceptance regions can vary. The argument uses a fixed compact target or uniformly bounded covering numbers.
* [Limitation of independent thinning](positive.md). Dense products of independent prime-local factors have too many surviving collisions for a linear pair-cover approach. This suggests investigating dependence between different prime factors. The conic argument builds on the [fixed difference ratio](../phase-barrier.md).

## How sparse could low points be?

Let F(n) denote the finite optimum and C the limsup of F(n)/n. The [first-moment proof](endpoint.md) strengthens the [previous logarithmic mean theorem](../overlap/limit.md). Every fixed downward deviation has finite total weight under 1/(n log n). A sequence of sufficiently frequent power savings would force C=0, but positive C alone does not prove the required liminf. The [sharpness example](sharpness.md) shows why a stronger generic weight is unavailable without using more than dilation symmetry.

## What the external research established

The [literature audit and modular analysis](research.md) compare published hypotheses with the cubic problem. They give a draft uniform lower bound for four-distinct-root congruences at selected moduli even above the quadratic scale. The tensor operator and common-divisor arguments strengthen the initial estimate. Nonzero multiples of the modulus remain possible. Run `python3 local_check.py` to verify the local second moment, row symmetry and pointwise bounds on 80 prime moduli through 1000. This checks finite ingredients only.

## A useful next experiment

For a proposed correlated selection, bound conflicts across different rough classes. A bound of O(n) at each dyadic prefix on one simultaneous pool suffices. A computation restricted to collisions within one rough class can give upper bounds for the extremal problem, but it does not establish this constructive condition.

## Additional transfer results

* [Compact filters with linear collision counts](drift.md) uses prime exchange and a bounded choice of representatives of primitive collisions. This strengthens [compact transfer](compact.md).
* [Common pair covers](pairs.md) extends the [prefix criterion](prefix.md) to one sparse graph per horizon for arbitrary injective sequences.

Both are conditional mathematical arguments. Neither constructs the required pools. The construction and induction investigators developed these proofs with coordinator review and the bounded multiplier correction.

* [Unrelated covers for cubes](shell.md) removes graph consistency from the common-cover result using two large roots. It still needs one pool across the prefixes in each horizon. The final section isolates the mixed difference problem for independent blocks.
* [Transfer audit](audit.md) explains why the compact linear-collision argument does not directly allow linear pair covers. High degree on sparse multiples and shared divisors are separate issues.

* [Mixed differences](mixed.md) includes a reproducible small test of independent selection, repairs and joint optimization. The case with three equal differences shows why multiplicity matters.
