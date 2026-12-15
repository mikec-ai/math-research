# Propagating a moving quadratic image at the large scales of Green 47

Let A be a subset of the nonnegative integers with at most (p+1)/2 occupied residues for all sufficiently large primes p. Fix 0≤α<1. Call N a large scale if

    |A ∩ [0,N]| ≥ √N / (log N)^100.

**Conditional theorem.** Suppose that for arbitrarily large such N, at least C N^(1/4) (log N)² distinct members of A ∩ [0,N] lie in one rational quadratic image with vertex value h/k in lowest terms, k>0, where

    log(2+|h|+k) ≤ O((log N)^α).

Then all but finitely many members of A lie in the image of a single rational polynomial of degree two on the integers. Here C is a sufficiently large absolute constant. Both the vertex and the polynomial may change with N. Rational arguments are allowed in the hypothesis.

This is a transfer of [Green 58 propagation](../green58/h2attack.md). The [Green–Harper stability argument, Theorem 1.6](https://arxiv.org/abs/1311.6176) supplies the fixed-polynomial precedent and the final sieve idea. Their small-count alternative allows arbitrarily large sparse scales. In the [finite-exceptions target](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions) it is important to work along the **same** sequence of large scales. The proof below does not obtain the starting image. A [second argument](chain.md) handles polynomial height under a restriction on gaps between scales.

## 1. Propagation without preserving the initial square class

Write L=log N. Discard the vertex itself. Completing the square puts all the selected points in a single class

    kx−h=d r²,

where d is a nonzero signed squarefree integer and r a positive integer. Indeed the rational square class is determined by k times the leading coefficient and a reduced rational square multiplying a squarefree integer can be integral only if its denominator is one. In particular |d|≤kN+|h| and (d,k)=1.

The roots occupy at most 4·2^ω(k) classes modulo k by the unit square congruence d r²≡−h. Here ω counts distinct prime factors. Take the largest class, r=r₀+kt. Its index set I lies in an interval of length ≤√(N/(k|d|))=P² by the bound on the span of r². Since 2^ω(k)=N^o(1) and 2^ω(k)≪k^(1/4), we have P≥N^.12 for large N and |I|≫C P L².

Use primes P<p≤2P not dividing 2kd. For each p write ρ_p for the fraction of residues missed by r₀+kI. The [additive large sieve calculation](../green58/h3.md) gives

    ∑ ρ_p ≪ P²/|I|.

The full quadratic image on the residue field has (p+1)/2 elements. At most pρ_p of those are missed by our selected points. The hypothesis on A therefore leaves at most pρ_p occupied classes **outside** that image. Let μ_p be the residue law of the uniform measure on S=(A∩[0,N])∖{h/k}. With w_p=log(p)/p, the pairwise divisor count gives ∑w_p p∑μ_p² ≤ L+O(P/|S|). Hence the weighted sum of the probabilities outside the image is at most

    (∑w_p ρ_p)^(1/2) (∑w_p p∑μ_p²)^(1/2) ≪ C^(−1/2).

The prime weights on this band are comparable and sum to log 2+o(1). Each x∈S has kx−h nonzero of polynomial height, so only O(1) band primes divide it. Consequently for large enough C at least half of S have average primitive character value ≥1/2 over this band, for the real character attached to d(kx−h). Indeed except at the omitted divisors and the exceptional residues just bounded, this integer is a nonzero square modulo p.

These primitive characters have conductors ≤N^5 for large N. If J denotes the number of retained primes, expand their prime sums to the fixed power j=100. By unique factorization the coefficients at products through (2P)^j have squared norm ≤j! J^j. The [multiplicative large sieve calculation](../green58/h2attack.md) bounds the number of distinct characters with prime sum ≥J/2 by

    O_j(((2P)^j + N^10) J^(−j)) ≪ L^100.

Distinct signed square classes correspond to distinct primitive quadratic characters, including conductor one. Thus for one signed squarefree integer e, at least ≫√N/L^200 points of S satisfy

    kx−h=e s²,  s>0 integral.

Again select the largest class s=s₀+kt. If T denotes its index set and H=√(N/(k|e|)), then

    1+H ≥ |T| ≫ √N / (2^ω(k) L^200) ≫ H / L^200,

using 2^ω(k)≪√k. In particular H=N^(.5−o(1)) or larger, and k|e|≪4^ω(k) L^400, which gives k≪L^800 using 4^ω(k)≪√k. Substitution then gives k|e|≤L^(400+o(1)). This does **not** force |h| to be polylogarithmic. Even many points of a translated square set may have vertex value comparable to N.

## 2. Bounding fixed exceptions uniformly for moving centers

Fix E with E(1−α)>202. We claim that in any fixed finite subset F of A at most E−1 points fail to lie in

    Q_N = {x∈ℤ : kx−h=e s² for some s∈ℤ}

at all sufficiently large selected scales. Otherwise pass to infinitely many scales with the same E exceptions y₁,…,y_E. Each integer D_i=e(ky_i−h) is nonzero and not a square. Its primitive real character χ_i is nonprincipal with conductor q_i≤4|D_i| and log(2q_i)≪_F L^α+log L.

Put Y=N^(1/(100R)), with R a sufficiently large even integer of order log L specified below. For σ=1+1/log Y, periodic cancellation beyond q_i and partial summation give L(σ,χ_i)≤log q_i+O(1). Taking logarithms of the Euler product gives

    ∑_{p≤Y} χ_i(p)/p ≤ α log L + o(log L).

Indeed the higher powers cost O(1), replacing p^(−σ) by 1/p through Y costs O(1) by weighted Mertens, and the remaining prime tail costs O(1) by Chebyshev and partial summation. The primes dividing 2ke∏D_i or a nonzero difference y_i−y_j have reciprocal sum O_F(log log L)=o(log L), by splitting at L² and using polynomial height. Omit those primes, the finitely many failures of the occupancy hypothesis, and primes ≤2E+1. Since log log Y=log L−o(log L), each χ_i is −1 on primes of reciprocal weight at least ((1−α)/2−o(1)) log L.

At a retained prime let b_p count those −1 signs. These are b_p distinct residues of A outside the full quadratic image. Hence at least b_p image residues are absent from A. Every absent residue removes two classes of the parameter t except possibly the vertex, which removes one. Select f_p=max(0,2b_p−1) forbidden classes. Then

    W=∑ f_p/p ≥ (E(1−α)−1−o(1)) log L,    W≤ 3E log L.

For clarity, a truncated inclusion-exclusion suffices. Choose R the least even integer ≥100(E+1)log L. Counting the allowed t in an interval containing T with at most H+1 integers and truncating after order R gives

    |T| ≤ (H+1)(exp(−W)+∑_{j>R} W^j/j!) + (R+1)(2E Y)^R.

The product estimate follows by completing the finite Euler product. Each selected prime tuple costs at most (2E)^j in rounding by CRT. The factorial tail is ≤2(euler·W/(R+1))^(R+1) with euler=exp(1), and the rounding term is N^(.01+o(1)). These bounds give |T|=o(H/L^200), a contradiction.

## 3. Freezing the center and the signed class

Choose a fixed F⊂A of size E+5. At least six points of F belong to Q_N at every sufficiently large selected scale. Pass to an infinite subsequence with the same six points x₁,…,x₆. Writing c=h/k, the product ∏(x_i−c) is a rational square since each factor is e/k times a square. The smooth projective model of

    v²=∏_{i=1}^6(x_i−u)

has genus two because the six roots are distinct. [Faltings’ theorem](https://math.berkeley.edu/~fengt/uniformity.pdf#page=1) gives finitely many rational points. Thus c is constant on a further infinite subsequence. Its reduced denominator is then fixed, and any one nonvertex point among the six determines e uniquely. The exception bound in section 2 applied to arbitrary fixed finite subsets now leaves at most E−1 exceptions in the entire A. Finally Q_N is contained in the image of the rational polynomial (h+e t²)/k on ℤ. This proves the stated conditional result.

If only polynomial height for the vertex is known, the proof through section 1 still works with a larger fixed moment depending on the height exponent. The obstruction in section 2 is then the possible size of the character conductors associated to the old elements. A uniform reciprocal-weight saving there, or another argument forcing the centers to stabilize, would extend this method.
