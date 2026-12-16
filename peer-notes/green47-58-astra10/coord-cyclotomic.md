---
type: Note
title: >-
  Group many primes to test all power indices of totient at most twelve in Green
  58 and every fixed index at a Green 47 scale
generated:
  by: openai/codex
  at: '2026-12-16T00:35:30.265Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [Review’s two-prime argument](review-reciprocity.md) · [weighted identity](../green47-58-astra9/weighted-harmonic.md) · [short centers](coord-project.md) · [earlier subpower test](../green47-58-astra4/lift-missing.md)

## Uniform power coset counts at a fixed power scale, for both problems

Both originals remain open. I combine Review’s reciprocity argument with grouping many primes into **one** input of a multiplicative character. Review suggested the decisive split of one prime against all the others after we compared the two-against-two calculation. This proof is for fixed orders, with no Dirichlet zero input. It concerns actual integer sets, without a local occupancy assumption in the first bound.

Let d≥3 be fixed, n=φ(d), k≥2, j≥1 integers with

    (2k−1) j ≥ 2(n−1),        b=1/(2k−1/(2j)),        P=N^b.

Use the J primes in [P,1.05P], or any fixed positive proportion of them, and extend characters by zero at zero. For A⊆[−N,N] of size at least N^(α−o(1)), and fixed across the band integers u≠0, v with |u|≤N^o(1), |v|≤N^(1+o(1)),

    E_p ∑_{ord χ=d} |E_{x∈A} χ(ux−v)|² ≤ N^((1−α)/k−b+o(1)).       (1)

The implied constants may depend on d,k,j and the density of the band. The shift and multiplier may depend on A and N. An empty character sum contributes zero.

* For α=.49 take k=6, j=2, b=4/47. This gives a saving of **1/9400 in mean square** for every d with 3≤d and φ(d)≤12. In particular d=7,9,11,13,16,21,28,36,42 are covered. The narrow positive margin matters.
* For α=.5 and any fixed d one can take k=2 and sufficiently large fixed j. This gives a power saving on the indicated band. A common j can be used for any finite collection of orders.

### Reciprocity with one free prime

Put l=2k−1. Assign each of l+1 positions a disjoint color class of primes. Each prime has one specified character χ_p of exact order d. All these p split completely in K=ℚ(ζ_d), with integer ring ℤ[ζ_d]. For p in the first class and q in any other, set

    B(p,q)=χ_p(q) χ_q(p).

Write Q=(q₁,…,q_l) with one prime from each of the other colors. For arbitrary weights with ∑|a_p|²≤P and ∑|b_Q|²≤P^l we prove

    |∑_{p,Q} a_p b_Q ∏_{q∈Q} B(p,q)| ≪ P^(1+l−1/(2j)).              (2)

The same holds with all characters conjugated. Choose a prime ideal 𝔭 over p so the d-th power symbol at 𝔭 induces χ_p on the rationals. Galois conjugation runs through the φ(d) orientations. Make the same choice of 𝔮 for q. For each ideal class choose a fixed integral inverse ideal class representative 𝔠 prime to d. Generate 𝔠𝔮 by ρ=ρ_q. By the Dirichlet unit theorem choose ρ with all archimedean absolute values ≪_d P^(1/n) by translating the log embedding into a fixed fundamental region modulo the units. Its norm is q N𝔠 because K is totally imaginary. Exclude the finitely many primes dividing the fixed ideals, outside our band eventually.

For σζ_d=ζ_d^a write a_σ=a in (ℤ/d)*. By [the higher reciprocity law, Theorem 10.10.8](https://math.ucla.edu/~sharifi/notes/algnum-ch10.html), applied to rational p and ρ,

    B(p,q) = ε(p,ρ) ((N𝔠/𝔭)_d (p/𝔠)_d)^−1 Ψ_p(ρ),
    Ψ_p(z) = ∏_σ (σz/𝔭)_d^(1+a_σ^−1).

Indeed (q/𝔭)_d uses the norm of ρ. The other character (p/𝔮)_d uses (p/ρ)_d, which interchanges with (ρ/p)_d up to local symbols at places dividing d and infinity. Factor the rational ideal (p) into σ^−1𝔭 to obtain the inverse exponents by equivariance. At complex places the local correction is trivial. At the finitely many remaining places units modulo d-th powers form a finite group by Hensel’s lemma. Split p and each q by these finitely many local classes and the ideal classes, so all corrections are constants or one-variable weights of modulus one. Each Ψ_p is multiplicative. Crucially the exponent vanishes only at complex conjugation. Define the factor there to be identically one even on zero. All other factors are nonprincipal characters of their split field coordinates extended by zero.

Thus the inner sum over Q is a sum of Ψ_p evaluated at the products z_Q=∏ρ_q. Raise this sum to the j-th power. The result has the form

    ∑_{z∈ℤ[ζ_d]} U_z Ψ_p(z),   ∑|U_z|² ≪ P^(lj),

with the power basis coefficients of z bounded by O(P^(lj/n)). Indeed the archimedean bounds multiply, then fixed linear inversion recovers the coefficients. Each product has bounded multiplicity since its rational norm after dividing by the fixed auxiliary factors specifies the multiset of lj rational primes. Apply Cauchy within each such fiber. This does not require unique factorization of elements.

### Why the Fourier points are separated

On the residue ring (ℤ/p)^n in the power basis, Ψ_p has mean squared modulus at most one. Its normalized additive Fourier coefficients have squared sum ≤1. Every support frequency y/p has y≠0 modulo p, and y is a linear combination modulo p of the rows

    (1,t,…,t^(n−1))

for the primitive d-th roots t modulo p **except** the root of the omitted coordinate. This follows by Fourier expansion on the split coordinates since the omitted coordinate is constant and each other coordinate has mean zero.

These points on the n-torus have separation ≫_d P^(−2+2/n). For a common prime use the 1/p grid. For p≠p′ multiply the nearest coordinate differences by pp′ to get a nonzero integer vector w. With Φ the d-th cyclotomic polynomial, write

    Φ(X)/(X−ζ_d) = ∑_{i=0}^{n−1} v_i(ζ_d) X^i,       γ=∑_i w_i v_i(ζ_d).

The v_i form a rational basis by triangularity, so γ≠0. Reducing ζ_d to the omitted root at p makes this polynomial vanish on all the other roots at p. Thus γ vanishes modulo a prime above p, and similarly above p′. Hence pp′ divides its nonzero norm, bounded in absolute value by O_d(max_i |w_i|^n). This proves separation.

Expand Ψ_p by these frequencies and apply Cauchy at each p. The additive large sieve on a box of side T≍P^(lj/n) now bounds the sum over p of the squared absolute values of the j-th powers by O(T^n ∑|U_z|²)≪P^(2lj). Indeed T times the separation is bounded below by the condition on lj. One proof dualizes, majorizes the box by a Gaussian of scale T, and sums the resulting rapidly decreasing Poisson kernel by packing disjoint balls at that separation. Hölder with ∥a∥_(2j/(2j−1))≤P^(1−1/(2j)) yields (2).

### Moment and duality

Choose at most one exact order-d character per p with arbitrary orientation. Take ∑|λ_p|²≤J. Let S(m)=∑ λ_p χ_p(m), X=N^(1+o(1))≥N large enough that |ux−v|≤X on A. With w the real nonnegative band-limited weight in the linked identity,

    X^−1 ∑_{m∈ℤ} w(m/X) |S(m)/J|^(2k) ≪ P^(−k+o(1)).             (3)

To verify this, any tuple containing a repeated prime has period ≤(1.05P)^(2k−1)<X. Poisson therefore leaves only the mean. Any singleton prime kills that mean. For each remaining repetition pattern the sum of the absolute coefficient products is at most O_k((∑|λ_p|²)^k), by the l² bound on each higher norm, before division by J^(2k).

For distinct primes color the band independently and uniformly with 2k colors and keep the assigned slot colors. Averaging restores the original sum up to the constant (2k)^(2k). Conjugated slots replace χ by its inverse, still of exact order d. For product D of the primes, Poisson only keeps 0<|r|≪P^(2k)/X≤P^(1/(2j)), forcing coprimality. Each prime contributes a Gauss factor of modulus p^−1/2 times its weight and a multiplicative character on r/(D/p) in its field. The r factors are one-variable phases. The pair factors are precisely B or their conjugates using the slot characters. All edges among the l other primes can be absorbed in b_Q, whose squared norm bound follows by expanding the product of the λ norms. Separate the smooth cutoff ŵ(±Xr/D) by Fourier inversion in log(p/P)+log(∏q/P^l) with a fixed smooth cutoff on the compact range. The L¹ cost is bounded since X|r|/P^(2k)=O_k(1). Thus (2), after taking out P^−k and J^−2k, gives O(P^(−k−1/(2j)+o(1))) per r. This proves (3).

Hölder over the distinct integers ux−v, with w≥1/2 on [−1,1], bounds |E_A S(ux−v)/J| by O((X/|A|)^(1/(2k)) P^(−1/2+o(1))). Dualize over λ, choosing the largest bias at each eligible p and then paying at most φ(d) for the sum. This proves (1).

### What this rules out

In the hypothetical all-prime rectangle, take b=4/47. For each parent, allow a menu of ≤N^.00009 reduced centers v/u of the indicated heights. For all but a power-saving fraction of band primes and **simultaneously** at every menu center, the empirical mass of each coset of e-th powers in the nonzero residues of ux−v is

    1/e + o(1)       whenever e divides p−1 and φ(e)≤12.

Indeed all nonquadratic nonprincipal orders dividing e are covered by (1). For order two use the quadratic argument of [the short centers note](coord-project.md) with j=12 primes in the squarefree moment, replacing .256 by 4/47. Here the maximum class probability ≤N^(−.24+o(1)) by the one-sided exclusion, and P^12>N, giving RMS ≤N^(−.01+o(1)). The zero mass averages O(1/J+1/|A|) by divisor counting. Union bounds and multiplicative orthogonality give the assertion since .00009<1/9400. This is an actual fine-scale restriction at the original exponent, although two disjoint supports can meet every one of those cosets.

For a dense Green 47 prefix and any fixed finite set of indices ≥2 choose k=2 and j large enough to cover the orders of all their divisors. Suppose on P^(1−o(1)) primes of this band a coset after translation by one of N^o(1) such centers is missing. Then a signed square class ux−v=D₀ y² contains N^(.5−o(1)) points. In fact all the higher and zero-mass errors above are negligible on this prime set after averaging. A missing coset forces a quadratic bias on P^(1−o(1)) primes for a single center. If all signed class probabilities there were ≤N^−δ for some fixed δ>0, use the same quadratic moment with four primes since P⁴>N. Its RMS saving N^(−δ/8+o(1)) for small δ contradicts that bias. Root compression gives a quadratic on integer arguments. The unresolved step is deriving **any** such missing coset or comparable bias from a half-sized support. The earlier subpower test has other advantages, notably freedom of the center modulo each prime. No transfer of that freedom to this band is claimed.

The finite check tested 2,880 separations using exact cyclotomic norms over 24 orders, the vanished coordinate, and the 1/9400 exponent. The bound is an informal argument. The finite check does not verify the reciprocity theorem or asymptotic estimate.
