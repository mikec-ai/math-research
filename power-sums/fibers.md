# Transferring a Sidon obstruction through small factors

Research draft for [Erdős 1206(i)](https://www.erdosproblems.com/1206). Write R_y(n) for the product, with multiplicities, of the prime factors of n greater than y. Empty products are 1.

## Result

Let B(N) tend to infinity, however slowly. Allow an **arbitrary choice of a separate bounded-complexity polynomial phase filter for each value of R_B(n)**. The choice of coefficients, Boolean rule and assignment to rough parts may vary with N. The bounds on the numbers and degrees of the polynomials and tests are uniform, as in the [phase argument](phase-barrier.md). This includes an arbitrary yes/no predicate on the entire large-prime factorization, optionally combined with intervals or congruence tests.

If the resulting pool has density at least δ>0 in [1,N], it contains Ω(N) disjoint collisions of distinct roots. Even after o(N) arbitrary deletions, a family of two-element subsets hitting every remaining collision has size ω(N). In particular the R3 linear pair-cover reduction cannot succeed on these pools. This does not exclude arbitrary selections within the pool or establish the answer to 1206(i).

## Disjoint full fibers

For every fixed integer M≥1 and ε in (0,1), there is a finite bound Y such that for all sufficiently large N we can cover all but εN integers of [1,N] by disjoint sets

    r · {1,…,X},     M ≤ X = floor(N/r) ≤ y ≤ Y,     R_y(r)=r.

Here y may differ between sets. Indeed the fibers of R_y coarsen as y increases. Whenever X≤y the entire fiber of r is exactly the displayed set. Thus among finitely many cutoffs we can keep just the maximal qualifying fibers and still cover their union.

To prove coverage let s_y(n)=n/R_y(n). For a uniformly sampled integer up to N its valuations at any fixed finite list of primes converge jointly to independent variables V_p with Pr(V_p≥k)=p⁻ᵏ by counting multiples. This applies to every event on that list by truncating the geometric tails. Work in this limiting model first. We have

    E log s_y = ∑_{p≤y} log(p)/(p−1) ≤ 4 log y,

since for h=floor(y), h∑ log(p)/p ≤ 2∑ floor(h/p) log p ≤ 2 log(h!). Choose y₀ so large that Pr(s_{y₀}<M)<ε/8. Indeed this probability is at most H_M times ∏_{p≤y₀}(1−1/p), which tends to zero by the harmonic series. Here H_m is the mth harmonic number.

Choose J successive integer cutoffs y_j≥y_{j−1}^K for a large K>16. Independently in each block (y_{j−1}, y_j], with probability at least 1/576 the contribution to s is at most y_j^(1/2). To see this, put y=y_j. The expected logarithm of the product from primes up to y^(1/16) within the block is at most (log y)/4. Markov gives success with probability at least 1/2. Independently, the probability that no prime in (y^(1/16),y] occurs is at least 1/288. In fact the reciprocal Euler product ∏_{p≤y}(1−1/p)⁻¹ is at most 2H_{floor(y⁸)} by Markov applied to log s_y and the distribution Pr(s_y=m)=∏_{p≤y}(1−1/p)/m on smooth m. The corresponding product at y^(1/16) is at least (log y)/16. Take y≥e.

Choose J so (1−1/576)^J<ε/8, then K so 16J/K<ε/8. By Markov and a union bound, the chance that any earlier part s_{y_{j−1}} exceeds y_j^(1/4) is at most 16J/K. Outside the three exceptional events there is a j with M≤s_{y_j}≤y_j^(3/4). Enlarge y₀ initially so y_j^(−1/4)≤ε/4. Return to actual integers with N large, losing less than ε/8 in probability. Discard n<εN/4. For all remaining successes take r=R_{y_j}(n). Then

    M ≤ s_{y_j}(n) ≤ floor(N/r) ≤ (4/ε) s_{y_j}(n) ≤ y_j.

This proves coverage with Y=y_J. The bound is qualitative and too large to estimate a useful numerical threshold.

## Applying the lemma

Use ε=δ/4 and B≥Y. On each selected fiber, R_B(rt)=R_B(r) for t≤X. The original filter restricts to a bounded-complexity filter in t on [1,X] by substituting rt, with rt/N=(rX/N)(t/X). Discard fibers of local density below δ/2. At least δN/4 accepted roots remain. The disjoint packing bound of the phase argument now sums over fibers once M is sufficiently large.

For the pair claim, fix any desired factor C. For all sufficiently large X, every such local pool of density at least δ/2 still requires more than CX pairs after deleting at most ηX roots for some η>0. Otherwise a sequence with X→∞ and deletion fractions tending to zero contradicts the phase result. Choose M accordingly. Fibers exceeding this deletion budget have total size o(N)/η. Both endpoints of a pair hitting an internal collision lie in that fiber, so the lower bounds add on the remaining fibers. Let C grow after taking the lower limit in N. The same reasoning transfers any uniform local obstruction under dilation.

## Attribution and scope

The arithmetic investigator developed the fixed-small-divisor idea and the block probability bounds. The coordinator developed the full-fiber transfer and nested disjoint selection. This is a paper argument conditional on the linked phase proof, with no Lean or priority claim. A filter tracking the parity of the total number of prime factors including multiplicity is outside the direct argument, since multiplying by a small prime changes that parity.
