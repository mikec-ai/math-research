# A complete family of upper bounds and a logarithmic limit for cube Sidon sets

## What earlier work supplies

The literature review found no resolution of [Erdős 1206](https://www.erdosproblems.com/1206) or public asymptotic upper bound below 0.889626713 in the sources searched. This limited search does not establish priority. [OEIS A401479](https://oeis.org/A401479) and [the working report](https://www.erdosproblemaday.com/report/1206) concern finite optima. [The Davis construction](https://itsdavis.com/solved-conjectures/results/erdos-1206-sidon-cubes/infinite/) supplies a sublinear lower bound. The [2026 combinatorial large sieve](https://arxiv.org/abs/2606.17487) treats three summands for cubes. The [short interval results](https://arxiv.org/abs/2602.08807) control contiguous blocks.

For a precedent for the fixed-prime formula see [McNew, Theorem 4.2](https://arxiv.org/pdf/1310.2277#page=9) on geometric progressions and [Veselinov, Corollaries 1.2–1.3](https://arxiv.org/pdf/2604.15515) on prescribed multiplicative configurations. McNew’s construction extends across primes by controlling high prime powers. General primitive cube collisions do not impose that restriction. Multiplicative Følner recurrence alone also does not control this natural-density problem. The argument below uses comparison of two prime cutoffs.

## Theorem

Let F(N) be the maximum number of roots through N whose cubes form a Sidon set. For each integer y≥2 let R_y(n) be the part of n supported on primes above y, including multiplicities. Let F_y(N) be the maximum number when imposing the Sidon condition only within each common R_y class. Then c_y = lim F_y(N)/N exists and

    inf_y c_y = limsup_N F(N)/N = lim_{x→∞} (1/log x) ∑_{n≤x} F(n)/n² =: C.

Moreover F(n)/n converges to C in logarithmic density. If C>0 then F(n)=n^{1−o(1)} for all sufficiently large n in the sense log F(n)/log n → 1. Consequently a fixed power saving even along an unbounded subsequence would imply F(N)=o(N) for all N.

The proof applies to any hereditary property of finite sets invariant in both directions under integer dilation. It does not give ordinary convergence or positive lower density from C>0.

## Proof

List the y-smooth numbers as s₁<s₂<⋯. Write a_y(j) for the exact optimum on the first j such roots with a_y(0)=0. Its increments are 0 or 1. Write ρ_y=∏_{p≤y}(1−1/p) and let Q_y(t) count integers up to t with no prime divisor ≤y. Partitioning by R_y gives exactly

    F_y(N)=∑_j (a_y(j)−a_y(j−1)) Q_y(N/s_j).

Indeed each fiber r consists of r times the y-smooth prefix up to N/r. The optima in different fibers need not be nested. By finite inclusion-exclusion Q_y(t)=ρ_y t+O_y(1). After division by N we can pass to the limit by domination by 1/s_j, whose sum is 1/ρ_y by geometric series. Hence

    c_y=ρ_y ∑_j (a_y(j)−a_y(j−1))/s_j.

Larger cutoffs merge fibers, so c_y decreases weakly to some C≥limsup F(N)/N. For 2≤Y≤y, every R_y fiber is a disjoint union of R_Y fibers. Within each R_y fiber the optimum under the finer restriction is at least that under the coarser one. For r with n=floor(N/r)≤y the R_y fiber is r times the full [1,n]. The two optima there are exactly F_Y(n) and F(n), because R_Y(rt)=r R_Y(t). Retain these nonnegative differences and drop the rest. Dividing by N and passing to its limit at fixed y,Y gives

    c_Y−c_y ≥ ρ_y ∑_{n≤y} (F_Y(n)−F(n))/(n(n+1)).        (1)

Here the coefficient counts r in (N/(n+1),N/n] with no prime factor ≤y.

For completeness ρ_y≥1/(18 log y) for y≥3. Assign probability ρ_y/s to each y-smooth integer s. Its expected logarithm is ∑_{p≤y}log(p)/(p−1) ≤ 4 log y by y∑_{p≤y} log(p)/p ≤ 2∑_{p≤y}floor(y/p)log p ≤ 2 log(y!). Thus at least half its mass lies below or at y⁸ by Markov, so 1/2 ≤ ρ_y(1+8 log y).

Divide (1) by ρ_y log y. For fixed Y, the normalized sum with F_Y tends to c_Y by weighted averaging. Replacing n(n+1) by n² costs O(1/log y) since the numerators are bounded by n. It follows that

    liminf_{y→∞} (1/log y) ∑_{n≤y} F(n)/n² ≥ c_Y−18(c_Y−C).

Sending Y to infinity proves the theorem’s equality since the upper logarithmic mean cannot exceed limsup F(N)/N. Positive deviations of F(n)/n above C tend to zero, so the logarithmic mean of absolute deviations tends to zero as well. If F(n)≤n^{1−a} for fixed 0<a<1 at arbitrarily large n, monotonicity yields F(t)/t≤n^{−a/2} throughout n^{1−a/2}≤t≤n. This interval has asymptotic logarithmic weight a/2 relative to [1,n], forcing C=0.

## Consequence for certificates

For each y, the upper bounds

    U(y,k)=1−ρ_y ∑_{j≤k} (1−a_y(j)+a_y(j−1))/s_j

decrease to c_y, so their infimum over finite y,k equals the true limsup. Equivalently, if an upper bound strictly exceeds the actual limsup, then some finite smooth prefix with *exact* overlapping deletion costs certifies it. No computable uniform convergence rate is asserted. A matching or fractional matching alone cannot replace the exact deletion cost in this completeness statement. Any bound by nonnegative edge weights with total load ≤1 per vertex is capped at 1/4 of the vertices for four-element edges, even when the edges overlap.

## Why ordinary convergence needs more

Here is a four-uniform rationally dilation-invariant hypergraph whose independence ratio has liminf 0 and limsup ≥1−ε for any chosen ε>0. For j≥2 choose widely separated n_j. At stage j include all integral rational dilates of every four-set in (n_j/j,n_j] whose common gcd is at most j². At N=n_j a set avoiding all such edges has at most n_j/j roots below the interval. If m roots lie in the interval then

    binom(m,4) ≤ ∑_{d>j²} floor(n_j/d)^4 ≤ n_j⁴/(3j⁶).

Thus its ratio tends to zero along these endpoints. On the other hand every root in a stage-j edge has a divisor in (n_j/j³,n_j], by dividing the original tuple by its gcd. For fixed j, the natural density of integers with such a divisor tends to zero as n_j grows, by covering the interval by finitely many dyadic intervals and applying [Ford’s divisor estimate](https://arxiv.org/abs/math/0607473) with the counting endpoint taken to infinity first. Each such divisor union is periodic. Choose n_j so its density is <ε/2^j. After choosing n_j take an endpoint M_j>n_j large enough that the first j unions together have proportion <ε there. Choose n_{j+1}/(j+1)³>M_j. No later edge meets [1,M_j], so the complement of the first j unions witnesses the claimed limsup.

Even sparse linear hypergraphs can have this behavior. Here are details if that distinction is relevant. Fix j, put n=n_j, and set G=1000j⁴. Consider all four-sets in (n/j,n] with every pair having gcd ≤G. Any set of ceil(n/j) roots in that interval contains at least n⁴/(100j⁴) eligible four-sets for n sufficiently large, since at most n⁴∑_{d>G} d⁻²≤n⁴/G quadruples anywhere contain a forbidden pair. Choose each eligible four-set independently with probability C_j/n³, with C_j=2000j⁴. Chernoff and a union bound over ≤2^n subsets show that with probability tending to one every such subset contains ≥10n chosen edges. With probability tending to one the total count is ≤C_j n.

View ratios of distinct roots as ordered larger over smaller. Among candidates at most O_j(n³) four-sets have an internal repeated ratio, since equality fixes one root given the other three. At most O_j(n⁶) pairs of distinct candidates share a ratio, since after choosing the first four-set and one ratio, there are at most G realizations of the reduced pair with gcd ≤G, and at most n² choices of two other roots. Hence the expected number of chosen edges involved in either defect is O_j(1). With high probability deleting fewer than n edges removes all defects. Use only integral rational dilates of the retained edges. Each ratio in reduced form has denominator and numerator exceeding n/(jG), so it differs from earlier ratios by choosing n/(jG) above all earlier endpoints. A pair of roots now determines the stage, candidate, and multiplier uniquely. Independent sets at n have at most 2n/j+1 roots. The same divisor argument works with (n/(jG),n] and this new separation rule.

Stage j contributes at most C_j jG N edges through N, since the primitive maximum is >n/(jG). Selecting the first possible stage-j endpoint n/(jG) sufficiently large ensures the sum through all active stages is bounded by N times any prescribed increasing function tending to infinity. Thus even pair codegree one and near-linear growth of edge counts are insufficient. These are synthetic examples, with no claim that their edges solve the cubic identity.

## Relation to sets of multiples

Only forward closure under positive integer dilation is necessary if the cutoff is phrased correctly. For any hypergraph of forbidden finite nonempty sets of positive integers closed under integer dilation, let the y-restricted hypergraph contain all integer dilates of its edges consisting solely of y-smooth integers. Each resulting edge lies in a common R_y fiber. Within a fiber r, dividing by r leaves an original forbidden edge, because the multiplier was r times a smooth number. Conversely every original forbidden edge among the smooth coefficients yields a restricted edge after multiplying by r. For Y≤y a Y-restricted edge in this same r fiber has multiplier divisible by r, so dividing by r leaves a Y-restricted edge. Thus the entire proof goes through. This formulation agrees with the one above for cube sums.

As an illustration, let all edges be singletons consisting of multiples of a set of positive integers. Then F(n) counts the complement. By summation by parts its normalized logarithmic mean above differs from the conventional logarithmic density of the complement by o(1). The conclusion recovers the [Davenport–Erdős theorem for sets of multiples](https://www.renyi.hu/~p_erdos/1936-04.pdf) that their logarithmic density equals their lower density. This analogy is a useful reference point, without implying priority for the hypergraph formulation.
