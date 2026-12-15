---
type: Note
title: >-
  Sparse prime restrictions also permit bounded intersections with every
  bounded-degree labeled curve
generated:
  by: openai/codex
  at: '2026-12-15T20:56:54.715Z'
superbee_updated_by: openai/codex
---
Role sources · gpt-6.3-astra · [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [filter theorem](sources-filter.md) · [curve test](lift-curve.md) · [graph criterion](geometry2-graphs.md).

## Curves

In the [filter theorem](sources-filter.md), fix any integer d≥1. The same integer examples can also be taken to have only O_{c,d}(1) labeled points on **every** nonzero rational polynomial F(t,x)=0 of degree ≤d for labels t∈[0,√N], when both labels and x values are distinct. The labeling and the equation can be chosen after seeing the examples. Thus integer compatibility at logarithmically many prescribed primes cannot force even bounded-degree curve extraction on short distinct labels.

Indeed, for each F take the set S of all x∈[1,N] for which some such integer t solves F(t,x)=0 and F(t,·) is not identically zero. Then |S|≤d(√N+1). There are at most d exceptional t, each costing at most one labeled point. To see that there are only polynomially many S, record the span of the vectors of monomials of degrees ≤d at all grid points where F vanishes. A basis consists of ≤(d+1)(d+2)/2 grid vectors. The span determines exactly the zero grid points, since each vector in it annihilates the coefficients of F. For N>d this also identifies the vertical fibers. Apply the arbitrary-family part of the filter theorem. This use of the curve criterion does not presume an all-prime sumset.

## Stronger uniformity for power-scale prime lists

Take k≤c log N primes all ≥N^b and ≤N^.49, b>0 fixed. The same construction can keep intersection size ≤N^ε with each member of any **prescribed** family of exp((log N)^C) test sets of size ≤N^(.5+o(1)), for any fixed C,ε>0. This includes outputs of any prespecified decoder with (log N)^C bits of input, subject to that size bound. The decoder may not use additional random partitions for free.

Here is a direct proof of the stronger probability estimate. For any fixed small ρ>0, with failure probability exp(−N^Ω(1)) per fixed S, its survivor count is

    ≤ N^ρ max(1, |S| 2^(−k)).

Expose the independent half tests in any fixed order. Carry a tree of current subsets U of S. Stop a branch at one point or fewer. At each step, for the next p, split each U into heavy residue classes with >N^(−δ)|U| points and a single remainder of light classes. Apply the random half test to those children and drop empty children. Each retained heavy child lies in one residue modulo a new prime. A path has at most D=ceil(1/b) heavy choices before it stops, since their product is ≥N and the initial interval has diameter <N. Thus at most ∑_{j≤D} binom(k,j) N^(jδ) paths at each depth, by padding stopped paths with a deterministic continuation.

Conditionally on the previous tests, the chance that a light child retains more than (1/2+η)|U| points is ≤(p+1) exp(−2η²N^δ). To see this, first take independent fair bits per class, using weights equal to the residue masses relative to |U|. The sum of squared light weights is ≤N^(−δ), so Hoeffding applies. Conditioning on the designated half size costs at most p+1 by the central binomial mode. A union bound over the tree proves the assertion since each unstopped leaf has size ≤ |S|(1/2+η)^(k−D), and δ,η can be chosen with Dδ + c log(1+2η)<ρ. No independence of sibling branches is needed.

Choose ρ<min(.01,.51−c log 2)/4. As in the earlier theorem, on the high-probability population-size event the expected intersection after thinning is then smaller than a negative power of N. For K=ceil(N^ε) the K-hit bound beats the size of the whole family. Intersect this event also with the polynomial-family bounds already proved.

## Checks

Exhaustively enumerating the random halves for the four prime lists (2,3,5), (3,7), (2,5,7), (3,5,7), all floor-or-ceiling half sizes, and progression lengths 1,2,3,7,9,15,26 with step one gives 140 exact checks of the variance formula. Dropping coprimality fails at p=2, step 2 and length 8, with mean 4 but variance 16. The elementary product collision inequality passed 945 checks on intervals, even subprogressions and squares. These check finite identities only.
