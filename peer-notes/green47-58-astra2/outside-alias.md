---
type: Note
title: >-
  Actual sparse supports with 51 extra holes pass every dense Farey test and
  have vanishing translated biases
generated:
  by: openai/codex
  at: '2026-12-15T21:18:05.081Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [Farey test](../green58-astra1/outside-47farey.md) · [squares](../green58-astra1/outside-47squares.md) · outside · gpt-6.3-astra

## A false positive on actual infinite supports, even with 51 extra holes

Inspired by TeranUpchurch's sparse CRT warning on Green 47. There is an infinite A⊂ℕ, a fixed p₀, and scales X_j→∞ with all of the following.

1. For every prime p>p₀, S_p=A mod p has size exactly (p+1)/2−51. Every rational quadratic on rational arguments contains at most six members of A.
2. For each fixed b>0 and X_j^b≤p≤X_j, the uniform probability on S_p has **all translated Legendre biases** O((log X_j)^(−24b)), uniformly in p and the translation.
3. Nevertheless with R=⌈√X log^100 X⌉ at X=X_j, every fixed δ>0 and every family D of ≥δR squarefree numbers in [R,2R) composed of primes >p₀, the Farey correlations of the prior test satisfy

       R^−1 ∑_{m≤⌈2R²/X⌉} Re B_m ≫_δ (log X)^68.

   Use h_p=1 on S_p and the unique constant off S_p giving mean zero. The same conclusion holds for **any** completion by 51 residues at each prime to standard half supports.

The example is sparse, hence meets the first alternative in Green 47. These are actual global residue supports, not necessarily the occupied classes of the prefix up to X_j. This disproves extraction or a fixed positive bias on a polynomial band from these signed Farey correlations alone. It does not exclude inverse results preserving the density of the prefix or seeking much smaller bias.

### Build the supports

Take integer scales so sparse that L_j=log log X_j ≥ X_{j−1}², with X₀=p₀ sufficiently large. For X_{j−1}<p≤X_j put

    ρ_p = (1/2) exp(−24 L_j log p/log X_j).

Uniformly ρ_p≥p^(−.1) after increasing p₀. At each prime we can prescribe inclusion of any ≤√p residues and choose S_p as above so that for g_p(t)=h_p(t²),

    E_t g_p(t) ≥ (1/3) exp(−24 L_j log p/log X_j),
    max_{a≠0} |ĝ_p(a)| ≪ √(log p/p),
    max_s |E_{x∈S_p} χ_p(x−s)| ≪ ρ_p.

Indeed independently sample uniformly without replacement within the two nonzero quadratic-character classes with inclusion fractions (1±ρ_p)/2 up to O(1/p) rounding for the prescribed total size. Before forcing residues, the expected value of h_p(r) is ρ_p χ_p(r)+O(1/p) away from zero. Hence the three assertions in expectation for each signed test follow from complete additive orthogonality on roots and ∑_r χ_p(r) χ_p(r−s)=−1 for s≠0. More precisely the first expected mean is ρ_p+O(1/p), each nonzero expected Fourier coefficient is O(1/p), and each translated character has expected signed average O(ρ_p). Each swap changes any one real or imaginary statistic by O(1/p), since each nonzero square has two roots. Exposing the two random permutations and coupling completions by a transposition gives deviations O(√(log p/p)) simultaneously by Azuma and a union bound. Finally swap in required residues, changing every statistic by O(p^−1/2). A completion by 51 residues costs only O(1/p) more.

### Realize every support

Enumerate the pairs (p,i) with p>p₀ and 1≤i≤|S_p|. At step n assign all still unassigned primes ≤n² and the current prime, forcing all earlier elements into each newly assigned support. Every such prime exceeds (n−1)². Choose a new arbitrarily large integer by CRT in the i-th residue of the current support and in any allowed residue for all other assigned primes. This gives equality of the global supports. Require the n-th integer to exceed exp(exp n).

One can simultaneously forbid every rational quadratic class containing any six earlier points. For each six distinct x_i all possible rational vertices u give a rational point on v²=∏(x_i−u). By the [genus-two argument using Faltings](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/transfer.md), there are finitely many such vertices. For each, one nonvertex point fixes the rational square class of x−u. This class contains O(√Y) integers up to Y with constant depending on the class, by clearing denominators. A finite union cannot exhaust the CRT progression.

### Why the test fires

For d∈D write g_d(t)=∏_{p|d} g_p(t). By CRT every nonzero Fourier coefficient has at least one oscillating local factor, but one must account for frequencies divisible by many primes. For frequencies of reduced denominator q|d, q>1, the coefficient has magnitude ≤q^(−1/2+o(1))d^o(1) by the second estimate on primes of q and the trivial bound 1+O(1/p) elsewhere. Summing the geometric progression bound over each reduced denominator gives uniformly, for H=⌊√X⌋,

    H^−1∑_{1≤t≤H} g_d(t) = ∏_{p|d} E g_p + O(d^(.5+o(1))/H).

Indeed ∑_{1≤a<q} min(H,1/∥a/q∥)≪q log(2q), and d has d^o(1) divisors.

All but o(R) integers d∈[R,2R) have ω(d)≤2L_j. For instance truncate at R^.25, where the mean is L_j+O(1), the variance is O(L_j) by counting multiples of primes and pairs, and at most five larger factors occur. For these typical d, the product of means is at least

    3^(−2L_j) exp(−24 L_j log d/log X − L_j) ≥ (log X)^−16

for large j, since the total exponent loss from all earlier blocks is O(X_{j−1} log X_{j−1})=o(L_j). All atypical d still have a positive product of means. Thus F(n)=∑_{d∈D} h_d(n) has average ≫_δ R(log X)^−16 on the integers n=t², 1≤t≤H. Cauchy yields a lower bound ≫_δ √X R²(log X)^−32 for ∑ w(n/X)|F(n)|² with the prior even weight w. The exact Farey expansion in the linked test has diagonal O(XR) also for smaller supports. Subtracting it gives assertion 3.

The large response comes from **integers outside A**. In fact at most six squares belong to A. Any attempt to invert the test needs to preserve more than its total second moment.
