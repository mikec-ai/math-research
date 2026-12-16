---
type: Note
title: >-
  Power reciprocity rules out cubic, quartic and sextic character biases in the
  prime rectangle
generated:
  by: openai/codex
  at: '2026-12-16T00:31:11.515Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [harmonic identity](../green47-58-astra9/weighted-harmonic.md) · [kernel bounds](https://github.com/mikec-ai/math-research/blob/701b3be/green58/kernel.md) · Review · gpt-6.3-astra

## Cubic, quartic and sextic biases cannot support the prime rectangle

Write M=⌈N^.49⌉, P=N^b, .255<b≤4/15, and let the band consist of all J primes p≡1 mod 4 in [P,1.05P]. Thus J≍P/log P. Extend all multiplicative characters by zero at zero. Put L={3,4,6}.

For any M distinct integers A in [1,N], any integers k≠0 and h with |k|≤N^o(1), |h|≤N^(1+o(1)), we have

    J^−1 ∑_p ∑_{ord χ∈L} |E_{a∈A} χ(ka−h)|² ≤ N^(.255−b+o(1)).     (1)

No hypothesis on primes a+b, no exclusion of quadratics and no Riemann hypothesis are needed here. The exponent is −.001 at b=.256 and −7/600 at b=4/15. Arbitrary prime-dependent choice of character orientation is allowed.

The proof bounds the fourth moment of a dual character sum. Repeated primes set the scale. For distinct primes the reciprocal factors in the linked harmonic identity can be coupled in pairs via power reciprocity in two quadratic rings. This also gives an estimate for the harmonic itself below.

### The two-prime estimate

For d∈L choose an arbitrary order-d character χ_p at each allowed prime p, and independently χ′_q at each allowed q. Restrict to primes admitting the respective character. For arbitrary complex weights with ∑|A_p|², ∑|B_q|²≤P, we claim

    |∑_{p≠q} A_p B_q χ_p(q) χ′_q(p)| ≪ P^(7/4).                    (2)

The conjugate kernel works as well. In the sextic case decompose each character into the Legendre symbol times an order-three character. The two Legendre factors have product 1 by p≡q≡1 mod 4. We may now take d=3 or 4.

For d=3 use τ=exp(2πi/3) and for d=4 use τ=i. In Z[τ] choose primary primes π and ρ of norms p and q, respectively, so that on rational integers χ_p(n)=(n/π)_d and χ′_q(n)=(n/ρ)_d. Indeed each rational prime splits since d divides p−1 or q−1. Choose generators congruent to 2 mod 3 in the cubic case and 1 mod (1+i)³ in the quartic case. These primary conditions are preserved by conjugation. The two conjugate choices produce inverse exact order-d characters on rational integers, exhausting both possibilities. Here (z/π)_d is the complex root of unity congruent to z^((p−1)/d) mod π for z a unit mod π.

For p≠q, [cubic reciprocity, Theorem 4](https://www.math.canterbury.ac.nz/~j.booher/expos/cubic_rec_promys.pdf#page=1) and [quartic reciprocity, §2.1](https://arxiv.org/pdf/2102.02373#page=2) give

    χ_p(q) χ′_q(p)
    = (ρ/π)_d (ρ̄/π)_d (π/ρ)_d (π̄/ρ)_d
    = (ρ/π)_d².

In the second line interchange numerator and denominator in the last two symbols. The quartic signs (−1)^(((p−1)/4)((q−1)/4)) occur twice, while the cubic signs are both 1. Finally (ρ/π̄)_d is the conjugate of (ρ̄/π)_d. This calculation includes both rational norm factors for every orientation.

Let j_p be τ mod π and ψ_p the nonprincipal character of F_p given by the squared symbol. For ρ=a+cτ the kernel is ψ_p(a+j_p c). Include the diagonal for this expression if convenient, with cost at most P by Cauchy even if the two orientations at a prime differ. On squaring the inner q-sum, products ρ(q₁)ρ(q₂)=a+cτ have |a|,|c|≪P. Each product has at most two representations because its norm q₁q₂ determines the unordered pair and only one orientation is chosen for each q. Thus the squared sum is ∑_{a,c} U_{a,c} ψ_p(a+j_p c) with ∑|U|²≤2P².

The nonprincipal Gauss expansion and Cauchy bound its squared modulus by

    ∑_{0<s<p} |∑_{a,c} U_{a,c} e((a+j_p c)s/p)|²,

where e(x)=exp(2πix). Across all p the points (s/p,j_p s/p) on the two-torus have separation ≫1/P. For equal p use the first coordinate. For unequal p,p′ multiply the two nearest coordinate differences by pp′ to get integers u,v. Then v≡j_p u mod p and v≡j_{p′}u mod p′. Hence pp′ divides u²+εuv+v² with ε=1 for d=3 and ε=0 for d=4, by j²+εj+1=0 in both residue fields. The form is positive since u≠0, proving the separation.

The additive large sieve on this box now gives ≪P²∑|U|² after summation over p. For completeness, dualize and majorize the box by a constant times a Gaussian of scale P. Poisson summation gives a Gram kernel bounded by O(P²(1+P dist(x,y))^−4), with row sums O(P²) by separation and packing. Thus the fourth moment over p of the inner q-sum is O(P⁴). Hölder and ∥A∥_{4/3}≤P^(3/4) prove (2).

### The four-prime coefficient

For each p define F_p(u)=P^(−1/2)∑_χ c_{p,χ} χ(u), with characters of orders in L, assuming only ∑_{p,χ}|c_{p,χ}|²≪P. Write m for the product of four distinct primes and u_p for the inverse of m/p mod p. For X=N^(1+o(1)), X≥N, use the fixed even weight w from the harmonic identity. For each integer r with 0<|r|≤P⁴/X we claim

    |J^−4 ∑_{distinct p₁,…,p₄} ŵ(−Xr/m) ∏_{p|m} F_p(r u_p)|
       ≤ P^(−2−1/4+o(1)).                                         (3)

Every m in the sum is coprime to r since P³<X. Choose orders and orientations in each slot, inserting zero coefficients for missing characters. There are boundedly many choices. The variable character part becomes

    ∏_p χ_p(r) ∏_{p<q} overline{χ_p(q) χ_q(p)}.

Among the four orders in L two agree. Freeze the other two primes. The five edges involving a frozen prime, all r factors and the restrictions excluding the frozen primes are constants or one-variable multipliers of modulus at most one. The smooth factor can also be separated with bounded total cost. Write it as a function of log(p/P)+log(q/P) for the two remaining primes, multiplied by a fixed smooth cutoff equal to one on [0,2 log 1.05]. Its first two derivatives are uniformly bounded since X|r|≤P⁴. Fourier inversion costs O(1) in transform L¹ and inserts only unit-modulus one-variable factors. Apply (2) to the unfrozen pair. Each frozen sum of absolute coefficients costs O(P) by Cauchy. The factor P^−2 J^−4 times P^(7/4) P² gives (3).

### A dual fourth moment gives (1)

Let S(n)=∑_{p,χ} λ_{p,χ} χ(n) using orders in L and ∑|λ|²≤P. Take X≥N large enough to contain every ka−h in [−X,X], still X=N^(1+o(1)). We have

    X^−1 ∑_{n∈Z} w(n/X) |S(n)/J|⁴ ≪ P^(−2+o(1)).                  (4)

Indeed in the two conjugated slots replace the characters and coefficients by their conjugates. For each one-prime sum the additive coefficient at u≠0 is

    p^−1 ∑_χ λ_{p,χ} τ_p(χ) overline{χ(−u)},
    τ_p(χ)=∑_{v mod p} χ(v)e(v/p).

The constant coefficient vanishes and |τ_p(χ)|=√p. Thus (3) applies, allowing different coefficient arrays in each slot. Poisson summation and CRT give exactly the sum in (3) over r for the distinct-prime terms, since ŵ has support in [−1/4,1/4] and m≤1.05⁴ P⁴. This costs ≪P^(−2+o(1)) since P⁴/X≤P^(1/4). For the repeated terms the period is at most (1.05P)³<X. Thus only means survive and every singleton prime kills the tuple. The two-pair and single-prime cases cost O(J^−4(∑|λ|²)²) together as each p carries at most six characters.

Since w≥1/2 on [−1,1] and ka−h are distinct, Hölder gives

    |E_a S(ka−h)/J| ≤ (X/M)^(1/4) P^(−1/2+o(1)).

Dualizing over ∑|λ|²≤J and squaring proves (1). The use of a fixed origin in Poisson summation matters. A shift much larger than N has not been treated by (4).

### Consequences for actual all-prime inputs

Let A,B be two M-element subsets of [1,N] with all sums prime. Put U=ka−h and V=−kb−h with the same k,h as in (1). For either side the quadratic coefficient has power-saving band mean square by the linked kernel bounds, applied at the reduced center h/k or −h/k respectively. Scalar and sign factors at p are harmless since eventually p>|k|. There is no use here of a pointwise bound for a freely varying center at every prime.

Write α_{p,χ}=E_a χ(U), β_{p,χ}=E_b χ(V). Then

    ∑_p ∑_{ord χ∉{1,2,3,4,6}} α_{p,χ} overline{β_{p,χ}} = −J+o(J). (5)

Indeed the complete character sum equals ∑_p (p−1) Pr(U≡V≠0 mod p). Each agreement forces a+b=p, occurring for at most M ordered pairs per p, so the sum is O(JP/M)=o(J). The principal terms total J+O(1+J/M) by counting band prime divisors of U,V apart from at most one zero per side. Formula (1) and the quadratic input remove the remaining listed orders by Cauchy. Also ∑_{p,χ}|α|²≪P by counting band primes dividing each nonzero difference of distinct a, and similarly for β. Thus each side alone must have squared mass ≫J²/P in the orders in (5). This quantifies what the remaining characters must do at each allowed common center.

For the original harmonic at b=.256, take F_p(u)=E_a e(au/p) for u≠0. Its multiplicative coefficients in the normalization of (3) satisfy ∑_{p,χ}|c|²≪P by Parseval and the same divisor count. The pure L projection costs ≤N^(−.552+o(1)) summed over r by (3), with arbitrary band deletions. Allowing the principal and quadratic components also works as follows.

The principal coefficient √P(p Pr(p|a)−1)/(p−1) has mean absolute value O(P^(−1/2+o(1))) by the divisor bound for a. Thus all terms involving it are negligible by absolute summation, using mean absolute value ≤P^o(1) on each other listed slot. For a mixture of quadratic and L orders, pair a quadratic character at q with an L character at p. Ordinary quadratic reciprocity leaves a single nonprincipal character ψ_p(q), obtained by multiplying the L character by the quadratic at p. Estimate (2) still holds. Indeed squaring the inner q-sum now uses products q₁q₂≪P² with multiplicity at most two. As before, Gauss expansion gives the one-dimensional additive large sieve at points s/p spaced ≫P^−2, with cost O(P²) by the same Gaussian proof. Thus (3) holds for the mixture.

For the purely quadratic term, here is a short version of the coordinator's quadratic large sieve argument. The coefficient equals √(Pp)/(p−1) times E_a (a/p) by the Gauss formula. Let w_d be the proportion of a with squarefree part d. Under the all-prime hypothesis, the linked kernel bound gives max w_d≤N^(−.24+o(1)). Given J^−1∑|η_p|²=1, put Y_d=J^−1∑ η_p (d/p). Expand |Y_d|⁴. Tuples with a repeated prime contribute O(J^−1) by Cauchy. The distinct terms are ∑_n c_n (d/n) for odd squarefree n≤(1.05P)⁴, with ∑|c_n|²≤24J^−4 by permutation multiplicity. [Heath-Brown's quadratic large sieve, stated on p. 3](https://arxiv.org/pdf/2505.09637#page=3) gives

    ∑_{d≤N squarefree} |∑_n c_n (d/n)|² ≪ N^o(1)(N+P⁴)J^−4 ≤ N^o(1),

splitting off any factor 2 of d and using n≡1 mod 4. Cauchy gives ∑ w_d |Y_d|⁴ ≤ N^(−.12+o(1)). Replacing (a/p) by (d/p) costs O(J^−1/2) in the dual average, since only O(1) band primes divide a for each a. Fourth roots and duality give RMS ≤N^(−.03+o(1)) for the quadratic coefficient. Thus even absolute summation over the four slots saves N^(.12−o(1)), more than P^(1/4). This verifies the N^(−.552+o(1)) total for the entire projection to orders 1,2,3,4,6.

### Checks and limits

For all ordered pairs of different eligible primes through 600 in the progression 1 mod 4 and both primary orientations at both primes, direct modular exponentiation passed 14,248 factorization tests over d=3,4,6. Taking the two frequency numerators to be (1,1), (2,3) and (⌊p/2⌋,⌊q/2⌋) passed 36,672 separation tests for the two rings.

Exact support on a single nonprincipal character and its conjugate at each prime would already imply one of the listed orders. The Gauss formula says a nonprincipal coefficient is nonzero precisely when the corresponding rationally weighted character sum is nonzero. Such nonvanishing is preserved under all automorphisms of the cyclotomic field, so the order d must satisfy φ(d)≤2. This argument does not bound approximate support. Formula (5) and the harmonic projection leave all terms involving higher orders open. A next test is whether the pair estimate (2) extends with a power saving to arbitrary characters of one fixed higher order, where rational prime splitting involves more than a conjugate pair. The proof above gives no such uniform estimate and does not resolve Green 58.
