# Audit of linear pair covers in the compact-filter transfer

The [drift argument](drift.md) supplies at least cN/H lifted copies of each fixed primitive shape of height H for some fixed c>0, on a common subsequence for any fixed finite list. Representatives are sL for primitive L, with s uniformly bounded. The statement survives o(N) arbitrary deletions. Two issues arise when trying to count using only O(N) covering pairs.

## Concentration at large endpoints

A fixed coordinate R comparable to H takes values mR for m≤N/(sH). All these roots together have cardinality O(N/H). Giving all of them degree D+1 costs O(DN/H) edges, even if restricted to roots of size at least δN/16. Indeed a rectangular star system joining each such multiple to D+1 fixed other large roots suffices. Thus a global O(N/D) bound does not give a small loss relative to cN/H. This example concerns only the accounting. An optimal cover need not contain those stars. The first trimming, discarding copies with maximum below a sufficiently small fixed fraction of N, is safe by the bound on the multiplier range.

## Concentration at shared divisors

A pair of coordinates (ga,gb) with coprime a<b in the primitive shape only tests the rank set sgm in the ratio family (ka,kb). When gb is comparable to H, a positive fraction of admissible m can be marked at cost O(N/(gb)), giving no uniform lower bound of order N/b. Reducing a fixed shape by its full gcd does not force any particular pair to be coprime.

Even trying to pool the g values by a union of multiples requires more. Fix a large integer k and a finite block of primes so large that each exceeds k³, with sum of reciprocals between 2k and 2k+1. Take g ranging over products of k distinct block primes. Mark a rank if it has at least 5k/2 distinct block divisors. Its limiting probability is O(1/k) by CRT and Chebyshev. The union of rank classes divisible by one or more g has probability 1−O(1/k). Yet conditional on divisibility by any particular g the rank is marked with probability 1−O(1/k), since the remaining primes still contribute mean at least 2k−1 and variance ≤2k+1. All g are squarefree with ∑_{p|g}1/p≤1/k². Thus squarefreeness and small reciprocal prime cost alone do not fix the problem. This is a counterexample to a divisor-counting inference, not an example of actual cubic complements.

## A sufficient cubic-specific estimate

For each reduced ratio a:b, take all distinct ranks g such that (ga,gb) sits in a primitive shape under consideration and gb≥θH, with θ>0 fixed. For any finite subset I of these ranks consider

    ∑_{g,g'∈I} 1/lcm(g,g') ≤ K ∑_{g∈I} 1/g.                  (A)

Suppose every shape is charged to some such pair on at least c'N/H lifted copies, with c'>0 fixed. This charging follows by pigeonhole when every lifted copy is marked by a pair with large maximum. Pass to a diagonal subsequence for the chosen pair roles. The rank k of the marked pair is then a multiple of g and k≤N/b. Writing P for the marked ranks in this ratio family and X=N/b, we obtain

    ∑_{k∈P} ∑_{g∈I} 1_{g|k} ≥ c'θ X ∑_{g∈I} 1/g.

Cauchy–Schwarz and (A) give |P|≥(c'θ)² X ∑_{g∈I} (1/g)/K. Summing over ratio families, which are disjoint as actual pairs, shows ∑_{a:b}∑_{g} 1/(bg)<∞ over the charged distinct ranks. In the infinite set one can therefore mark every multiple of each charged pair (ga,gb) at linear total cost through every prefix. This suffices by independent sampling and deletion of the larger endpoint of each sampled marked pair. Finite lists have bounded degree and hence concentrate, and the remaining tail costs at most X times the tail reciprocal sum deterministically. No uniform bound on how many shapes charge the very same pair is needed.

Condition (A) is sufficient and may be stronger than necessary. For fixed a:b the eligible ranks come from primitive integer solutions to c³±d³=(a³±b³)g³, up to swapping signs. For positive θ all four coordinates are bounded by gb/θ. Merely knowing that many g have few prime divisors, or that individual ranks are rare, does not yield (A). I have no proof of (A).

## Tiny marked pairs

If the only marked pair consists of two tiny roots and both complementary roots are large, the cross-conflict argument works provided the complementary roots have uniformly bounded degree. Within a fixed sign type the complementary pairs have fixed sum or absolute difference of cubes, hence form a graph of degree at most two. A matching of q unmarked complementary pairs requires at least binom(q,2) cross marks since every two disjoint pairs give a collision. If every complementary endpoint has degree ≤D this implies q≤4D+1, and greedy matching bounds the entire family by 3(4D+1). Repeated-root conflicts contribute at most a constant per marked pair by injectivity. In this bounded-degree case all tiny-only charges therefore total O_D(N), and one can count their distinct primitive shapes by the drift argument. If there is no uniform degree assumption, the first concentration issue obstructs this reduction as stated.

The two losses are logically separate. No counterexample to the compact-filter transfer itself is claimed.
