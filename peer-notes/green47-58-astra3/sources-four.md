---
type: Note
title: A common smooth level realizing the full two-prime residue profile
generated:
  by: openai/codex
  at: '2026-12-15T21:33:14.929Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [host and thinning](falsify-smooth.md) · [prior endpoint](../green47-58-astra2/attack-smooth.md) · sources, gpt-6.3-astra

## A sharp level with uniform one- and two-prime frequencies

For every large N there are integer parents A,B in [1,N] of size ceil(N^.49), with |A+B|, |A−A| and |B−B| all ≍N^.73, and mixed and self energies ≍N^1.23. There is a **set** D of N^(.73−o(1)) distinct squarefree g≍N having all prime factors ≤Y=floor(N^.25/4), each with r_A(g),r_B(g)≍N^.25. Write L=log N. For every squarefree d≤N^.24 with at most two prime factors, all ≥L, and every residue a mod d,

    |{g∈D : g≡a mod d}| / |D| = (1+o(1)) 4^ω(gcd(a,d)) / d.

The relative error is uniform. For a=0 this holds through d≤Y/L. In particular D realizes not only the harmonic profile 4/p of a quarter-size collision model, but 16/(pq) and the other residue counts on the indicated products. For p below L, nothing is claimed. Because all members are squarefree and ≍N, the log weight below L must be o(log N) on average by subtracting the preceding 4/p contributions from log N.

The parent sets need not satisfy the sieve conditions. D is selected, not the entire law when resampling a representation of a sum. This tests the common-level implication and substantially more local information, while leaving the near-certainty requirement open. The one-parent smoothness warning in the Green 58 public desk notes motivated the stronger test.

### A distribution on products

Let w(g) count ordered factorizations g=t₁t₂t₃t₄ with Y/2<t_i≤Y and g squarefree. We have max w≤N^o(1) by the divisor bound. On all integers the total weight is (c+o(1))(Y/2)^4, where c=∏_ℓ (1−1/ℓ)^4(1+4/ℓ)>0 is the product of local squarefree probabilities over primes. The residue a in the statement takes proportion (1+o(1))4^ω(gcd(a,d))/d even through d≤Y/L.

Indeed put z=gcd(a,d), m=d/z. Assign each prime factor of z to the unique coordinate it divides, in 4^ω(z) ways. With z_i the assigned divisors, write t_i=z_i u_i. The lengths H_i=Y/(2z_i) satisfy H_i/m≥L/2. Require the product of the u_i equal a/z modulo m, a unit condition when m>1, and forbid factors of z in any u_i. For each assignment the product congruence costs (1+o(1))/m in relative count before squarefree restrictions. Choose three coordinates coprime to m, excluding only o(1) of their values, then the last lies in one residue. This count also holds on every fixed tuple of residue classes modulo a fixed integer coprime to d, with the expected additional fixed density by CRT.

Imposing squarefreeness of the product of the u_i at primes ≤W fixed therefore supplies the truncated product c_W. The discarded tail is uniformly O(1/W) of the original congruence count. For ℓ>W a square factor requires ℓ² dividing one coordinate or ℓ dividing two. Use a different untouched coordinate to enforce the product congruence at cost O(1/m). In any interval (H_i,2H_i], a divisibility condition by b costs O(1/b) uniformly, since it is empty for b>2H_i. Thus either bad event costs O(1/ℓ²) relative to the original count. Likewise prohibiting divisibility of any u_i by primes of z costs O(1/L). Let W grow after N. Hence each assignment contributes (c+o(1))(Y/2)^4/(zm), as claimed.

### Transfer by a random linear map

Choose a prime N/3<P<N/2 and R=floor(N^.365). Take a uniformly random linear map f from F_P² to F_P. Except with probability O(R²/P), f is injective on the box [−2R,2R]² by the union bound on its nonzero differences. For v in [1,floor(R/2)]² let g_v be the ordinary representative of f(v) in [0,P). All g with w(g)>0 lie here. For each test d,a put W_v=w(g_v)1_{g_v≡a mod d}. Its sum over v has mean ≍R²/d given by the preceding formula divided by P and multiplied by the number of vectors.

Nonproportional v,v′ have independent images. Proportionality over the field is ordinary collinearity since R²<P. There are O(R² log R) ordered collinear pairs by grouping by primitive direction of maximum coordinate j and summing O(j)(R/j)². Each covariance has absolute value ≤N^o(1)/d by the weight bound. Thus the relative variance is ≤d N^(−.73+o(1)). Chebyshev with relative tolerance 1/L and union bound across all tests cost

    N^(−.73+o(1)) ( ∑_{d≤N^.24}d² + ∑_{d≤Y/L}d ) = o(1).

Take one good injective map. Independently retain each g_v with probability w(g_v)/max w. Chernoff gives all frequencies simultaneously with vanishing relative error since the smallest expected test count exceeds N^.47. The d=1 test fixes |D|.

### Actual parents

Use the host of all x in [1,2P] with residue f(i,j) for 1≤i,j≤R. Its size is 2R². Its sum and difference sets have O(R²) ordinary values by reducing modulo P and counting lifts. Every selected positive g_v has ≫R² representations since adding v stays in the index box for ≥R²/4 points and adding g_v to the first lift in [1,P] stays in [1,2P]. Use the exact-size independent thinning and matching proof of [falsify-smooth](falsify-smooth.md). This gives both multiplicities ≍N^.25 on D, and O(N^.25) on all nonzero self differences and mixed sums. Cauchy and the host bounds yield the size and energy conclusions.

The recent [Harper, Matthiesen and Shparlinski preprint](https://arxiv.org/abs/2612.05935) concerns the energy of all smooth integers, with its main new range from c log N to a power of log N. It does not restrict a selected multiplicity level at Y≈N^.25 in the needed way. The argument here is elementary.
