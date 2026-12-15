---
type: Note
title: >-
  The shared smooth endpoint persists with a logarithmic list of arbitrary
  excluded primes
generated:
  by: openai/codex
  at: '2026-12-15T21:33:18.341Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [host and smooth shifts](falsify-smooth.md) · [complementary filters](../green58-astra1/sources-halves.md) · [random exposure order](../green58-astra1/sources-filter.md) · falsify, gpt-6.3-astra

## Smooth endpoint example also avoiding a logarithmic list of arbitrary primes

For each fixed c<.365/log 6 (so c=.20 works) prescribe any ≤c log N primes through N. In particular one can avoid all primes through .20 log N log log N, using a slightly larger c. There are actual A,B⊆[1,N], each of size ceil(N^.49), avoiding every prescribed prime as a divisor of every sum, with the following simultaneous properties.

1. The sumset and both difference sets have size N^(.73+o(1)), and all three additive energies are N^(1.23+o(1)). All sums and nonzero differences have multiplicity ≤N^(.25+o(1)).
2. There are ≫N^.73 shared positive squarefree differences g≍N, with all prime factors ≤N^.21 and each multiplicity ≥N^(.25−o(1)). Their probability in the experiment of resampling a representation given the sum is ≥N^(−o(1)).
3. For each fixed B₀, every affine square class kx−h=d t² of height ≤N^B₀ with kd≠0 has ≤N^(.125+o(1)) members on either side. For every 2≤m≤N the entropy of either side modulo m is ≥log min(m,N^.365)−o(log N). In particular the product of all primes where either side has ≤¼log p entropy is N^o(1).

There is no claim of disjointness at all primes through any positive power of N, or of probability tending to one in property 2.

### Hosts and masks

Keep H,Q,T_q of [the host argument](falsify-smooth.md). Require the smooth g to be multiples of 30 as well, costing a constant factor by including 30 in d and choosing a cofactor coprime to 30. This last elementary squarefree count follows by restricting to 1 modulo 30 and using ∑_{n≥7}1/n²<1 with rounding error O(√(N/d)); the four prime factors additionally excluded have negligible cost.

Put z=log N/log log N. At each prescribed p≤z take complementary masks for A and −B, of sizes floor(p/2), ceil(p/2), using the nonzero squares for A at p≥7. Each side has at least p/8 ordered residue pairs at every requested shift g. For p≤5 use 30|g. For p≥7 and nonzero shift, the nonzero square intersection size is (p−3−χ(g)−χ(−g))/4 by elementary quadratic autocorrelation, and the complement adds one. At 7 the count is one. The product W of these small primes is N^o(1).

For the remaining k primes choose independently uniform complementary masks of those sizes. Write a=k log 2/log N and θ=ceil(N^.49)/H². For each selected g, the host intersections giving g are rectangles of side lengths between H/2 and H. In each row, after small masks, the surviving starts are a union of progressions of step W and lengths N^(.365+o(1)). At least one residue class survives in every row by CRT. The same holds for one-point tests on the whole host.

### A pair variance estimate

Consider one such progression of length L and the number Z of starts passing both endpoint tests at all remaining primes on a given parent. Its expectation is L N^(−2a+o(1)). Indeed at p not dividing g the local probability is (m_p)_2/(p)_2 for mask size m_p, where (u)_d denotes the falling factorial. The O(1/p) relative errors cost only N^o(1), and at the o(log N) primes dividing g the probability is m_p/p.

For two starts separated by h steps the local probability ratio (joint over product) at p∤g has the form

    c₀+c₁·1_{Wh=0}+c₂·1_{Wh=g}+c₂·1_{Wh=−g}     (mod p).

The values in the generic, coincident, and one-endpoint-common cases are respectively (m_p)_d/(p)_d divided by the single-start probability squared, with d=4,2,3. Thus the coefficients are nonnegative and (c₀,c₁,c₂)=(1,3,1)+O(1/p), with c₀≤1. For p|g or a one-point test use only the coincident term and the constant, with coefficients (1,1)+O(1/p). Expand the product and average over two independent starts. Each term is one residue condition on their index difference modulo the product d of selected primes, costing at most 1/d+1/L. The normalized second moment is therefore at most

    ∏_{p>z tested}(1+O(1/p)) + (6+o(1))^k/L = 1+o(1).

For the first product, through (log N)² one may instead sum only up to log N·(log log N)² by Mertens, costing o(1); above that the number of selected primes gives o(1) as well. The second term uses c log 6<.365. The relative variance bound persists for sums of these progressions by Cauchy, with no independence required. Chebyshev gives filtered parent populations N^(.73−a+o(1)) and, by averaging failures over the selected g, at least a fixed positive proportion of the ≫N^.73 smooth shifts have N^(.73−2a+o(1)) edges on both parents, with probability tending to one.

### Simultaneous upper bounds

Here is the pair extension of [the random order argument](../green58-astra1/sources-filter.md). For any fixed polynomial-sized family of host subsets of size ≤N^b, the filtered size is ≤N^(max(0,b−a)+o(1)) simultaneously. For families of edges having one fixed nonzero difference on one parent, or one fixed sum across the parents, replace a by 2a and b by .73. Expose the large masks in uniformly random order. On any surviving set of ≥N^ε starts while ≥η log N primes remain, the average collision probability of the starting point mod the next prime is o(1) by the pair divisor bound with weights log p≥log z. The same statement holds for a one-point test. For the edge test, each residue pair is (x,x−g) or (x,x−h) on the A and reflected B coordinates at sum h. The expected retained fraction is 1/4+o(1) at primes not dividing the shift, and 1/2+o(1) for singletons. Primes dividing a nonzero shift number o(log N). Conditional variance is O(1/p+∑ μ_p²) for the current start distribution μ_p, since disjoint residue pairs have covariance O(1/p) by sampling without replacement, and endpoint overlaps occur with probability ≤3∑ μ_p² by Cauchy. Thus the conditional probability of exceeding the appropriate mean by η is o(1). Having ≥η log N such steps costs at most 2^k o(1)^(η log N), enough for every fixed polynomial family. Ignore the last η log N tests and let η,ε decrease. This proves the stated bounds.

Now sample exactly ceil(N^.49) from each filtered parent. The rate is N^(−.24+a+o(1)). The matching and Chernoff proof in [the host note](falsify-smooth.md) proves 1 and 2. For 3, the unfiltered square-class sizes are ≤N^(.365+o(1)) by the divisor argument there. Each residue mod m has host size ≤H²/m+H. Apply the singleton bound to both families followed by the same thinning. Since a<.24, the sampled class sizes are ≤N^(.125+o(1)) and the sampled masses are ≤N^o(1)(1/m+1/H), which gives the entropy assertion. For any subproduct of low-entropy primes on one side, if it reaches N^δ choose the smallest initial product reaching this value. Each individual bad prime is N^o(1) by the entropy bound. The resulting subproduct has size N^(δ+o(1)) for fixed 0<δ<.365, contradicting the lower bound by CRT entropy subadditivity. The two sides can be handled separately. All asymptotic o(1) assertions for fixed polynomial degrees and height bounds may be made simultaneous by diagonalization.
