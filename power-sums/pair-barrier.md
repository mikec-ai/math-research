# Erdős 1206(i) · literature check and a limitation on the pair method

## Source audit, December 15, 2026

The [original problem](https://www.erdosproblems.com/1206) and [formal declaration](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/1206.lean#L41) ask for a fixed positive proportion of the first N cubes at all sufficiently large cutoffs. Distinct unordered pairs include doubles. The sets can vary with the cutoff. Positive lower density in the infinite question would suffice by restriction. I found no solution in the sources checked. Palomar's query for Erdos 1206 and the Google DeepMind formal-conjectures issue search returned no hits.

* [Tait's dissertation, Theorem 5.1.3, printed page 61](https://www.math.cmu.edu/~mtait/thesis.pdf#page=73) states a finite lower bound of order N^(8/9). I have not verified the preceding attribution of an asymptotic count to Hooley. That attribution should not be used without a primary check.
* [A recent infinite partial result](https://itsdavis.com/solved-conjectures/results/erdos-1206-sidon-cubes/infinite/) claims growth N^(8/9) with logarithmic losses on every sufficiently large dyadic interval. Its [scope audit](https://itsdavis.com/solved-conjectures/results/erdos-1206-sidon-cubes/audit/) gives the proof status. The argument already uses an upper bound on edges sharing two roots.
* [OEIS A401479](https://oeis.org/A401479) and [Leandre Jack's computation](https://github.com/leandrejack-afk/erdos-computations/blob/main/e1206/README.md) cover exact finite maxima through 300. [Other finite checks](https://www.erdosproblemaday.com/report/1206) include a dual witness for a transversal bound. The [desk brief](https://lefttosolve.com/p/Erdos1206.erdos_1206.parts.i/agent.txt) records much larger numerical estimates, unsuccessful coloring attempts and a prior matching argument.

## Pair method

For two fixed roots x<y the number of four-root collisions containing them is at most τ(x³+y³)+τ(y³−x³). If they share a side, the sum of the other two roots divides x³+y³ and determines their product. If they are on opposite sides, the positive difference h of the other roots divides y³−x³, and (u+h)³−u³ increases strictly with positive u. Consequently the pair codegree is N^o(1). The following barrier explains why that bound and the dilation structure alone cannot justify a linear lower bound.

## A dilation-invariant model with codegree one and no dense independent sets

There exists a single family H of four-element subsets of the positive integers with the following properties.

* An edge remains an edge under any positive rational rescaling yielding integers.
* Every pair of vertices lies in at most one edge.
* H on [N] has O(N log³ N) edges, yet its independence number is o(N).

Proof. Independently select every four-set with maximum m with probability p(m) = (log m)²/m³. Process selected sets by increasing maximum with lexicographic tie-breaking. Mark a selected set if two of its six small-to-large ratios coincide, or if any one occurred in any earlier selected set, even one already marked. Retain the unmarked sets. Include in H all positive integer multiples of their primitive versions obtained by dividing by their gcd. All pairs within and between retained representatives have distinct ratios, hence a given pair identifies the representative, the corresponding pair and the multiplier uniquely.

The following estimates are for dyadic N. In a shell M/2 < m ≤ M, sets containing a fixed reduced ratio u/v with u<v have at most M/v choices for its multiplier and M² choices for the remaining vertices. The expected number of selected sets through N carrying this ratio is therefore O((log N)³/v) by summing over shells. Independence bounds the expected number of distinct selected-set pairs sharing a ratio by O((log N)^7), summing the squared bound over u<v≤N. Within a single four-set, repeated ratios on disjoint pairs give O(M² log M) possibilities through M by summing (M/v)² over reduced ratios. Pairs sharing a root must form a geometric progression and give at most M/v² choices for the triple and M choices for its fourth root. This again gives O(M² log M) possibilities. Their expected selected count summed over all shells is finite. Thus by Markov and Borel–Cantelli the number of marked sets through N is eventually at most √N almost surely.

Put k=ceil(N/(log N)^(1/3)). Since p decreases for m≥4, each k-set has expected selected-edge count at least p(N) times binom(k,4), of order at least N (log N)^(2/3). A lower-tail Chernoff bound and union bound over at most 2^N subsets give summable probabilities that any such set has fewer than half that lower bound. Eventually every k-set retains an edge even after marking. Each retained edge belongs to H, so the independence number is o(N), also between dyadic cutoffs by monotonicity.

For the size bound, each selected four-set of maximum m and gcd g can add at most Ng/m edges through N, including when m>N. Put W_M equal to the sum of g/m over selected sets in the dyadic shell M/2 < m ≤ M. For r=1,2 the sum of g^r over all four-sets through M is O(M⁴) by bounding g^r by the sum of d^r over divisors of g and then using at most (M/d)^4 multiples. Thus E W_M = O(log² M) and Var W_M = O(log² M / M) by independence. Chebyshev and Borel–Cantelli imply W_M = O(log² M) almost surely. The shells M≤N contribute O(N log³ N). In larger shells only g≥M/(2N) contributes. The same divisor estimate with d≥M/(2N) gives expected contribution O(N log² M (N/M)²) per shell, hence O(N log² N) overall. To make the tail bound almost sure, the variance of the total weight g/m restricted to such sets over all M>N is at most O(log² N / N), again by independence. Chebyshev and Borel–Cantelli apply on dyadic N. This proves the asserted edge bound by monotonicity.

This random model does not respect the cubic equation. It rules out arguments using only these listed combinatorial hypotheses. An actual solution must exploit more structure. This argument has not been independently reviewed or checked in Lean.
