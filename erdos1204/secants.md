# Close prime steps cannot supply the required overlaps

[Original question](https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i) · [Sufficient overlap test](Admissible.pdf#page=4) · [Curve lemma](secants-curves.md) · [Finite checks](check_secants.py)

**Erdős 1204(i) remains open.** We show that a family of progressions which would refute the conjecture by the overlap test must exploit pairs of prime steps away from every fixed finite list of small rational ratios, in the sense below. The omitted classes are arbitrary and can depend on the entire prime list. This removes a restriction in the [quadratic test](periods.md) at the expense of restricting which pairs we count.

## Statement

Fix 2/3<a<b<1 and constants C>0 and B≥1. Let H grow, H^a/2≤P≤H^b and K=H/P. For any subset of the primes P≤p<2P choose one class modulo each p. Write D_p for that class in [1,H]. Count an incidence (p,n), n∈D_p, once if it admits at least one partner q≠p in the block with n∈D_q and

    |r p−s q| ≤ C K log K       for some integers 1≤r,s≤B.               (1)

The total number of these incidences is

    o(H/log H),                                                       (2)

uniformly in all the choices. In particular this includes |p−q|≤C K log K. That interval is long enough to offer order K potential partners near a typical prime. A simple count of the available prime steps would no longer give (2).

Summing (2) over the dyadic blocks costs o(H). Thus if the [overlap criterion](kakeya.md#what-would-settle-part-i) holds on this exponent interval, a positive proportion of the required savings must remain after ignoring all incidences accounted for by (1). Ratios with growing denominators and distant pairs in general are still available. The proof also leaves open constructions supported below exponent 2/3.

## A determinant for a dense graph of secants

We first prove a statement about integral points. Use P^ε≤K≤P^(1−ε) with fixed ε>0. Let the abscissas x be distinct positive integers ≤B₀P, each a prime times an integer ≤B₀, and let |y_x|≤B₀P be arbitrary integers. Here and below B₀ is fixed. Assume the x lie in one interval of length L≤B₀ K log K. Draw a simple graph on these points such that for every edge with abscissas x,z,

    y_x + j x = y_z + j z,     j an integer, |j|≤3K,                  (3)

and no two edges at the same vertex have the same j. We claim there are o(K²) edges, uniformly in the interval and the points.

There are O(K) vertices. For each possible multiplier the prime lies in an interval of length O(K log K). For example, on an interval of length M=⌈B₀K log K⌉, primes above M^(1/4) avoid zero modulo the primes up to M^(1/4). The ordinary large sieve gives O(M/log M) of them, as in the [conic proof with step 1](secants-curves.md#conics). Smaller primes add at most M^(1/4).

Suppose instead that there are ≥cK² edges along a sequence. Repeatedly remove a vertex of degree below γK while possible, with γ>0 so small that the total number of removed edges is at most cK²/2. There remain m vertices with γK≤m≪K, each of degree at least γK.

### Sampling rows

Choose a large fixed d, let D=(d+1)(d+2)/2, and sample D distinct remaining vertices uniformly in order. Form the square matrix whose rows are the evaluations of all monomials in two variables of total degree at most d. Let Δ be its determinant. If Δ≠0 then

    log |Δ| ≤ log(D!) + dD log(B₀P).                                (4)

An edge between sampled vertices i and k gives congruent rows modulo |x_i−x_k|, by (3). The following lower bound holds for nonzero Δ, using only edges within the sample:

    log |Δ| ≥ R,
    R = ∑_{edges ik} log |x_i−x_k|
        − ∑_{i<h<k} log gcd(|x_i−x_k|,|x_h−x_k|).                    (5)

Indeed for each prime separately, process rows in decreasing order of k. From row k subtract an earlier neighboring row with maximal valuation of the abscissa difference if there is such a neighbor. The earlier rows are still original. This gives at least that maximum in the valuation of Δ from row k. For nonnegative weights the maximum is at least the sum minus the sum of pairwise minima. Summing with logarithmic weights and allowing every triple in the subtracted term proves (5).

Each sampled pair has probability bounded below by a fixed positive constant of being an edge of length ≥√K. This follows from the minimum degree and the fact that ≤2√K distinct abscissas can be closer to a given one. Hence the expected positive term in R is ≥c₁D(D−1) log K for some c₁>0 independent of d.

For any sampled triple, condition on x_k. For an integer divisor t≤L, at most 2L/t other abscissas are congruent to x_k modulo t. The probability that the gcd in (5) exceeds U≥1 is therefore

    ≪ ∑_{U<t≤L} L²/(t²m²) ≪ (log K)²/U.

Taking U=(log K)^4 gives expected log gcd O(log log K) since each difference is O(K log K). Thus for fixed d, E R ≥ (c₁−o(1))D(D−1) log K.

Choose d so large that the right side of (4) is less than half this lower bound for large P, using log P≤(log K)/ε. Since R≤D² log L even when Δ=0, the probability that Δ=0 is bounded below by a positive constant independent of P.

### From dependence to contradiction

On the event Δ=0 some sampled row belongs to the span of its predecessors. For at least one row index, and some realization of the earlier rows, the conditional probability of this event is bounded below by a fixed positive constant. Their span is proper. A nonzero rational linear functional vanishing on the span supplies a nonzero polynomial of degree ≤d vanishing at ≫K graph vertices. By the [component argument](secants-curves.md#exceptional-points-and-extracting-a-component), an absolutely irreducible curve F with integer coefficients of polynomial height contains ≫K of these vertices.

The [integer secant bounds](secants-curves.md) apply. At each nonsingular vertex on F there are o(K) possible j leading to other points on F. The bounded number of singular vertices cost O(K) edges. Each vertex outside F has only P^o(1) neighbors on F because each corresponding abscissa difference divides the nonzero value of F at that outside vertex. The sum of degrees on F is therefore o(K²), contrary to minimum degree γK at ≫K vertices. This proves the graph claim.

## Turning genuine overlaps into graph edges

Set W=C K log K. Cover [P,2BP] by intervals of length 2W, starting at integer multiples of W. Use all intervals meeting this range. Every pair in (1) has x=r p and z=s q together in one of them, and there are O_{B,C}(P/(K log K)) intervals. For large H each x has a unique such representation, since p≥P>B. Each interval contains at most one multiple of a given p.

For n∈D_p∩D_q and x,z from that pair we have

    |n/x−n/z| ≤ H W/P² = C K² log K/P = o(1),

using a>2/3. Of the two roundings j=⌊n/x+θ⌋ with θ=0 or 1/2, at least one gives the same j for x and z. Indeed two reals differing by less than 1/2 cannot straddle both an integer and a half-integer. We have 0≤j≤K+1.

Fix one interval and one rounding. For each n∈[1,H] group all x=r p in this interval with n∈D_p by their j. In a group of size t≥2 match disjoint pairs arbitrarily. This produces ⌊t/2⌋≥t/3 edges. Every incidence to be counted in (2) occurs in a nonsingleton group in at least one interval and rounding. We count only matched edges. The factor of three covers even a large group sharing a single point.

The vertex associated to x in such an edge has height y=n−jx. The height is congruent to the chosen class modulo p and lies in [−θx,(1−θ)x), so there are exactly r possible heights at x. Select one independently and uniformly at each x, keeping edges with both heights selected. The expected fraction retained is at least 1/B². With these choices fixed, the resulting graph is simple since distinct primes p,q have pq>H and hence at most one common n. At any vertex all surviving edge indices j are distinct, since x,y,j determine n and the vertex is matched just once there.

We now have the graph in (3) with a fixed B₀ large enough and ε small in terms of a,b. There are o(K²) edges even before selecting heights, by expectation. Summing over both roundings and all intervals proves (2) since

    (P/(K log K)) · o(K²) = o(H/log H).

The [finite replay](check_secants.py) checks determinant divisibility, matching and both choices of rounding. Run `python3 -OB erdos1204/check_secants.py` from the repository root. The fixtures include 360 minors, 626 target incidences and 4,021 matched edges across overlapping intervals, multipliers and roundings. They do not test the uniform asymptotic estimates.
