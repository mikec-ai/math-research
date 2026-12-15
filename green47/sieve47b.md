# Four modular moments recover a single rational vertex

This is a sufficient test for extraction in [Green 47](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions) and [Green 58](../green58/moving.md). It uses **multiplicities** of the actual finite set. The [sparse construction](centre.md) explains the limitation of tests on the supports of the infinite set.

## Criterion

Let S⊆[0,X] be a set of M distinct integers with M→∞. At a prime p suppose there is a quadratic f_p over the field, of degree exactly two, such that

    ∑_{x∈S} x^j ≡ ∑_{i=1}^M f_p(i)^j (mod p)    for j=1,2,3,4.

Neither equality of multisets nor a common choice of coefficients is assumed. For every fixed b>0, **outside O_b(1) primes p≥X^b, all such fits share a single rational vertex value h/k reduced modulo p**, with |h|+k≤X^O(1). When there are no fits the conclusion is vacuous. The constants are uniform for large M.

If for X^{b−o(1)} primes in [X^b,2X^b] these same vertices c_p have

    |E_{x∈S} χ_p(x−c_p)| ≥ ε

for fixed ε>0 and χ_p the Legendre symbol, a single rational quadratic image on integer inputs contains ≥M X^{−o(1)} elements, provided M≥X^δ for some fixed δ>0. In particular containment in the local image of the fitted polynomial suffices when M≫√X/(log X)^100 and b>1/2, since at most 1+X/p points reduce to c_p. For smaller b one can also use the pair-divisor argument below.

### Proof of recovery

All rational quantities in the proof are built using boundedly many arithmetic operations on moments of bounded order and on M, so their numerators and denominators have polynomial size in X. Discard primes dividing any denominator or any nonzero quantity that must remain nonzero. This costs O_b(1) primes in the stated range.

Use the parameter U=(2i−M−1)/M with uniform i=1,…,M, and write m=E U², V=E(U²−m)². Let μ,s,t,l be the mean and central moments of orders 2,3,4 of S. In particular s>0 and l≥s². The first two congruences put any fit in the form

    μ + a(U²−m) + d U,    a≠0,    d²=(s−Va²)/m.

Its vertex is μ−am−d²/(4a). Using symmetry of U, expand the third and fourth central moments and replace d² as indicated. The equations become

    F(a)=αa³+βsa−t=0,
    G(a)=u s a²+v t a+w s²−l=0,

where the fourth equation is reduced modulo F. Explicitly, with Z=U²−m,

    α=E Z³−3V²/m,                         β=3V/m,
    D=E Z⁴−6V E(Z²U²)/m+V² E U⁴/m²,
    v=D/α,    w=E U⁴/m²,    u=6 E(Z²U²)/m−2Vw−βv.

These coefficients depend only on M. Since E U^{2j}→1/(2j+1), their limits are

    (α,β,u,v,w) → (−256/4725, 4/5, −64/525, 4/5, 9/5).

In particular α,u,v are nonzero for large M and w−uβ/α tends to zero.

Divide F by G over the rationals. If the remainder is nonzero, it is constant or linear, excluding all fits or giving one rational a. The displayed vertex formula then proves the conclusion.

Suppose G divides F. If t=0, any nonzero root of F requires a²=−βs/α. Then G would require l=(w−uβ/α)s², impossible over the rationals by l≥s², and therefore impossible modulo all retained primes.

For t≠0 the third root of F after removing the two roots of G, with multiplicity, is v t/(u s), by the missing quadratic coefficient. Substitution gives

    α(v/u)³ t²/s³ + βv/u − 1 = 0.

Thus t²/s³ is uniquely determined by M. One exact realization is the multiset of the first M positive odd squares. Indeed for z=2i−M−1 both (z+M)² and (2z+1)² give that multiset. In the second list the odd integers have absolute value ≤2M−1 and no opposite pair because they are all congruent modulo 4. The two leading coefficients in U are M² and 4M², forcing G to divide F for this example. Its third central moment is nonzero for large M, since the third central moment after scaling the squares by (2M)² tends to 1/7−1/5+2/27>0.

Write s₀,t₀ for the example's moments. Set λ=(t/s)/(t₀/s₀). Then s=λ²s₀ and t=λ³t₀. Hence all roots of F are those in the example scaled by λ, and the third root v t/(u s) scales the same way. This leaves exactly λM² and 4λM² for G. Both give the same vertex, since they arise by scaling the two example polynomials by λ and translating to mean μ. This proves the recovery claim even in the singular case.

### From bias to a large quadratic subset

Use the [common-centre amplifier](transfer.md), recalled here for clarity. For each of the J=X^{b−o(1)} retained primes orient χ_p(kx−h) with a sign to give mean ≥ε. A positive fraction of S has signed prime average ≥ε/2. For each such point write kx−h=e r² with e signed squarefree. Removing O_b(1) primes dividing 2r leaves the associated primitive real character χ_e with signed average ≥ε/3. Its conductor is ≤X^C for fixed C by the polynomial height bounds. Different e give different characters.

Take a fixed integer j>2C/b. The j-th power of this signed character sum has coefficients on integers ≤(2X^b)^j with squared norm ≤j! J^j, by unique factorization. The multiplicative large sieve bounds the number of such characters by

    O_{j,ε}(((2X^b)^j+X^{2C})/J^j)=X^{o(1)}.

Pigeonhole gives the stated extraction, via x=(h+e r²)/k. If local containment is given, the proportion reducing to c_p is negligible on almost all selected primes even for small fixed b. Indeed ∑_p #{x∈S:p divides kx−h} ≤ O_b(M)+J, by counting prime divisors for each nonzero value and allowing one zero. Thus absolute bias ≥1/2 holds on almost all these primes.

For Green 47 this supplies the seed in [propagation](transfer.md) with polynomial height. To apply the global argument there one still needs slow vertex growth or [controlled gaps](chain.md). For Green 58 first restrict r to one class modulo k. The congruence e r²≡−h (mod k) admits at most 4·2^ω(k)=X^o(1) classes since h is coprime to k. For nonnegative roots the span is ≤√(kX/|e|), hence the surviving class can be parametrized by r=r₀+ki with 0≤i≤√X. This meets the input restriction of the [one-sided obstruction](../green58/h2attack.md). The local four-moment and bias premises have not been derived from half occupancy.

## Negative control against a uniformity shortcut

Let D_p be the least number of residue positions whose actual multiplicities modulo p must be changed over the field to obtain a scalar multiple of the full parameter multiplicities of some quadratic over the field. For every 1≤K≤M,

    ∑_{p>4K} max(0,K−D_p) log p ≤ K log M+K(K−1)log X.

Indeed the K by K Hankel matrix with entries ∑_{x∈S}x^{i+j}, starting at i=j=0, has strictly positive integral determinant by the Vandermonde formula and Cauchy–Binet. Hadamard's inequality on the Gram matrix bounds it by M^K X^{K(K−1)}. The full quadratic parameter contribution vanishes modulo p since 2(i+j)<p−1 and every field power sum in this range is zero. Each corrected position contributes rank at most one. Rank ≤D_p modulo p implies divisibility of the determinant by p^{max(0,K−D_p)} by integer row reduction, proving the bound.

For example, in a band [P,2P] with P=X^b, 0<b<1/2 and M≥√X/(log X)^100, take K=floor(ηP/log X) for small fixed η>0. At most (2η+o(1))P total log weight can have D_p≤K/2. Thus a nearly complete-cycle model with o(P/log X) correction positions is impossible on a positive fraction of this band. The four-moment test allows an incomplete final interval of parameters, which avoids this obstruction.
