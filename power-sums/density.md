# Smooth multiplier obstruction for Erdős 1206(i)

Status: reduction, not resolution. F(x) denotes the maximum size among roots 1,…,⌊x⌋ whose cubes have distinct unordered pair sums including repetitions.

## Exact limiting formula for restricted obstructions

For a finite prime set P, write ρ=∏_{p∈P}(1−1/p), and enumerate the P-smooth integers as m₁=1<m₂<…. Let F_P(t) be the maximum among just the P-smooth roots ≤t. Consider forbidding any collision of distinct unordered pairs whose four roots, after division by their common gcd, are P-smooth. The maximum G_P(N) obeys

    G_P(N)=∑_{r≤N, gcd(r,∏P)=1} F_P(N/r),
    lim G_P(N)/N = λ(P) = ρ ∫₁^∞ F_P(t) dt/t²
                          = ρ ∑ᵢ [F_P(mᵢ)−F_P(mᵢ−1)] / mᵢ.

Indeed each positive root factors uniquely as r m with P-free r and P-smooth m. The restricted collisions are precisely those whose roots all have equal r. Within each class scale by r and use homogeneity. Thus the classes optimize independently. Each jump in F_P is either 0 or 1, and its contribution to G_P(N)/N converges to ρ/mᵢ when nonzero. The dominating reciprocal series sums to 1/ρ, justifying the limit. For P empty the value is one.

In particular limsup F(N)/N ≤ λ(P), and λ decreases by inclusion of prime sets. For fixed P it is computable to arbitrary precision: the unprocessed tail after mᵢ is at most 1−ρ∑_{j≤i}1/mⱼ. Any proof that λ approaches zero disproves both parts of 1206.

## No loss for the stronger disproof target

Take P all primes ≤Y. Then λ(P)→0 if and only if F(N)=o(N).

Only the reverse needs work. For t≤Y^u bound F_P(t)≤F(t). If F(t)=o(t), for each fixed u≥1 the normalized integral up to Y^u tends to zero because ρ log Y≤1 (the reciprocal sum of smooth integers contains the harmonic sum through Y). The tail bounded using all smooth roots contributes at most

    ρ ∑ₘ 1/max(m,Y^u) = E[min(1,m/Y^u)],

where m is P-smooth with probability ρ/m. As E[log m]=∑_{p≤Y} log p/(p−1)=O(log Y), the tail is at most Y^(−u/2)+O(1/u) by Markov. For the elementary estimate let n=⌊Y⌋. Then n∑_{p≤n}(log p)/p ≤ 2∑_{p≤n}⌊n/p⌋log p ≤ 2 log(n!) ≤ 2n log n. Consequently E log m ≤4 log Y. Send u to infinity.

This argument addresses limit zero. The literal negation of the listed question only requires liminf zero. A positive value of inf λ(P) is not itself a solution. The bottleneck is proving that almost all reciprocal weight consists of zero jumps, not merely exhibiting a divergent series of collisions. A jump depends on the optimal cardinality, not membership in a fixed optimal set.

## Finite control

Use P={2,3,5}, hence ρ=4/15. The 67 smooth roots through 500 give 39 pair-of-pair collisions. A minimum deletion set increases size at exactly the following heights:

    12,24,36,48,72,96,144,192,240,300,324,384,480.

For each height h contributing a deletion, each P-free r≤N/h contributes one mandatory deletion cumulatively in its own class. Counting r by inclusion-exclusion yields

    F(N) ≤ (1−(4/15)∑ₕ 1/h)N + O(1) = (913591/972000)N + O(1).

Replay with density-exact.py, which computes minimum deletions by exact cover recursion. Each bit stands for one collision. Select any active collision. A deletion set must contain one of its roots, and choosing an incident-bit mask contained in another such mask cannot improve the optimum. Branch on all maximal masks. Adding one collision increases the cover number by at most one, so the output includes each jump. This is a control for the method, with no novelty or optimality claim for the bound.
