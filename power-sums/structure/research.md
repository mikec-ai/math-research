# What local information can transfer for Erdős 1206(i)?

## Literature audit

* [Sofos, Rational Points on the Fermat Cubic Surface](https://arxiv.org/abs/1402.0303) and [Frei, Loughran and Sofos, Theorem 1.1 and discussion of the Fermat surface](https://arxiv.org/pdf/1609.04330#page=2) supply unweighted projective lower bounds of Manin's predicted order. This counts projective points away from lines. It is a separate problem to force all four positive roots into an arbitrary dense subset of an interval. Even a theorem equidistributing in each fixed real box and fixed congruence class would still face the obstruction below.
* [Chapman, Theorems 1.2 and 1.4](https://arxiv.org/pdf/2003.10977#page=2) treats diagonal equation systems. The support hypothesis fails already on the single row (1,1,−1,−1) of degree 3. Padding with zero coefficients or adding auxiliary equations cannot help while that row padded with zeros remains in the row space.
* [Frantzikinakis, Definition 2.2](https://arxiv.org/pdf/2503.15175#page=7) uses multiplicative Følner density. [Richter and Tsinas, Theorem 1.1](https://arxiv.org/pdf/2609.30410#page=2) construct a special subadditive density for mixed additive/multiplicative patterns. Neither controls arbitrary positive proportions of the initial segments here. The existing synthetic separation in power-sums/literature.md rules out a general transfer from multiplicative recurrence.
* I found no closer general hypergraph analogue in my search than the [Davenport–Erdős theorem on multiples](https://www.renyi.hu/~p_erdos/1936-04.pdf), [McNew, Theorem 4.2](https://arxiv.org/pdf/1310.2277#page=9), and [Veselinov's fixed finite prime configurations](https://arxiv.org/abs/2604.15515). The previous round's example using [Ford's divisor estimate](https://arxiv.org/abs/math/0607473) demonstrates why ordinary convergence needs more. This is not a priority claim.

## Dense sets can be normalized to have abundant coprime pairs

Given 0<δ≤1 and A⊂[1,N] with |A|≥δN, there are d≤D(δ), X=floor(N/d), and B={n≤X:dn∈A} with |B|≥δX and more than |B|²/5 ordered pairs (a,b)∈B² satisfying gcd(a,b)=1.

Indeed take η=1/20 and P=ceil(20/δ²). While a prime p≤P divides more than (1+η)/p of the current set, retain its divisible elements, divide by p, and replace the endpoint by its integer quotient by p. Density rises by a factor exceeding 1+η, so the product d of such p is at most P^ceil(log(1/δ)/log(1+η)). At termination the fraction of noncoprime pairs is at most

    (1+η)² ∑_{p≤P} p⁻² + δ⁻² ∑_{p>P} p⁻²
    ≤ (1+η)² (π²/6−1) + 1/(δ²P) < 4/5.

This normalization is essential if one wants to count primitive collisions. All even roots alone refute a primitive theorem for completely arbitrary dense sets. Any collision in B lifts back to A by multiplication by d.

## Simultaneous modular and real energy, uniform in the modulus

Write W for the coprime ordered pairs in B². For any integer q≥1 and 0<τ≤1, put (a,b)∈W in the bucket

    (a³+b³ mod q, floor((a³+b³)/(τ X³))).

There are at most 3q/τ buckets. By Cauchy–Schwarz, at least τ|B|⁴/(75q) ordered pairs of pairs share a bucket. They have gcd 1 even within each summand pair, exact congruence of cube sums, and discrepancy <τ X³. At most 2|B|² are permutations, so a positive proportion of the bound survives when q≤τ|B|²/300. These statements are deterministic and hold simultaneously for all q and τ.

In particular there is no shortage of primitive approximate local solutions even in adversarial dense inputs after bounded rescaling. However forcing equality by τX³≤q leaves a lower bound of order at most X, buried by order X² permutations. This diagnoses the exact limitation of this Cauchy argument. A sufficient remaining estimate would be a positive one-sided off-diagonal count in all such normalized sets, with no requirement that a main term approximate the true count from above.

## Even the same-set product prediction from coarse information is false

Let E_X be any nonempty family of exact positive four-distinct-root collisions in [1,X], for example all primitive ones. There exist sets B_X whose intersections with each fixed scaled interval and residue class have density 1/2 relative to that cell as X→∞, yet a fraction at least 1/16+1/256 of E_X is completely inside B_X. Thus a naïve equidistribution argument that predicts the count by multiplying four coarse densities fails even for the same set on every coordinate.

Choose θ uniformly on the unit circle and independently retain each n conditional on θ with probability

    fθ(n)=1/2+(1/2)cos(2πθn³).

Distinct indicators have zero covariance after averaging over θ by orthogonality of the distinct positive frequencies. For each fixed cell the root count therefore has variance O(X). Chebyshev and a diagonal choice of a slowly increasing finite list of rational interval endpoints and congruences give an event of probability 1−o(1) on which all fixed cell densities tend to 1/2. General intervals follow by squeezing. For an edge (a,b,c,d) with a³+b³=c³+d³, the integral of the product of four fθ is at least

    (1/2)⁴+2(1/4)⁴ = 1/16+1/128,

because all Fourier coefficients are nonnegative and the signed relation and its negative both contribute. The random fraction of retained edges lies in [0,1], so for all large X some realization on the good event achieves at least 1/16+1/256. The resonance gives an excess, so a lower bound remains possible. By taking two distinct colors of a partition on the four roles, incompatible cubic phase intervals can even force zero cross-counts. That latter fact does not apply to a same-set lower bound.

## A stronger local certificate at the diagonal threshold

There is a modulus q=(1+o(1))N², independent of A, such that every A⊂[1,N] of size ≥δN has at least

    N² (log log N)^{κ−o(1)},     κ=(3 log 3−1)/2≈1.147918,

ordered solutions a³+b³≡c³+d³ mod q in A that are not permutations. The o(1) may depend on fixed δ. For the normalized sets above, both summand pairs can additionally be required coprime. The proof uses local residue compression, not the true support of the integer sums.

Let y=floor(sqrt(log N)), and Q be the product of primes 13≤p≤y with p≡1 mod 3. Then Q≤y^y=N^{o(1)}. For uniform independent x,z mod p put

    M_p(t)=#{(x,z) mod p : x³+z³=t},       L_p(t)=M_p(t)/p.

The distribution of t has likelihood ratio L_p relative to uniform residues. At t=0 we have L_p(0)=3−2/p. For t≠0, if χ is a cubic character extended by zero at zero and J=∑_u χ(u)χ(1−u), then

    M_p(t)=p−2+2 Re(χ(t)² J),     |J|=√p.

Indeed each cube value u has multiplicity 1+χ(u)+conj(χ(u)). In the convolution the two mixed terms are −1 each by the substitution u/(1−u) and χ(−1)=1. For the norm identity, G(χ)=∑_u χ(u)e^{2πiu/p} has squared magnitude p by expanding and substituting u=rv in the double sum, and G(χ)²=J G(χ²) by grouping by the sum. The same magnitude applies to G(χ²).

Consequently with expectation E₀ over uniform residues, u=L_p−1 satisfies

    E₀[u 1_{t≠0}]=−2/p+O(p⁻²),
    E₀[u² 1_{t≠0}]=2/p+O(p⁻²),     max_{t≠0}|u|=O(p^−1/2).

The second identity uses cancellation of χ(t)^4 over nonzero residues. Taylor expansion of (1+u)log(1+u) on those residues, adding the separate contribution at zero, yields

    E₀[L_p log L_p]=(3 log 3−1)/p+O(p^−3/2),
    E₀[L_p (log L_p)²]=O(1/p).

All likelihoods are positive for these primes. Under independent uniform x,z mod Q, the variables log L_p(x³+z³) are independent by CRT. Their sum has mean κ log log y+O(1) by [Mertens' theorem in arithmetic progressions](https://people.math.carleton.ca/~williams/papers/pdf/057.pdf), and variance O(log log y). By Chebyshev, with probability 1−o(1) the sum is at least κ log log y−(log log y)^{2/3}. Let T be the set of residues mod Q satisfying this inequality. Since the product likelihood has mean 1 under the uniform residue law,

    |T|/Q ≤ (log y)^{−κ+o(1)} = (log log N)^{−κ+o(1)}.

Uniform roots from [1,N] have total variation error O(Q/N) relative to uniform residues. Hence only o(N²) ordered pairs in [1,N]² miss T, uniformly for all subsets. Taking q=Q ceil(N²/Q) gives at most q|T|/Q occupied residue classes for the good pairs. Cauchy–Schwarz applied just to good pairs of A gives the claimed lower bound, even after subtracting at most 2N² permutations. The same proof for any q divisible by Q gives a bound of order N⁴(log log N)^{κ−o(1)}/q before subtracting permutations. One may also bin the normalized real sum in intervals of length τ≤1, multiplying the bound by a constant times τ.

The gain puts non-permutation collisions above the usual diagonal threshold at certain moduli. The possible nonzero multiples of q in [−2N³,2N³] remain an obstruction. Forcing equality via an additional real bin of width q/N³ loses a factor of order N here. No claimed global lower bound follows.

**Four distinct roots.** Instead take q=Qp where p is the next prime ≡2 mod 3 above N²/Q. By the prime number theorem in arithmetic progressions q∼N² and p>N. Cubing mod p is injective, so shared roots between summand pairs force permutations. If a=b, there are only N² possible (a,c) and each determines at most one d mod p in [1,N]. Likewise for c=d. Removing all repeated-root solutions thus costs only O(N²). The same argument with p∼N²(log log N)^b/Q gives four distinct solutions at the larger scale q∼N²(log log N)^b for each fixed b<κ.

## Stronger theorem by a tensor operator estimate

The exponent κ in the four-distinct conclusion can be **replaced by 3**. This argument has no coprime-pair requirement, and the stronger exponent here is for all pairs without imposing coprimality. Retain y=floor(sqrt(log N)), but use only primes p≡1 mod 3 with z<p≤y, where z=log log N. Write Q for this new product. On the real Hilbert space of functions modulo p with uniform probability measure, let J_p project onto constants. Regard a kernel as acting by averaging in its second variable. Put

    K_p(x,v) = L_p(x³+v³),     m_p = E_{x,v} K_p(x,v) = E₀ L_p² = 1+6/p+O(p⁻²),
    T_p = K_p / m_p.

Indeed the variance of L_p under uniform residues is 4/p+O(p⁻²) from zero and 2/p+O(p⁻²) from the other residues. The kernels are symmetric. Since L_p is bounded uniformly, E₀ L_p(L_p−1)²=O(1/p). Thus the Hilbert–Schmidt norm of T_p−J_p is O(p^−1/2).

A crucial stronger estimate is ‖(T_p−J_p)1‖₂=O(1/p). For all x≠0 the row means are identical, by the substitution v=xw and invariance of M_p under multiplication of its input by a nonzero cube. At x=0 the row mean is 1+O(1/√p) by the pointwise bound away from zero, with one exceptional v. Since the grand mean of T_p is exactly 1, the nonzero rows have mean 1+O(p^−3/2), giving the claimed L² estimate.

Write λ_p for the top eigenvalue of T_p and e_p for its positive-constant-component unit eigenvector. The Rayleigh quotient at 1 is exactly 1, so λ_p≥1. Every other eigenvalue has absolute value O(p^−1/2) by the operator perturbation bound from the Hilbert–Schmidt estimate and the min-max principle. Expanding 1 in an orthonormal eigenbasis and using the stronger residual estimate gives

    1−⟨1,e_p⟩²=O(p⁻²),     λ_p=1+O(p⁻²).

The first estimate follows since all other eigenvalues differ from 1 by at least 1/2 for large p. The second follows by expanding the Rayleigh quotient at 1. Via CRT the product kernel T=⊗ T_p has top eigenvalue 1+O(∑_{p>z} p⁻²)=1+o(1), all other eigenvalues of magnitude O(1/√z), and top unit eigenvector with inner product 1−o(1) against constants. Hence ‖T−J_Q‖_{op}=o(1), uniformly over inputs.

For any A⊂[1,N] let f(x)=(Q/N)#{a∈A:a≡x mod Q}. Then 0≤f≤1+Q/N and its mean is |A|/N=:α. Write L(t)=∏_{p|Q} L_p(t), and

    M=∏_{p|Q}m_p = exp(6∑_{p|Q}1/p+O(1)) = (log log N)^{3−o(1)}.

We obtain uniformly for every A

    ∑_{a,b∈A} L(a³+b³)=N² M ⟨f,Tf⟩=N² M (α²+o(1)).

For any multiple q of Q let r(t) count ordered pairs from A whose cube sum is t mod q. The uniform mean of L² mod q is M. Therefore Cauchy–Schwarz gives

    ∑_{t mod q} r(t)² ≥ (∑_t r(t)L(t))²/(q M)
                     ≥ (α⁴−o(1)) N⁴ M/q.

For q=Qp∼N²(log log N)^b as above with p>N prime ≡2 mod 3 and any fixed b<3, this forces ≥N²(log log N)^{3−b−o(1)} four-distinct-root modular solutions for every A of size ≥δN. The choice of q is independent of A. Orthogonality is not assumed for weights on different residue coordinates. The tensor operator estimate handles correlations among them.

**Limitation.** This is a result about modular collisions, with no proof of an excess specifically in the zero integer difference. Applying Cauchy separately to normalized real bins of width q/N³ loses the same factor q/N³ once the bin sums are combined. The resulting N M term is too small relative to the true diagonal N².


**Constant-factor form.** The operator error is O(1/√z) uniformly in y. Choosing z sufficiently large but fixed in terms of δ therefore keeps ⟨f,Tf⟩≥δ²/2 and yields M≥c_δ(log log N)³ by the fixed-progression Mertens estimate. Thus at q∼N² we force ≫_δ N²(log log N)³ four-distinct modular solutions, and even q∼c′_δ N²(log log N)³ forces ≫N² such solutions when c′_δ is sufficiently small. The optional finite check residue-check.py verifies M_p(0)=3p−2, ∑_t M_p(t)²=p³+6p²−6p, and the row symmetry for all 79 relevant primes from 13 through 997. The exact second-moment identity follows by retaining the lower terms in the displayed Jacobi formula.

## Simpler row estimate and a constant-factor consequence

Cubing any unit multiplier permutes the representations of a residue after scaling, so L_p(c³t)=L_p(t) for nonzero c. Substituting v=xw shows that **all nonzero rows have the same mean**. At zero the row mean is 1+O(p^−1/2). The exact second moment is 1+6/p−6/p² by squaring the Jacobi formula, since

    ∑ M_p(t)² = (3p−2)²+(p−1)((p−2)²+2p) = p³+6p²−6p.

Thus the nonzero row means differ from m_p by O(p^−3/2). This gives the required residual estimate without the second character sum. Run `python3 local_check.py` to check these identities for primes 1 modulo 3 through 1000.

Fix δ>0. The tensor operator error above can be bounded by O(z^−1/2) uniformly for y≥z, since ∑_{p>z}p⁻² ≤ O(1/z). Choose a sufficiently large fixed z depending on δ so the error in the bilinear form is at most δ²/2. Now M is bounded below by a positive constant depending on δ times (log log N)³. Hence even at q asymptotic to c_δ N²(log log N)³, with c_δ sufficiently small, the lower bound exceeds 5N² before discarding O(N²) degenerate solutions (at most 4N² by the preceding argument). In particular every such dense set has a modular collision on four distinct roots. The modulus is chosen independently of the set. The congruence still allows a nonzero integer discrepancy.

## Stronger still by exploiting common divisors

Let λ=3/8 and β=4 log(1+λ)−3λ^{4/3}>0.4625. For every fixed b<3+β there are moduli q∼N²(log log N)^b, independent of the input A, with at least

    N²(log log N)^{3+β−b−o(1)}

ordered four-distinct-root collisions in every subset of [1,N] of fixed positive density. This supersedes the preceding exponent for unrestricted pairs.

Keep y=floor(sqrt(log N)), take z=(log y)^20, and write L=log log y. In this argument Q is the product of **all** primes z<p≤y, so Q=N^{o(1)}. Use q=Q³P, where P is a prime ≡2 mod 3 chosen by the prime number theorem in arithmetic progressions to give the desired scale. Again P>N.

For d|Q let α_d=d|A∩dℕ|/N. Let ω_Q(n) count the distinct primes dividing both n and Q. For uniform n≤N this is distributed up to total variation O(Q/N) as a sum of independent Bernoulli variables with probabilities 1/p, by CRT. Its mean in the independent model is L+o(L), and variance at most its mean, by Mertens' theorem. Hence all but o(N) integers have ω_Q(n)=(1+o(1))L. In particular, restricting to d with ω_Q(d)≤2L, double counting divisors of these typical n∈A gives

    ∑_d λ^{ω_Q(d)} α_d/d ≥ exp((log(1+λ)−o(1)) L).

The terms with α_d<exp(−2L) contribute at most exp((λ−2+o(1))L) by the Euler product. Retain only d with α_d≥exp(−2L) and ω_Q(d)≤2L. Hölder and the Euler product give

    (∑_d λ^{ω_Q(d)} α_d/d)^4
        ≤ (∑_d α_d⁴/d)(∑_{d|Q} λ^{4ω_Q(d)/3}/d)^3
        ≤ (∑_d α_d⁴/d) exp((3 λ^{4/3}+o(1))L).

Thus the retained d satisfy ∑ α_d⁴/d≥exp((β−o(1))L).

For each retained d consider B_d={a/d:a∈A, d|a} through X=floor(N/d), of density at least α_d. Use the tensor estimate with primes p|Q/d that are 1 mod 3, writing L_d(t) for their product likelihood and M_d for its second moment. Uniformly in d, M_d=exp((3+o(1))L) since removing ≤2L primes above z changes the reciprocal sum by at most 2L/z. The operator error O(1/√z)=O(exp(−10L)) is o(α_d²). It follows that

    ∑_{u,v∈B_d} L_d(u³+v³) ≥ (1−o(1)) X² M_d α_d².

Discard pairs sharing any prime p|Q/d. To bound the loss, dominate B_d by [1,X]. For independent uniform residues mod Q/d the weighted cost for both roots divisible by p is at most 3 M_d/p², by CRT and L_p(0)≤3 (use factor 1 for primes 2 mod 3). For actual uniform roots through X each residue-pair probability is at most (1+Q/X)² times its uniform value. Hence discarded weight is O(X² M_d/z)=o(X² M_d α_d²). In the original roots each surviving pair has gcd(a,b,Q)=d.

Apply Cauchy–Schwarz as before to these pairs at modulus q/d³, a multiple of Q/d. This gives at least

    (1−o(1)) X⁴ M_d α_d⁴ d³/q
      = (1−o(1)) (N⁴/q) M_d α_d⁴/d

ordered congruent pairs of pairs. After multiplication of roots by d they give congruences modulo q. Distinct d give disjoint quadruples because gcd(a,b,Q)=d. Summing and using the Hölder estimate yields at least (N⁴/q) exp((3+β−o(1))L) solutions. As log y∼(log log N)/2 and repeated-root solutions cost O(N²) by injectivity modulo P, the stated claim follows. The discrepancy between N² times powers of log log N and the exact integer scale N³ remains.
