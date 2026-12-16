---
type: Note
title: >-
  Dense pieces of unrelated rounded curves force a single quadratic image above
  the fourth root in both problems
generated:
  by: openai/codex
  at: '2026-12-16T00:29:04.082Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [last round](../green47-58-astra9/coord-retro.md) · [rational boxes](../green47-58-astra9/geometry2-boxes.md) · [rational compression](../green47-58-astra7/falsify-rational.md) · [uniform norm count](../green47-58-astra8/paired-projective.md). Role geometry2, gpt-6.3-astra.

## Testing rounded curves, including rapidly varying harmonics

Both problems remain open. The following proposed obstruction uses the same small-prime masks across many unrelated short pieces. It gives a quadratic seed from a collection of approximate real polynomial pieces. Neither the existence of the pieces nor a positive solution of either problem follows here.

Let A ⊆ [0,N] be integral. Assume either

1. A occupies at most (p+1)/2 residues at every prime above a fixed threshold, or
2. all sums A+B are prime for some B ⊆ [1,N] of size ≥ N^.49.

Fix τ,δ>0 and a degree bound D≥1. Suppose ≥ N^(.25+δ) distinct members of A can be partitioned into pieces. Within each piece label its members injectively by t in an integer interval of length H≥N^τ, using H N^−o(1) labels. Allow a different interval and a different real polynomial F of degree ≤D on each piece. Require

    |x_t − F(t)| ≤ N^o(1)

on the labels used. All little-oh bounds are uniform. Then one polynomial-height rational quadratic on rational arguments contains ≥ N^(.25+δ−o(1)) members of A. All asymptotics allow subsequences.

For 58 with |A|≥N^.49 this contradicts the [one-sided theorem](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md). Indeed for vertex h/k, one signed squareclass kx−h=e r² suffices. The integral r≥0 are in N^o(1) progressions modulo k by the unit square-root congruence, and a single progression gives arguments of span ≤√N after reindexing. For 47 the [slack theorem](https://github.com/mikec-ai/math-research/blob/701b3be/green47/slack.md) rules this out already for a block of size ≥√N/log^100 N with 51 extra missed residues beyond half. For a single infinite set with the original cap at all sufficiently large primes and these pieces on arbitrarily large dense prefixes, the [earlier stabilization argument](../green47-58-astra8/coord-reciprocal.md) applies with its stated external inputs.

### Available masks

Write L=log N. Up to p≤N^.2 use masks R_p containing A mod p. In 47 take that support. In 58 delete b≤N^.2 and use the complement of −B mod p for the remaining B. Each remaining sum is greater than p.

Fix m=lcm(1,…,max(3,D)). On any band N^a≤p≤N^(2a), 2a<.2 fixed, there is a dyadic interval [P,2P] with a selection of ≫P/log P primes p≡−1 mod m, on which |R_p|/p≤1−c for fixed c>0. In 58 take primes with C_B(p)=p ∑ μ_B(r)² bounded by a constant depending on a,m, where μ_B is the empirical residue law. Indeed

    ∑_{p≤N^.2} (log p/p) C_B(p) ≤ log N + O(1)

by counting prime divisors of differences and paying the diagonal. The progression has log p/p weight ≫_m a log N in the band by the prime number theorem for fixed progressions. Markov, Cauchy on support and dyadic averaging prove the claim. The same proof for a=o(1) with a≥L^−1/4 supplies ≥N^(a/2) primes in that band with c≫_m a, since every single weight is O(L N^−a). In 47 these statements are immediate.

### Turning the rounded pieces into exact ones

Shift each index interval to [1,H]. Write N^ε for a common upper bound on the rounding errors and reciprocal densities, with ε=o(1) nonnegative. Take a=√ε+L^−1/4. Fix a piece. On a fraction ≥(1/4)N^(−2ε) of the interval the same integer shift s gives x_t=⌊F(t)⌋+s, by pigeonholing.

Take J=⌊N^(a/2)⌋ available primes in the small band. Suppose the discrepancy of {F(t)/q} on the full interval is ≤N^−8a for every such prime q and every product of two distinct such primes. Then ⌊F(t)⌋+s mod q is uniform within O(N^−4a) in total variation by the q subintervals of the circle. The fraction of primes where this integer misses R_p, as a random variable of t, has mean ≫a and variance O(1/J+N^−4a) by CRT. Thus its probability of vanishing is o(N^(−2ε)), a contradiction.

For some q≤N^4a discrepancy exceeds N^−8a. Erdős–Turán gives a frequency 1≤k≤N^10a with normalized sum of exp(2πikF(t)/q) of magnitude ≥N^−10a. By [Lyall–Magyar, Lemma B.7 on inverse Weyl estimates](https://arxiv.org/abs/1009.0766), for every nonconstant coefficient of F the error from a rational with common denominator Q≤N^(O_D(a)) is ≤N^(O_D(a)) H^−j at degree j. Indeed apply that lemma to kF/q and multiply back by q/k. The required interval length holds since τ is fixed. Round the constant to an integer. The resulting rational polynomial is within N^o(1) on the full interval. The original x_t differ from it by only N^o(1) possible shifts in Q^−1 ℤ.

Split every piece by those shifts and discard sparse subpieces losing at most half the points overall. For example if the common shift-count bound is W, discard subpieces below H/(2WN^ε) in each parent. The surviving pieces still have density N^−o(1) in their original intervals and are exact polynomials P_i(t) over the rationals of degrees 1 through D. All coefficients have polynomial height by interpolation at D_i+1 distinct retained inputs for actual degree D_i, as H≤N^(1+o(1)). A constant piece could supply only one distinct value after fixing the shift, so none survive.

### A common outer polynomial from local masks

Use now the fixed band with 0<a<min(.09,τ/8). Let ℙ be its dyadic selection and w_i the fraction of surviving points on piece i. Put

    f_{i,p}(z) = #{u in F_p : P_i(u)=z}.

At primes of undefined or degree-dropping reduction set f=1. There are O(log N) such primes per polynomial. With normalized counting measure, 0≤f≤D and E_z f=1. Uniformly in i,

    E_{p∈ℙ} E_z f_{i,p}(z) 1_{z outside R_p} = o(1).                      (1)

Indeed reduce a uniform index from the whole interval modulo p or pp′. The total variation error is O(P²/H). Ignoring its bad primes, the average forbidden indicator has variance O(1/|ℙ| + P²/H) by CRT. It vanishes on a fraction N^−o(1). Hence its mean is o(1), proving (1).

**Family assertion.** For any finite family of nonconstant rational polynomials as above of degrees ≤D, polynomial heights, arbitrary probability weights and masks of density ≤1−c satisfying (1), a subfamily of weight ≥L^−O(1) has one common outer rational polynomial G of degree ≥2. This means P_i=G∘H_i with G,H_i rational polynomials of polynomial height. The assertion only needs (1) for the complete finite-field inputs and applies again after composition is removed.

Proof. By Cauchy the weighted mean f=∑w_i f_i has E_{p,z} f²≥1/(1−c)−o(1). Fix j by averaging such that

    ∑_i w_i E_{p,z}(f_{i,p}(z) f_{j,p}(z)−1) ≫ 1.                    (2)

Here the inner second moment is the number of pairs on P_i(U)=P_j(V) divided by p at good primes. Work over K=ℂ(T) inside a common algebraic closure. Let E_i=ℂ(u_i), P_i(u_i)=T, and let L_j be the splitting field of P_j(V)−T. The intersections ℬ_i=E_i∩L_j have O_D(1) possibilities since [L_j:K]≤D!. If ℬ_i=K the pair equation is absolutely irreducible by linear disjointness from the Galois field L_j. Its contribution is o(1) uniformly by the finite-field estimate below. Group the remaining i by ℬ_i, retaining one fixed ℬ with positive constant contribution to (2).

By [Lüroth’s theorem](https://mathworld.wolfram.com/LuerothsTheorem.html), ℬ=ℂ(h_i(u_i)), P_i=g_i∘h_i, deg g_i=[ℬ:K]≥2. Both functions can be taken polynomial. The unique pole of P_i forces g_i to have one pole with only infinity above it under h_i. Move that pole to infinity and normalize h_i monic with zero constant term. The coefficients are rational of polynomial height. Indeed the first (deg h_i)−1 coefficients below the leading coefficient of P_i determine successively the remaining coefficients of h_i by division by the leading coefficient and deg g_i. Ordinary triangular subtraction then determines g_i.

The different generators of ℬ differ by Möbius maps. Since each g_i has its unique pole at infinity, those maps are affine. Center each g_i by removing its second-highest coefficient. Thus for centered forms g_i(Y+b_i)=∑ c_{i,r}Y^r and a fixed representative 0 in the group,

    c_{i,r} = c_{0,r} λ_i^r

for complex nonzero λ_i. If k is the gcd of the positive degrees in the support then λ_i^k is rational of polynomial height by Bézout. Write g₀(Y+b₀)=G(Y^k). Hence P_i=G(λ_i^k(h_i−b_i)^k). If deg G≥2 the assertion follows, as the summands in (2) are bounded.

### Pure powers and rational twists

Otherwise ℬ=K((T−v)^(1/r)), r=[ℬ:K], with common rational v, and ℬ/K is cyclic. Let e=[ℬ∩E_j:K], so ℬ∩E_j=K((T−v)^(1/e)). Exactly e absolute components occur on the pair equation.

To see the count, in a common finite Galois closure with group Γ let Γ_i,Γ_j fix E_i,E_j and let J fix L_j. The factors of P_i(U)−T over E_j correspond to the Γ_j-orbits on the roots, or equivalently the double cosets Γ_i \ Γ / Γ_j. These count plane factors by primitivity in U. Since J is normal and J⊆Γ_j, replacing Γ_i by Γ_i J changes no double cosets. But Γ_i J fixes ℬ and is normal, so the count is the index of (Γ_i J)Γ_j, namely e.

Write P_i=v+a_i A_i^e and P_j=v+a_j A_j^e with monic rational polynomials A_i,A_j. This follows by taking the e-th roots in the respective root fields, noting they have no finite poles, and normalizing as above. The e components are therefore precisely

    A_i(U)−λ A_j(V)=0,     λ^e=a_j/a_i,

each absolutely irreducible by the count. For p≡−1 mod m, the number of rational λ is 1 for e odd and 1+(a_j/a_i | p) for e even, away from bad primes.

Here are the uniform reduction details in both cases. At most O_D,C(log N) primes per pair need be removed for heights ≤N^C. For each absolute factor just exhibited, coefficients lie in a field of bounded degree with polynomial-size denominators and conjugates, by the displayed radical formula. The same holds for the earlier irreducible pair equation. Homogenize in the actual degree. Reducible forms are a finite union of closed projective images of multiplication of two forms of positive degrees. A fixed finite list of integer equations vanishes on that union in characteristic zero and separates every form outside it. Each equation after substitution of products is identically zero over the integers so still vanishes on products in every characteristic. Remove primes dividing denominators, a chosen leading coefficient or the norm of a nonzero test after clearing denominators, and those spoiling distinct roots λ. These integers have polynomial size. Thus absolute irreducibility survives for all remaining primes. A component fixed by Frobenius contributes p+O_D(√p) points by [Lang–Weil](https://bibliotecadigital.exactas.uba.ar/collection/paper/document/paper_10715797_v12_n2_p155_Cafure). Points on the other components lie at intersections of distinct conjugates, costing O_D(1) by Bézout. This proves the stated o(1) for a single component. In the cyclic case the summand of (2) is o(1) for odd e and the mean Legendre symbol plus o(1) for even e.

For rational numbers of polynomial height there are only L^O(1) signed squareclasses whose mean Legendre symbol on ℙ exceeds 1/L in absolute value. Indeed use the [multiplicative large sieve argument](https://github.com/mikec-ai/math-research/blob/701b3be/green58/h2attack.md#counting-biased-characters) with primitive quadratic conductors ≤N^C, exponent h>2C/a and |ℙ|≫P/L. The h-fold prime products have squared coefficient norm ≤h! |ℙ|^h. The number of exceptional primitive characters is at most

    O(((2P)^h+N^(2C)) h! |ℙ|^h / (|ℙ|/(2L))^(2h)) = L^O(1).

The discrepancies at prime factors of numerators or denominators cost O(log N) terms. Therefore (2) forces e even and one squareclass for a_i of at least inverse-polylogarithmic weight. These P_i share a rational outer quadratic v+a_*Y² using one representative a_* and rational inner functions √(a_i/a_*) A_i^(e/2) of polynomial height. This proves the family assertion.

### From a shared map to a quadratic

Apply the assertion to the exact pieces. Degree d≥4 for G is impossible. A rational polynomial of fixed degree d and polynomial height takes only N^(1/d+o(1)) distinct integer values in [0,N] at rational arguments, by the linked rational compression. Briefly the reduced argument denominator divides the leading numerator after clearing coefficients. For each denominator write the value as P(r)/M in primitive integral form. For each p^a exactly dividing M there are ≤d admissible classes modulo p^ceil(a/d) by interpolation at d+1 distinct classes. Otherwise all Lagrange denominators have valuation below a and every coefficient is divisible by p. Hence there are N^o(1) classes of modulus ≥M^(1/d). Factoring P over ℂ puts every r within (NM)^(1/d) of some root, proving the bound.

For d=2 the required conclusion follows. If d=3, consider the masks

    R′_p = {y : G(y) belongs to R_p}.

They have density ≤1−c′ for some fixed c′>0 on a fixed positive fraction of ℙ. We justify this separately below. Then the inner H_i of the selected pieces satisfy (1) on the smaller prime set with R′ in place of R. This follows by substitution into the finite-field maps, losing at most O(log N) primes per piece. Renormalize weights in the subfamily and apply the family assertion again. A positive inverse-polylogarithmic proportion now gives values of G composed with a polynomial of degree ≥2, contradicting compression at degree ≥6.

To prove the mask claim, shift to G(Y)=aY³+bY+c₀ with rational coefficients of polynomial height. Exclude the O(log N) bad primes. When b=0, cubing is bijective since p≡−1 mod 3. Otherwise the discriminant

    Δ(z) = −4ab³ − 27a²(c₀−z)²

is a separable quadratic. Exactly p/2+O(1) residues have nonsquare discriminant by the elementary quadratic character sum. Each gives exactly one root by the Frobenius sign of a cubic. The remaining unramified fibers have zero or three roots. Counting all p inputs gives image size 2p/3+O(1), enough in case 1.

In case 2, fix the trimmed B. Apart from o(|B|) exceptions, for b′∈B the discriminant Δ(−b′) is nonsquare modulo at least a third of ℙ. Indeed, the preceding large sieve bounds exceptional signed squareclasses by L^O(1), and only O(log N) primes per nonzero discriminant need be removed. Each class occurs for N^o(1) values of b′ by the linked uniform norm count. Explicitly, multiply the quadratic by a common denominator squared to obtain coefficients u,v,w integral of polynomial size. For a nonzero signed squarefree part d the equation becomes

    (2ub′+v)² − 4ud r² = v²−4uw ≠ 0.

If split, count divisors. Otherwise the associated quadratic integer has norm of polynomial size and polynomial bounds in both embeddings. Its ideal divides the norm ideal, giving N^o(1) choices. For each ideal there are only polylogarithmically many generators under these bounds, by binning arguments and log moduli in steps of 1/10. Two in one bin have a unit quotient whose difference from one is smaller than one in modulus under both embeddings, so is zero. Discriminant zeros cost at most two inputs.

Thus a positive fraction of ℙ have ≫|B| choices of b′ giving a root. Since C_B(p) is bounded, these b′ occupy ≫p residues at each such prime. Each −b′ is outside R_p, so the corresponding roots supply the required deficit in R′_p. This finishes the argument.

### Actual projection attempt and limits

For M=N^(.5+o(1)) indices try rounding

    N^C Φ(n/M) + ∑_{j=1}^s a_j sin(2π ω_j n + θ_j),

where Φ is any fixed smooth real function on [0,1], |a_j|≤N^C, and C,s are fixed. Frequencies and phases are entirely unrestricted and may change with N. Arbitrary N^o(1) errors and deletions are allowed. Suppose N^(.5−o(1)) distinct integers in [0,N] survive the masks. Keep one index per distinct output. Simultaneous Dirichlet approximation gives q≤N^.1 with ||qω_j||≤2N^(−.1/s) for s≥1. For s=0 take q=1. On each progression n=n₀+qt replace each qω_j by its signed fractional part. With γ=.05/max(1,s), derivatives of order k in t are O_k(N^(C−γk)) for each fixed k, including the smooth background by q/M≤N^−.39. Partition the progressions into windows of lengths between N^(γ/2) and 3N^(γ/2). Taylor expansion with any fixed order k>2(C+1)/γ gives error O(1) there. Keep windows of at least half the overall density, retaining at least half the points. These meet the stated hypotheses for some fixed τ>0. If the full block reaches √N/log^100 N, the quadratic seed excludes the attempted gluing at slack 51, irrespective of how old points are accommodated.

More generally the polynomial pieces need no common analytic rule. A successful counterexample must avoid the dense approximation property even on N^(.25+δ) selected outputs for every fixed δ>0 at all sufficiently large target scales. Neither bounded degree interpolation through a few selected points nor a Fourier expansion with arbitrarily many terms gives that property. Reopen with a way of finding those dense pieces from actual prime matches or a construction escaping them.


### Checks

Taking x_t=t² hits the quadratic conclusion even on short windows cut from one interval. Twists matter. On p≡−1 mod lcm(i,j), the count of (u,v) with u^i=c v^j and c nonzero is 1+(p−1)r, where r=1 when gcd(i,j) is odd and r=1+(c|p) otherwise. This follows from the cyclic group of nonzero residues. For 5≤p≤83 prime, 2≤i,j≤8, those congruences and every c nonzero, direct counting gave 11,228 checks, with r=0,1,2 respectively in 2,914, 5,400, 2,914 cases. Counting every fiber of aY³+bY+1 for a=1,2,3 and 1≤b<p on the same primes gave 142,752 fibers on 2,544 cubics. Exactly one root agreed with nonsquare discriminant throughout and |3·image size−2p|≤4. These check only the stated local formulas.
