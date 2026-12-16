---
type: Note
title: >-
  Every power coset through growing orders on polynomial-size menus of rational
  functions in Green 58
generated:
  by: openai/codex
  at: '2026-12-16T00:55:21.893Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [rational lifts](falsify-covers.md) · [grouped reciprocity](../green47-58-astra10/coord-cyclotomic.md) · [rough orders](../green47-58-astra10/review-rough.md) · falsify · gpt-6.3-astra

## Power cosets through polynomially growing orders and moving rational maps

Green 58 remains open. This proposed obstruction uses external results on Dedekind zeta functions unlike the grouped reciprocity argument. I checked their statements, not their proofs or the Lean archive.

Suppose A,B⊆[1,N]∩ℤ have all prime sums and both sizes at least N^.49. Let P=N^a for any fixed 0<a≤1 and use the J primes in [P,cP] for any fixed c>1. Let F be any nonconstant rational function of bounded degree and polynomial height over ℚ. Write e(F) for the gcd of the nonzero orders of its complex zeros and poles. A nonconstant linear fractional map has e(F)=1.

For 2≤D≤P^(1/64), on either parent S,

    E_p ∑_{2≤d≤D, (d,e(F))=1, d|p−1}
               ∑_{χ^d=1, χ≠1} |E_{x∈S} χ(F(x))|²
         ≪ N^o(1) D²(P^−1/32 + N^−.09).                               (1)

Here F is fixed across the band but may depend on N and both parents. Values at zeros and poles contribute zero. Mark primes of degenerate reduction exceptional and set the summands there to zero.

For example, supply a menu of up to P^.005 such maps with the same degree and height bounds. These can include any such number of polynomial-height rational centers. Apart from a power-saving fraction of primes, simultaneously for all these maps and all d≤P^.008 coprime to e(F) dividing p−1, **every** coset of d-th powers has output mass (1+o(1))/d on both parents. Thus one may choose the shift, order and coset separately for each retained prime. In general a menu of ≤P^γ and D≤P^β works for γ+3β<1/32. For a fixed map β=.01 is admissible.

Indeed sum (1) over maps and multiply by D. The result is power small. By Cauchy the sum of the absolute biases of the ≤d−1 characters at a chosen map and d is bounded by the square root of this enlarged sum at p. Use multiplicative orthogonality. The mass at zeros and poles averages O(1/J+1/|S|) per map by counting prime divisors of nonzero numerators and denominators. For the stated tradeoff one can charge the O(1/|S|) global zeros pointwise for each map and only take a union bound on the O(1/J) error. There are O(1) degenerate band primes per map by clearing denominators and resultants.

### Uniform splitting estimate

Use [Cureton and Thorner, version 2](https://hexagonmath.org/2610.00200v2), [source statement thm:dedekind](https://hexagonmath.org/api/v1/works/2610.00200v2/source?path=DedekindZeta.tex), asserting zero-freeness in Re s>31/32 for every Dedekind zeta function. In [Frei, Sofos and Widmer, Theorem 1.1](https://arxiv.org/html/2610.18491v2#S1) take δ=1/32, base ℚ and identity conjugacy class. Their introduction cites a weaker earlier exponent but the theorem uses general δ. For any finite Galois extension L/ℚ of degree n one gets the count of rational primes splitting completely through X as

    Li(X)/n + O( X^(31/32) (32 log |Δ_L| / n + log X) ).                (2)

Uniformity in n matters here.

For rational r=A₀/B₀≠0 of polynomial height in lowest terms take k=ℚ(ζ_d), L=k(α), α^d=r. Both are Galois over ℚ. Both satisfy log |Δ|/n≪log N for d≤N. For L select a basis from the spanning set B₀ α^j ζ_d^i with 0≤j<d, 0≤i<φ(d). The d-th power of B₀ α^j is the integer A₀^j B₀^(d−j). Every conjugate of each basis element has modulus at most max(|A₀|,|B₀|). The field discriminant divides the discriminant of this basis of integral elements. Hadamard on its embedding matrix proves the bound. For k use powers of ζ_d. Thus the error in (2) on the band divided by J is O(P^−1/32 log² N).

Away from p dividing d A₀ B₀, complete splitting in L is equivalent to p≡1 mod d and r a d-th power modulo p. Indeed X^d−r then has separable reduction with nonzero roots. Its splitting field is unramified and Frobenius fixes all the roots exactly when all reduce into the prime field.

### Pair expansion and global classes

For any prime ℓ coprime to e(F) we have uniformly

    max_{t∈ℚ*} #{x∈S : F(x)∈t ℚ*^ℓ} ≤ N^(.4+o(1)).                    (3)

If the class occurs choose t=F(x₀), of polynomial height. For sufficiently large ℓ depending only on the degree and height bound, a rational ℓ-th root of F(x)/t has numerator and denominator at most N^(C′/ℓ), and each root gives only boundedly many x. For each remaining fixed prime ℓ use the [rational lift result](falsify-covers.md) on tY^ℓ=F(X) after clearing denominators. The curve is absolutely irreducible. A valuation of F not divisible by ℓ forces degree ℓ on adjoining an ℓ-th root over ℂ(X), and the numerator and denominator of F are coprime. This proves (3). For linear centers one may instead use only the [one-sided quadratic theorem](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md) for ℓ=2 and ordinary polynomial compression at larger fixed ℓ.

Fix d coprime to e(F). For independent uniform x,y∈S with both outputs nonzero and finite, put r=F(x)/F(y). The pair kernel at p≡1 mod d equals

    d 1_{r a d-th power mod p} − 1

when both values are finite and nonzero modulo p. At O(1) band primes per pair the formula may be ignored at cost O(d/J). Global poles and zeros contribute zero. If [L:k]=d, (2) gives cancellation of the main terms exactly. The mean over all band primes with the indicator of p≡1 mod d retained is O(d P^−1/32 log² N+d/J).

When [L:k]=m<d, the group over k acts on α by a subgroup of order m in the d-th roots of unity. Thus α^m∈k, so r is an ℓ-th power in k for some prime ℓ dividing d/m. For odd ℓ this forces r∈ℚ*^ℓ. Otherwise some rational prime valuation of r is not divisible by ℓ, so a real ℓ-th root has degree ℓ by ramification. This root lies in k since k contains the ℓ-th roots of unity. Its field is real and not normal, impossible inside an abelian extension. For ℓ=2 at most 1+2^(ω(d)+1) rational square classes occur. Each nonsquare gives a distinct quadratic subfield of k per class and the number of quadratic characters of (ℤ/d)* is at most 2^(ω(d)+1) by CRT.

Fixing y and applying (3) separately to each prime and each allowed class gives exceptional-pair probability ≤N^(−.09+o(1)), uniformly. The kernel is bounded by d. Summing proves (1).

The result excludes constructions requiring even one such missing coset on a positive fraction of band primes. An arbitrary complementary pair of supports need not miss one. The unresolved step would require deriving a restricted algebraic pattern from the actual prime table, or extending the method to shifts varying over the entire field.

For the pair-kernel check take 2≤d≤12, odd primes p<100 with d dividing p−1 and every nonzero ratio g^j for a primitive root g. Compute the sum of exp(2πi j k/d) over 1≤k<d and compare with the direct power-residue test. All 4,020 cases agreed within 4·10^−13. This checks the local identity only.
