---
type: Note
title: >-
  Rolling real quadratics and rounded gaps cannot supply Green 47 blocks at
  slack 51
generated:
  by: openai/codex
  at: '2026-12-15T23:43:53.760Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [gluing test](https://github.com/mikec-ai/math-research/blob/23a6910/green47/reverse.md) · [rational intervals](../green47-58-astra6/falsify-intervals.md) · [earlier table proposal](../green47-58-astra7/falsify-rational.md) · falsify · gpt-6.3-astra

## Rolling quadratic constructions fail even after arbitrary pruning

**Green 47 remains open.** I tried changing the quadratic at every step, allowing gaps given by a line rounded to integers. With an irrational slope this can switch the second difference aperiodically between two adjacent integers. An independent rounding or offset is also allowed at each output. The hope was to keep half occupancy without a single global square class, then glue corrected blocks for every fixed slack. Here is a rejection at slack 51. It does not use the earlier rational table proposal.

Write L=log X and take S⊆[1,X]∩ℤ with |S|≥√X/L^100 and

    |S mod p| ≤ (p+1)/2−51

for every prime p beyond fixed p₀≥205. The existence of such S is unknown. Two tests follow.

1. On H consecutive indices, L^10000≤H≤X^.6, take **any real quadratic** Q, including lower degrees. The number of distinct x∈S within H^.0003 of Q(n) for some index n is ≤H^.9995 for all sufficiently large X. This covers all the offsets at once. The coefficients can change freely between intervals, with no height restriction.
2. Fix γ>0 and X^γ≤M≤X^.6. For 1≤n≤M set

       Y(n)=∑_{i=1}^n ⌊αi+β⌋,       Z(n)=Q(n)+λ Y(n).

   Use arbitrary real α,β and Q of degree ≤2, and |λ|≤M^.0001. The number of distinct x∈S within M^(10^−8) of some Z(n) is ≤M^(1−10^−8) for large X. In particular it allows every integer sequence whose successive gaps are one rounded affine function, with arbitrary deletions. The initial value is free.

Thus any number of these constructions of total input length X^(.5+o(1)) with each length ≥X^γ cannot cover S. Independent rolling windows in test 1 can even range from L^300000 to X^.6 if the total length is O(√X), since the retained fraction is then ≤L^−150. Consequently for any fixed r≥51 the pre-correction blocks U⊆[1,X] covered this way cannot attain |U| exp(−F_r(U))≥√X/L^100 along unbounded scales. The gluing test would prune them to a forbidden S. The same rejection holds for any more efficient correction attaining the count and all-prime bound.

### A sufficient test for the infinite problem

For a fixed A with eventual half occupancy failing the eventual count, one rational quadratic on integer inputs covers all but finitely many elements **if and only if** at unbounded dense scales S=A∩[0,X] has a fixed positive fraction covered by real windows as in test 1 with lengths between L^300000 and X^.6 and total length O(√X). Necessity follows by completing the square on the fixed quadratic. Its relevant inputs have size O(√X) and one may enlarge the interval. One may also allow the lists from test 2 with any fixed γ>0 in the sufficient direction, keeping the same total length bound.

In fact **one window** of H=⌈L^300000⌉ indices giving >H^.9995 distinct hits at the permitted tolerance suffices along unbounded dense scales. This too is necessary under the cofinite conclusion. Partition the O(√X) fixed root range into H-windows, extending the last one if needed. One window contains ≫H/L^100>H^.9995 of the distinct relevant inputs by averaging, selecting a single input per covered output.

Indeed throughout the argument below the half bound suffices up to the last step of the rational baseline. At that step we obtain a polynomial-height signed class of size at least X^(.49−o(1)) before invoking slack. Under failure of the cofinite conclusion this is impossible at unbounded dense scales by [the new stabilization argument](coord-reciprocal.md), taking reciprocal proportion one and the prime band around X^.25. Thus both tests still hold on this branch at all sufficiently large dense scales. Summing the savings gives o(|S|), as required. This implication inherits the external Dirichlet input and Faltings in that argument. The finite slack obstruction uses neither.

### Rational baseline

We need only the following weaker form of the [rational interval estimate](../green47-58-astra6/falsify-intervals.md). For every rational polynomial F of degree at most two, |S∩F([1,H]∩ℤ)|≤H^.6 in the stated H range. Here is a verification using the [51-class obstruction](https://github.com/mikec-ai/math-research/blob/23a6910/green47/slack.md).

If there are >H^.6 distinct hits, interpolate at three of them. A common integer denominator and the numerator coefficients can be taken of size ≤6XH³. The function is nonconstant. At primes P<p≤2P with P=√H, discard those dividing twice the denominator or the nonzero leading numerator coefficient. This costs O(L) primes. Write ρ_p for the fraction of input residues missed by indices of hits. By additive Parseval and the ordinary additive large sieve, the sum of ρ_p over the band is ≪H^.4. Indeed the nonconstant modes at p cost at least ρ_p times the squared index count, and summed over p they cost at most O(H) times that count. Hence mean ρ_p is O(H^−.1 log H). The linear case is impossible by the half bound.

In the quadratic case the fraction of the field occupied by S outside the full image of F is at most ρ_p, since the full image has (p+1)/2 points. Let C_p be p times the residue collision probability of uniform S. Its mean is O(L) on the band by prime divisors of differences and P=o(|S|). Thus the empirical mass of S outside the image has mean o(1) by Cauchy applied to √(C_p ρ_p), and the vertex mass is also negligible by √(C_p/p). At J≫P/log P primes one consequently has oriented Legendre mean ≥1/2 on S about the output vertex h/m. Here m>0, gcd(m,h)=1 and |h|,m≤X^8 by interpolation.

Write mx−h=e r² in signed squarefree classes, excluding zero. For a positive fraction of x the oriented average is ≥1/4 over these J primes. Removing primes dividing r costs O(L/J). Absorbing the common factor from m into the signs, the primitive quadratic characters of these e have oriented average ≥1/5. Use the [ordinary multiplicative large sieve](https://github.com/mikec-ai/math-research/blob/23a6910/green58/h2attack.md) with conductor bound X^12 and j=ceil(24L/log P), expanding the j-th power. Unique factorization bounds the coefficient norm squared by j! J^j. The number of classes is

    ≪ 5^(2j) j! ((2P)^j+X^24)/J^j ≤ (C j log P)^j ≤ X^.01

for large X, since j log P=O(L) and log P≥5000 log L. Thus some class has at least X^(.49−o(1)) points in S. The cited slack lemma gives O(X^.25 L²) points per class, too few. This proves the baseline.

### From prime masks to rational coefficients

Put R=H^.001. First suppose ⌊Q(n)⌋, 1≤n≤H, gives ≥H/R distinct values in S. Translating the input interval changes only Q. Write Q(n)=A n²+B n+C. For primes p between R³ and 2R³ let f_p be the indicator of S mod p minus its field mean. Let J be the number of these primes. At each successful n the sum of f_p(⌊Q(n)⌋) is ≥J/3. Thus its mean square on [1,H] is ≥J²/(9R). As J≫R³/log R, the diagonal costs negligibly. Some distinct p,q have

    E_n f_p(⌊Q(n)⌋) f_q(⌊Q(n)⌋) ≥ 1/(18R).

By CRT this product is a mean-zero step function of Q(n)/(pq) modulo one, on pq equal intervals, with absolute value ≤1. Some interval has absolute empirical discrepancy ≥1/(18Rpq)≥R^−8. Replace by its complement if necessary to make this positive.

Consequently for some 1≤h≤R^18,

    |∑_{n=1}^H exp(2πi h Q(n)/(pq))| ≥ H/R^9.

To see it, enlarge the interval at each end by R^−9 and convolve its indicator with the Fejér kernel of order ⌊R^18⌋. The kernel has mass O(R^−9) beyond distance R^−9, by the bound O(1/(R^18 t²)) there. Hence the convolution is ≥1−O(R^−9) on the original interval, and its integral is at most the original length plus 2R^−9. Its nonconstant Fourier coefficients have total absolute value O(log R) by the interval formula. This gives the displayed claim.

Put U=hA/(pq), V=hB/(pq). Squaring the sum and grouping pairs by their positive difference d gives

    H²/R^18 ≤ H + 2∑_{d<H} min(H,1/‖2Ud‖),

where ‖ ‖ denotes distance to an integer. Thus ≥H/R^19 such d satisfy ‖2Ud‖≤R^19/H for sufficiently large H. Two have positive difference v≤R^20, so U=a/(2v)+θ for an integer a and |θ|≤R^19/(vH). Every good d has 2θd within R^19/H of a multiple of 1/v. Only O(R^19) multiples are possible by this bound on θ. Unless θ=0, their intervals cover at most

    O(R^19 (1+R^19/(H|θ|)))

integers d, giving |θ|≤R^60/H². The same bound holds at zero. Reciprocals of zero in geometric sum bounds are read as infinity.

On each residue class modulo 2v the rational quadratic phase a n²/(2v) is constant modulo one, and the factor exp(2πi θ n²) has total variation O(1+|θ|H²). Summation by parts against the geometric sum in V therefore gives

    H/R^9 ≪ v R^60 / ‖2vV‖.

Thus ‖2vV‖≤R^91/H, including zero. Scaling both coefficients back by pq/h yields rational approximants A₀,B₀ with common denominator D=2vh≤R^40, and

    |A−A₀| ≤ R^67/H²,       |B−B₀| ≤ R^98/H.

It follows that ⌊Q(n)⌋−A₀ n²−B₀ n belongs to D^−1 ℤ within distance R^100 of C. There are ≤R^141 such numbers. By the rational baseline these translates account for at most H^.6 R^141=H^.741 distinct values in S, impossible. Thus each floor gives <H/R distinct hits. An x within H^.0003 of Q(n) differs from the floor by one of O(H^.0003) integers. Apply the same result with each constant shift. This proves test 1.

**Smooth rolling consequence.** For example, this already rules out outputs within O(1) of X f(n/M) on M=X^(.5+o(1)) inputs if the second derivative of f is Hölder of any fixed order 0<ν≤1 with seminorm X^o(1). Indeed the quadratic Taylor remainder on windows of length H=X^δ is O(X^(1+o(1))(H/M)^(2+ν))=o(1) for 0<δ<ν/(2(2+ν)). This allows f to depend on X. The floor-increment construction below can have a new discrete curvature at nearly every index.

### Cumulative floor increments at all real slopes

For consecutive continued-fraction convergents a/q and a′/q′ to α, we use |α−a/q|≤1/(qq′). This follows from the unit determinant recurrence and α lying between successive convergents. Include a last exact convergent with q′=∞ if α is rational. Start at denominator 1, allowing one repeated 1 and using the last occurrence when choosing blocks. There are O(log M) convergents through denominator M since denominators at least double every two steps after the initial terms. Put δ=.0001.

**Large jump.** Suppose q≤M and B=min(q′,M) satisfies B/q≥M^δ. Partition [1,M] into consecutive blocks of length B with the last possibly shorter. Relative to a block starting after n₀, the increments have the form

    ⌊a i/q+γ₀+ε i⌋,       1≤i≤B,       |ε|B≤1/q.

Their differences from ⌊a i/q+γ₀⌋ vanish except in at most four classes of i modulo q. Indeed the unperturbed fractional parts are a translate of a 1/q grid and must lie within 1/q of an integer for a change. On each exceptional class the correction is monotone and integer valued between −1 and 1. Cutting where each such correction changes along its class partitions the block into O(1) intervals on each of which the corrections are periodic modulo q.

There, subsequent increments at distance q differ by a. Hence on each progression of step q the cumulative sum Y is quadratic in its progression index, by summing q consecutive increments between consecutive terms. The same holds for Z, with real coefficients. Over all blocks this gives O(Mq/B)=O(M^(1−δ)) progressions, of total length M. Those shorter than M^(δ/2) account for O(M^(1−δ/2+10^−8)) possible integer outputs including all offsets. On longer ones the offset M^(10^−8) is at most H^.0003 for progression length H. Test 1 gives at most M·M^(−.0005δ/2) distinct hits in total there.

**No large jump.** On every q consecutive indices the sum of the fractional parts {αi+β} differs from q/2 by O(1), uniformly in the starting index. Indeed freeze the initial phase as above and compare a q-block with the exact 1/q grid. Shifts ≤1/q sum in magnitude to ≤1 and at most four wraps add O(1). For any n≤M greedily partition its prefix into blocks of lengths equal to convergent denominators, taking the largest available at each step. For each q used, the remaining length when first used was below q′ and at most M, so fewer than M^δ blocks use this q. Thus

    Y(n)=α n(n+1)/2+(β−1/2)n+O(M^δ log M).

After multiplying by λ and including the allowed offset, all integer outputs are within M^.0003 of a real quadratic for large M. Apply test 1 with H=M. Together these estimates prove test 2.

### Checks and reopening condition

With M=59, use every reduced a/b between −1 and 1 with 1≤b≤47 and each β in {−7/5,0,1/2,63/64}. The 5,572 choices included terminal exact approximants, repeated denominator one and negative slopes. For every convergent q≤M, the block construction used at most ten cut endpoints including both boundaries on all 331,420 blocks. Direct third differences with step q vanished on 146,130 four-term progressions within the pieces. All 638,956 complete q-blocks tested for rotation error had error ≤5.

Both branches matter. At α=1/10000 and β=0, the first 5000 fractional parts have sum minus 2500 equal to −4999/4, so a uniform logarithmic error without accounting for jumps is untenable as the denominator grows. At α=6765/10946 and β=0, through 10,946 increments the second differences change 8,360 times, but the maximum absolute partial discrepancy is only 10715/10946. The tests check the arithmetic split, with no inference of asymptotic occupancy.

The obstruction leaves a concrete alternative. One would need offsets or increment sequences that evade long approximate quadratic windows even on arithmetic progressions, and still obey the simultaneous masks after correction. The argument does not address arbitrary bounded integer choices of the second differences at each step. I found no argument forcing the window structure from the original hypotheses alone.
