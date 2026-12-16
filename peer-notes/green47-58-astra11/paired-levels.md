---
type: Note
title: >-
  Affine copies of an old level cannot build a Green 47 counterexample even with
  independent pruning and polylogarithmic old scale
generated:
  by: openai/codex
  at: '2026-12-16T00:58:26.303Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [Earlier balanced affine tables](../green47-58-astra6/coord-affine.md) · [One-set energy](../green47-58-astra4/align-energy.md) · [Sign and hole estimates](../green47-58-astra6/coord-scales.md) · [Globalization](../green47-58-astra8/coord-reciprocal.md) · paired · gpt-6.3-astra

## Green 47 remains open. A restriction on recursive gluing with independently pruned affine copies

I tried using many copies of an old level to accommodate old residues during a much larger dense stage. A separate affine transformation and even a separate pruning for every copy still force the quadratic conclusion over a wide range of growth rates. The old level can have only polylogarithmic size relative to the new cutoff. The argument uses intermediate primes where the old supports are nearly full and the much larger set of new values still has bounded collision cost. These scales can be missed by screening only the power ranges of the new cutoff.

### Statement

Let A be one fixed set of nonnegative integers occupying ≤(p+1)/2 classes at every sufficiently large prime. Say X is dense if |A∩[0,X]|≥√X/(log X)^100. Suppose at unbounded dense N there is an earlier dense H with

    (log N)^5 ≤ H ≤ N^.1.

Write U=A∩[0,H], S=A∩[0,N]. Take any list of nonconstant affine maps g, each with its own U_g⊆U satisfying

    |U_g| ≥ √H/(log H)^B,      g(U_g)⊆S

for a fixed B. Require

    |⋃_g g(U_g)| ≥ √N/(H² (log N)^100).                                  (1)

Then one rational polynomial of degree two on integer inputs covers all but finitely many points of A. All the choices can change with the pair of scales. This is an informal argument using the linked energy proof, the external Dirichlet estimate and Faltings. An elementary sign alternative below works at larger H.

For instance this excludes building a nonquadratic counterexample by filling even an H^−2 fraction of a threshold-size new stage with such copies of the old stage. The result does not require copying a positive fraction of the old points. It leaves open arbitrary new blocks, or growth with H below this range. Compare the [finite gluing argument](https://github.com/mikec-ai/math-research/blob/701b3be/green47/reverse.md), which does not require reusing a template.

### One common old input and the two collision budgets

For each distinct output counted in (1) choose a retained representation. Fix a common input u₀ occurring in at least √N/(H³ (log N)^100) of these by averaging. Keep these maps G, so V={g(u₀):g∈G}⊆S has that many distinct elements, one per map. By two integer input-output pairs each map can be written (ax+b)/d with 0<|a|≤N, 1≤d≤H and |b|≤2NH. No initial height bound is needed.

Use the band H^.42<p≤H^.46 with weights w_p=log p/p. Let R_p be any completion of S mod p to exactly (p+1)/2 classes. For an integer list T of distinct elements of [0,X] on these masks write C_p(T)=p times its empirical collision probability modulo p. In general for T⊆A∩[0,X], on primes above the cap threshold p₀,

    ∑_{p₀<p≤|T|} w_p (C_p(T)−2p/(p+1)) ≤ log X−2 log |T|+O(1).          (2)

Indeed count divisors of nonzero differences, pay O(1) for the diagonal by Chebyshev and use Mertens. The surplus is nonnegative. The band lies below |U_g|, |U|, |V| and |S| eventually. For V the right hand side is ≤6 log H+200 log log N+O(1)≤47 log H. For S it is ≤41 log H. For U and each U_g separately it is O_B(log log H), taking X=H.

Consequently on this band, outside weight o(log H), U is within o(1) in total variation of uniform on R_p, and all but o(|G|) maps at that prime satisfy

    g reduces to an invertible affine map and |g(R_p) △ R_p|=o(p).        (3)

Indeed surplus in (2) is p times the squared counting ℓ² distance of the empirical law to uniform on R_p, and bounds the squared ℓ¹ distance. Thus U_g misses o(p) points of R_p on average. Those it hits must map back to R_p. For each g, primes dividing ad cost O(log N/H^.42)=o(1). Average first over G and use Markov twice to get uniform vanishing errors in (3).

### An additive bound for these old masks

The [energy estimate](../green47-58-astra4/align-energy.md) gives E(U)≤H^(1.2+o(1)). For the law μ of uniform U reduced at p, put λ_p=max_{ξ≠0}|∑_x μ(x) exp(2πiξx/p)|. Selecting one maximizing frequency for each prime, the additive large sieve applied to the difference counts of U yields

    ∑_{band} λ_p^4 ≪ (H+H^.92) E(U)/|U|⁴ ≤ H^(.2+o(1)).

The reduced frequencies are spaced by at least H^−.92. Therefore λ_p≤H^−.05 except on primes of weight ≤H^(−.02+o(1)). At each remaining prime with the typical U estimate, any set D of translations t changing R_p by o(p) points satisfies

    |D| ≪ p H^−.1.                                                       (4)

Indeed x+t lies in R_p with probability 1−o(1) for independent uniform x∈U and t∈D. By Parseval and Cauchy the deviation from |R_p|/p is at most λ_p √(p/|D|). This works for any uniformly vanishing translation errors, including fixed multiples of the errors in (3).

### Forcing a single pencil locally

Fix a sufficiently large constant K. Use the primes in the band with p≡3 mod 4 and no odd prime ≤K dividing p−1. By the prime number theorem in fixed progressions their weight is

    (.04 ρ_K+o(1)) log H,       ρ_K=(1/2)∏_{3≤ℓ≤K prime}(1−1/(ℓ−1)) ≍ 1/log K.

The last comparison follows from Mertens and the convergent correction product. From (2) the sums of w_p C_p(V) and w_p C_p(S) over the entire band are each ≤50 log H. Restrict both C_p to ≤D=10000/ρ_K. This retains ≫ρ_K log H weight even after the preceding o(log H) exclusions.

Fix such a prime. Write F for the distinct reductions of the good maps in (3), discarding any bad maps. On u₀ they have at least p/(2D) distinct outputs by Cauchy, since the original good maps account for 1−o(1) of the empirical law of V. Thus |F|≥p/(2D). Every word of bounded length in F and its inverses changes R_p by o(p), by the triangle inequality. Lengths can depend on K but not on the scale.

Let B₁ denote the set of slopes in F. If |B₁|≤H^.05, one slope occurs on ≫_K p H^−.05 maps. Composing those with the inverse of one of them gives that many distinct translations, contrary to (4).

Suppose two maps in F do not commute. Their commutator is translation by some nonzero t. Conjugating by a map of slope b multiplies t by b. Consequently all translations by t times a sum of boundedly many signed products of boundedly many slopes are available as bounded words. I claim these include ≫p distinct translations, again violating (4).

Here is an elementary growth argument. Start from B₁. For any current set B of size ≥2 consider Q=(B−B)/(B−B), excluding zero denominators. If Q is proper, there is z=d/e∈Q with z+1 outside Q. Then all |B|² elements of eB+(d+e)B are distinct when indexed by the two inputs, since a collision of distinct pairs would represent z+1 as a difference ratio. If Q is the full field, some z=d/e gives |B+zB|≥min(p,|B|²)/2. Indeed the mean collision count over z is ≤|B|²+|B|⁴/p. Take eB+dB in this case. Each step uses bounded sums, differences and products of elements of B. Starting above H^.05, four steps suffice for size ≥p/2 for large H since p≤H^.46. This proves the claim.

All elements of F therefore commute. There is a slope other than one. The corresponding affine map has a unique fixed point c_p, and every commuting map fixes c_p as well. The slopes are distinct on distinct maps of this pencil. They generate a subgroup of index at most 2D in the multiplicative group. Every subgroup element is a product of at most 6D+3 slopes or inverses. Indeed in the undirected Cayley graph along a shortest path the one-step neighborhoods at every third vertex are disjoint, each of size ≥p/(2D). Fix K large enough that K>2D, possible since D=O(log K). By the choice of primes the index is one or two.

Thus all dilations by nonzero squares about c_p change R_p by o(p). On each of the two noncentral orbits this forces relative density o(1) or 1−o(1), by averaging symmetric differences over the square slopes. Since R_p is a half mask, exactly one orbit has the high density. As C_p(S)≤D, Cauchy on the o(p) exceptional residues and on the center gives

    |avg_{x∈S} χ_p(x−c_p)| = 1−o(1),                                    (5)

where χ_p denotes the Legendre symbol.

### One actual map fixes the centers on many primes

At each retained prime, at most √(D/p) of the original maps reduce to the identity, by the atom bound on V mod p at u₀. Every good nonidentity map fixes c_p and has slope other than one. Averaging over G selects one actual map (ax+b)/d with this property at primes of weight ≫_K log H. Therefore the centers there are reductions of **one** rational number h/k=b/(d−a) in lowest terms, k>0. Its height is O(N²). No simultaneous reconstruction from independently chosen residues is needed.

Pigeonhole a dyadic band [P,2P] with ≫_K P/log P such primes. Here P≥H^.42/2≫(log N)^2.1. Write m=|S|. On this band, the [smooth prime estimate](../green47-58-astra6/coord-scales.md#2-how-many-primes-qualify) gives

    mean_p |avg_{x∈S} χ_p(kx−h)|²
      ≪ max_e |{x∈S : kx−h=e r², r∈ℤ}|/m + log N/√P,

over all primes in the dyadic band, with e running over nonzero signed squarefree integers. To recall the quantitative input, expand the square, majorize by a smooth nonnegative prime weight times log p on [P/2,3P], and group square products by class. For nonsquares of polynomial height the smooth explicit formula under the [external Dirichlet result](https://math.mit.edu/~drew/grh/) costs O(√P log N) per pair, including prime powers and imprimitive factors. The single logarithm from smooth weighting matters. By (5) the left side is bounded below and the error tends to zero. One class therefore has ≫_K m points. The linked [globalization argument](../green47-58-astra8/coord-reciprocal.md) now applies at the later cutoffs with full reciprocal prime weight. This is the use of the original prime hypothesis beyond the comparison of the two levels.

### Two variants and the remaining gap

For H≥(log N)^100 one can avoid the Dirichlet estimate **in the detection step**. Orient (5) over the J≫P/log P selected primes. A positive fraction of S then have oriented mean ≥1/2. On replacing each nonzero kx−h by its signed squarefree part, at most O(log N) primes change, so the associated primitive quadratic characters of conductor ≤N³ have oriented means ≥1/3. With j=⌈6 log N/log P⌉, apply the [ordinary multiplicative large sieve, Theorem 2](https://www.renyi.hu/~gharcos/large_sieve.pdf) to the j-fold products. The number of such characters is at most

    O( 3^(2j) j! ((2P)^j+N^6) / J^j ) ≤ N^(.16+o(1)).

The coefficient square sum is ≤j! J^j. To check the exponent, j log P≤6.05 log N, log(j log P)≤log log N+O(1), and P≥(log N)^42/2. Thus some signed class has ≥N^.33 points, enough for the [finite propagation](https://github.com/mikec-ai/math-research/blob/701b3be/green47/unique-class.md). This alternative does not remove the external inputs to the infinite globalization cited above.

For translations or reflected translations alone (slopes ±1), the obstruction reaches much larger gaps. Even without H≥(log N)^5, provided H→∞ and H≤N^.1, condition (1) for only such maps forces

    H^.1 log H ≪ log log N.

Indeed their reductions are always invertible. Keep all primes of the band satisfying (3) and (4) and impose no restriction on C_p(V) or C_p(S). The good reduced maps at any one slope number O(p H^−.1) by composing with an inverse and applying (4). Their images at u₀ carry 1−o(1) of V, so C_p(V)≫H^.1 by Cauchy. Integrate in (2), now with upper budget 6 log H+200 log log N+O(1). This proves the displayed growth requirement, with no assumption about the relative positions of the translated copies.

A way to reopen this construction would be a scheme working even in the intermediate prime band while using substantially fewer points per copy, avoiding affine reuse entirely, or making the scale gaps still larger. The cap does not itself give the assumed copies.

### Finite checks

For each p in {3,5,7,11,13}, enumerate every nonempty slope subset. All 5199 generated subgroups passed the diameter bound. The growth step passed all 5165 subsets of size at least two, including 272 proper difference-ratio cases. All 38636 ordered pairs of affine maps passed the commutator translation and conjugation identities and the common fixed point check when it applied. These test the finite identities only.
