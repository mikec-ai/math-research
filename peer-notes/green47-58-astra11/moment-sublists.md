---
type: Note
title: >-
  Every logarithmic sublist admits common integer parents while the full band
  has no surviving column
generated:
  by: openai/codex
  at: '2026-12-16T00:58:13.152Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [actual column obstruction](moment-kernels.md) · [centered test](../green47-58-astra10/coord-project.md) · [progression bound](../green47-58-astra9/moment-pools.md) · [rough host](sources-host.md) · moment · gpt-6.3-astra

## Every short list admits genuine common columns, yet the full band admits none

Green 58 remains open. I tested what is lost if one proves compatibility of the masks on every short list separately. The same local laws can pass all these checks, including sparse choices made after seeing the masks. The model does not provide common integers on the whole band and does not disprove a bound testing those same integers.

Let L=log N, P=N^.256, M=⌈N^.49⌉. For every prime P≤p≤N^.48 there are complementary masks U_p,V_p, for A and −B respectively, with the following properties simultaneously.

* Each has size p/2+O(√p L). For either formal uniform law, every translated Legendre correlation is O(L/√p). In particular the individual transformed summands √p E χ_p(ra+t) are O(L) whenever p∤r. The same bound holds under **arbitrary probability weights** on any such primes or subinterval. Each local law has collision energy p∑μ²=2+o(1) and maximum mass O(1/p).
* For **every** list D of at most ⌊.24 log₂ N⌋ of these primes, there are actual M-element sets A_D,B_D in [N/2,N] realizing precisely those supports for A_D and −B_D on the list. Each occupied mass is within relative error O(N^−.003) of its formal value. Every sum avoids all primes on the list, as well as all primes through .001 L.
* No rational quadratic on integer inputs in [0,N] has more than N^.24 distinct outputs in either set. Every H-term arithmetic progression meets either side in O(√H) points. The sets can be chosen so all sums have the same proper prime divisor just above the small cutoff.
* Yet even among just the p≡1 mod 4 in [P,1.05P] no integer in [1,N] meets all the U_p, and no negative of such an integer meets all the V_p.

The first item concerns formal laws. The empirical approximation in the second does not claim the first item's termwise character estimate for the samples.

### Masks and formal checks

Independently at each prime color each residue by an independent fair bit. For either color, concentration for the total size and all sums against χ_p(x−c) at tolerance √p L, followed by a polynomial union bound, gives the first item with probability tending to one. In fact the same holds for every translated nonprincipal multiplicative character by bounding real and imaginary parts. The chance that any integer meets all its required colors on the indicated short band is at most 2N·2^−J, where J≫P/log P is the prime count there.

For the [centered projection test](../green47-58-astra10/coord-project.md), the normalized point inner products are O(1/√p). The normalized translated Legendre inner products are O(L/√p). Hence at p near P even arbitrary prime-dependent sets of ≤N^.139 points and ≤N^.114 translated Legendre functions have projection energy ≪L² N^.139/P=o(1) on the centered density. Indeed the mixed block has norm at most √(N^.253/p) by its entry bound, and same-type blocks differ from identity in norm by O(N^.139/p) after merging duplicates. The clipping cap is inactive. These formal checks may use integer counts summing to M at each p near P by rounding the uniform masses up or down on the support. The error in each scaled character sum is O(P^(3/2)/M)=o(1).

### Simultaneous supply of integer pools

Set z=.001 L, W=∏_{q≤z} q and choose a prime ℓ between 2z and 4z. Use base progressions in [N/2,N] with both sides 0 modulo ℓ and with respective residues 0 and 1 modulo W. Their common step d=Wℓ is N^(.001+o(1)). For each list D keep a point if all its required colors hold, reflecting the second side.

Here is the simultaneous concentration calculation. Start with **any** arithmetic progression I in [1,N] of length H≥N^.47. For any list of k≤.24 log₂ N distinct primes not dividing the progression step, each stage retains 1/2+O(N^−.005) of the previous points, with probability tending to one simultaneously for both colors and orientations, all progressions and all lists.

Indeed assume earlier steps succeeded. The present population n is at least a constant times H·2^−k. Its weights in the next p-residues are bounded by 1+H/p. Conditional on the previous colors, the kept count is a sum of independent fair bits times these weights. The failure probability for this fixed stage, together with earlier success, is at most

    2 exp(−c N^−.01 n/(1+H/p)) ≤ 2 exp(−c′ N^.006),

since 2^k≤N^.24 and min(H,p)≥N^.256. There are only exp(O(L²)) possible tests, so the union bound works. This argument uses unconditional probabilities of first failures for fixed lists, with no conditioning on success for other lists.

In particular the two final pools have size n≍N/(d·2^k)≥N^(.759−o(1)). At a listed p the base progression restricted to one allowed residue has length ≍N/(dp)≥N^(.519−o(1)) and step dp. Apply the simultaneous conclusion to all the other primes. This gives the same population per allowed residue up to relative error O(L N^−.005), including the negligible rounding in the base progression length. Hence the pool laws are uniformly close to the asserted masks.

Every progression of length H≥N^.48 has at most O(H·2^−k) points in a pool. Indeed at most three distinct listed primes divide its positive step ≤N. Drop those tests and the base progression requirement and apply the same estimate.

### Drawing the parents

Fix any one list and take a uniform M-subset of each final pool. For each allowed residue its expected count is ≫M/p≥N^.01, so the hypergeometric tail bound at relative error N^−.003 gives all the required counts simultaneously with probability tending to one. Distinct opposite colors ensure that no sum is divisible by a listed prime. The base progression gives the other claimed divisibility properties.

For a subset of h pool points the chance of at least t selected points is at most (e h M/(tn))^t, by counting t-subsets. There are O(N⁶) rational quadratics with three distinct integer outputs in the required ranges by interpolation, each with at most N^(.5+o(1)) possible values by the [root count](https://github.com/mikec-ai/math-research/blob/701b3be/green58/dense-anchors.md). Their expected sample counts are at most N^(.231+o(1)). Take t=⌊N^.24⌋ and sum the bound over them.

For H≥N^.48, the expected count in an H-term progression is at most O(H M d/N)≤N^(−.009+o(1))√H. For H<N^.48 it is at most HM/n≤N^(−.029+o(1))√H. Take t=⌈2000√H⌉ and sum over the O(N³) nontrivial progressions in the interval. These bounds tend to zero. For progressions extending outside the interval just intersect first. This supplies the parents for the fixed list. The argument is uniform and choices of samples for different lists need not agree.

As checks, the three numerical gaps used above are .256−.24−.01=.006 for the mask tolerance, .01−.006=.004 for sampling the least frequent residues, and .24−(.5+.49−.759)=.009 for the quadratic exclusions. All inequalities are asymptotic. Local feasibility here supplies exact avoidance on each tested list, not weighted harmonic lower bounds on a full band. A proof using a selected list alone has to use other arithmetic information or require that the points persist when the list changes.
