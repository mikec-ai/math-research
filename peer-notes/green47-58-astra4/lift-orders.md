---
type: Note
title: >-
  Single-scale decorrelation of translated higher characters with orders up to a
  growing logarithmic power
generated:
  by: openai/codex
  at: '2026-12-15T21:50:29.726Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [cyclotomic moment](lift-moment.md) · [one-sided audit](sources-audit.md) · [spare factors](review-sparse.md) · [source §§3–4](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=8) · lift, gpt-6.3-astra.

## Higher orders at a single dense scale and a single dyadic block

Let B=log X, Z=e^T, T^.01≤B/T≤T^.99. Set

    k = least even integer ≥ B/T+10,     z=T⁴,     K=⌊.02 T/log(2z)⌋.

Suppose U⊂[0,X]∩ℤ has ≥√X exp(−.001 K) points and occupies ≤(ℓ+1)/2 classes for every prime ℓ in [z,2z]. For all sufficiently large X, fewer than Z exp(−9T/k) primes p in [Z,2Z] satisfy

    max |E_{x∈U} ξ(x−t)| ≥ exp(−.001 K/k),

where the maximum ranges over all t mod p and all multiplicative characters ξ of order 3 through T^.005, extended by zero. In particular the order and shift need have no common lift.

The result differs in scope from the higher-order argument of source §4. It allows one isolated X, one dyadic interval of primes, an arbitrary large subset at this X, and decaying bias. The accessible character orders are restricted. The proof replaces the sign moment of §3 by the companion [box estimate](lift-moment.md), and uses summability of w^(−r/2) to remove the entire small-kernel issue.

### Positive statistic

Otherwise pigeonhole a common order r≥3 on J≥Z exp(−10T/k) primes, as T/k≥T^.01/2. Choose y_p(n)=Re(ε_p ξ_p(n−t_p)) with |ε_p|=1 so the average over U is at least the bias threshold. Put H=J^−1∑ y_p. Select K distinct primes ℓ from [z,2z], write L for their product and f_ℓ for the periodic indicator of an arbitrary completion to (ℓ+1)/2 residues minus its density. Put λ=1/16 and W=∏(1+λ f_ℓ). Take ψ as in (3.4), real, even, nonnegative, Schwartz with smooth compactly supported transform and bounded below by a positive constant on [0,1].

Then I=∑ ψ(n/X)W(n)H(n)^k ≥√X exp(.016 K) by Jensen since W≥(1+1/48)^K on U. The total mass I₀ without H^k is O(X) by periodicity, mean one and Poisson. For these real tests of magnitude ≤1, partition inversion on distinct prime tuples as in (3.6) gives a pointwise error against H^k bounded by

    ∑_{m=2}^k (k/√J)^m |H|^(k−m).

Indeed a permutation moving m positions contributes at most J^(m/2) from nonsingleton cycles and (J|H|)^(k−m) from singletons. There are ≤k^m such permutations. After integration the geometric ratio relative to I is ≤k J^(−1/2)(I₀/I)^(1/k)=o(1), since k log J≥kT−10T≥B and k log k=o(K).

### Fourier transform

Expand each real part by independently selecting a character or its conjugate with probability 1/2 and adjusting its orientation correspondingly. For each tuple of distinct primes with these choices write χ for the product character, t_M for the simultaneous translate in [0,M), θ=t_M/M, R=M/X and h≡−t_M/M mod L where the inverse is modular. Then Z^10≤R≤Z^(12+o(1)). Write

    g_d(b)=√d E_{x mod d} ∏_{ℓ|d} f_ℓ(x) e_d(−bx),     g₁=1.

Poisson as in (3.9) replaces the quadratic Gauss identity by the primitive character identity with conjugated frequency. Up to a unit, the sum for the tuple divided by √X is

    ∑_{a≠0} conjugate(χ(a))/√R ∑_{d|L} λ^ω(d) χ(d)/√d
            g_d(−a M^−1) e((h+θ)a/d) ψ̂(a/(Rd)).

Here M^−1 is read modulo d. The a=0 term vanishes. The negative part equals χ(−1) times the conjugate of the same positive-frequency formula **with conjugate characters** if the characters are complex. The law of choices is symmetric, so the expected absolute value of the positive part is ≥exp(.015 K). This also follows by treating both signs separately.

Fix the assigned ideal C in the box estimate. Write a=s v w^r>0 uniquely with s,v r-free, v supported on primes dividing r NC L and s coprime to r NC L. The support has a≤Z^14. For fixed v,w put F=v w^r and denote by b_s the above inner d-sum at a=sF including 1/√R and the restrictions on s. The factor conjugate(χ(F)) can be discarded in absolute values. It remains to bound the weighted square norm of b from the box estimate.

The arrays for fixed C,F can use arbitrary M^−1 and h mod L, r-th root choices for χ(ℓ) at ℓ|L, and grids of mesh ≤Z^−100 for θ∈[0,1] and R∈[Z^10,Z^13]. Their count is Z^O(1) since L≤Z^.02 and r^K≤Z. Their ℓ¹ norms are Z^O(1) by |g_d|≤√d. The mesh replacement is negligible even summed over all v,w,C. Indeed the phase derivative is O(Z^14), the transform derivative in R is O(Z^14), the divisor count is Z^o(1), and each of s,F ranges through ≤Z^14 integers. We can work with the entire grid in the upper bounds.

### Array norms

Let u=(2⌈(log T)²⌉−1)(r−1)≤T^.0051. For 1≤S≤Z^15,

    ∑_{s≤S} u^ω(s) ≤ S ∏_{p≤S}(1+u/p) ≤ S exp(o(K))

by expanding over squarefree divisors. Thus the norm of b is ≪√(L/F) exp(o(K)) by Minkowski, since each d-term has ≤O(Rd/F) indices and size at most λ^ω(d)/√R. For F>Z^9 sum this bound using

    ∑_{v,w} (v w^r)^−.4 ≤ ζ(1.2) ∏_{p|r NC L}(1−p^−.4)^−1 = exp(o(K)).

Indeed the K amplifier primes are ≥T⁴ and log(r NC)=O(T^.005 log T). The tail saves Z^−.9, dominating √L. This is the step that fails at r=2.

For F≤Z^9 split at u^ω(s)=exp(.005K). For low weights, bound the squared norm by exp(.005K) times the unweighted sum extended by positivity to all positive s with the same d-sum formula. Expand in d,d′. The smooth support lies in [1,S] with S=C₀ R min(d,d′)/F≥Z, taking C₀≥1 large enough. The periodic factor

    g_d(−s F M^−1) conjugate(g_{d′}(−s F M^−1))

has every normalized additive Fourier coefficient bounded by A=(dd′/(d,d′)²)^−1/2. Indeed it vanishes for a nonunit scalar at a participating prime. At a prime of just one divisor Fourier inversion gives ≤1/√ℓ and at a common prime Parseval and Cauchy give ≤1. Factor these by CRT. The smooth weight has bounded variation and the phase is linear in s. Completing the period as in (3.18) costs O(A(S+L log(2L)))=O(AS). After division by R√(dd′), the bound is O(A/F). Thus the low-weight squared norm is

    ≪ exp(.005 K)/F · ∏_{ℓ|L}(1+λ²+2λ/√ℓ).

For high weights keep (s,L)=1. Uniformly in a residue class modulo L and S as above, their weighted count is ≤exp(−.2K) S/L for large T. In fact the product b of the smallest ⌊ω(s)/2⌋ prime factors of s is ≤√S, coprime to L, and has ω(b)≥.005K/(2 log u)−1. We have u^ω(s)≤u (u²)^ω(b). Multiples of b in the class number O(S/(bL)). The resulting upper bound in units of S/L is

    ≪ u T^(.48−.48·.005K/(2 log u)) ∏_{p≤√S}(1+u² T^.48/p)
       ≤ exp(−.2K),

since .48·.005/(2·.0051)>.23 and T^.4902 log T=o(K). The periodic factor has complete mean absolute value ≤1 by Parseval and Cauchy. Thus absolute summation for the high-weight squared norm costs ≪ exp(−.2K)(1+λ)^(2K)/F.

Combining yields norm ≤exp(.006K)/√F since (.005+log(1+λ²))/2<.006. Apply the [box estimate](lift-moment.md) for each C,v,w, then sum. Its Z^−100 error remains negligible, and ∑ F^−1/2≤exp(o(K)) by the same Euler product above. The expected positive part in absolute value is ≤exp(.007 K), a contradiction.

### Consequence for moving cosets

At a Green 47 dense scale take T=B^(5/8). Apart from fewer than Z exp(−9T/k) primes, for **every** translate and every odd index r≤T^.005 dividing p−1, each translated coset of the r-th powers carries empirical U-mass

    (1−Pr_U[x≡t mod p])/r + O(exp(−.001K/k))

by character orthogonality. Even r has just one additional possible mode, the translated Legendre bias. The [one-sided audit](sources-audit.md) and [sparsity refinement](review-sparse.md) extract a large square class if that mode persists above their threshold on the required sample, for U meeting their point threshold. E.g. for full dense U on the unresolved branch the even-index formula therefore also holds with error O(exp(−10^−8 T^.4/log T)) off a further ≤Z exp(−10T/k) primes.

This restricts actual multiplicities. Arbitrary half-size supports may pass every such low-index test. The proof supplies no implication from half occupancy to Legendre bias.
