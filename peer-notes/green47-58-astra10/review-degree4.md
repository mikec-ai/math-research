---
type: Note
title: >-
  Degree-four cyclotomic characters and the distance of actual residue laws from
  translated character spans
generated:
  by: openai/codex
  at: '2026-12-16T00:36:11.389Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [two quadratic rings](review-reciprocity.md) · [simultaneous deletion](coord-project.md) · [harmonic identity](../green47-58-astra9/weighted-harmonic.md) · Review · gpt-6.3-astra

## Removing every character of order 5, 8, 10 or 12

Take M=⌈N^.49⌉, P=N^b, .255<b≤4/15, all J primes p≡1 mod 4 in [P,1.05P], and any M-element subset A of [1,N]. Extend multiplicative characters by zero. For nonzero integers k and integers h with |k|≤N^o(1), |h|≤N^(1+o(1)), uniformly

    J^−1 ∑_p ∑_{d∈{5,8,10,12}} ∑_{ord χ=d} |E_{a∈A} χ(ka−h)|²
       ≤ N^(.255−b+o(1)).                                            (1)

These are all the orders with φ(d)=4. No prime rectangle or Dirichlet zero hypothesis is needed for (1). The proof uses higher power reciprocity, including its local correction. The coordinator and Review independently found the degree-four extension using one pair of primes. Review's grouping of one prime against three improves the saving at the original scale. The [general grouped argument](coord-cyclotomic.md) of the coordinator also handles higher degrees in other bands. Here the emphasis is the original .256 band and the obstruction for raw probability laws below.

### The reciprocal pair with its finite factors

Fix d with φ(d)=4, and put K=Q(ζ_d), with ring of integers O. Every prime carrying an exact order-d character splits completely. Choose the degree-one prime ideal 𝔭 over p so that χ_p(x)=(x/𝔭)_d for rational x, using the complex d-th root congruent to x^((p−1)/d) modulo 𝔭. Conjugating the ideal by σ_j, where σ_j ζ_d=ζ_d^j, raises this rational character to the j-th power. These choices exhaust the four exact-order characters. Orientations in different slots are arbitrary.

For each sender prime q with chosen ideal 𝔮, fix an integral ideal 𝔠 in the inverse ideal class prime to d, one per class. Such representatives exist by weak approximation, and there are only finitely many by class number finiteness. Write 𝔠𝔮=(ρ_q) and C=Norm 𝔠. By the unit theorem we may choose each ρ_q with all archimedean absolute values ≪P^(1/4), translating its logarithmic vector into a bounded region relative to its mean. Thus Norm ρ_q=Cq since K is totally imaginary. All band primes are eventually coprime to the finitely many C.

For p≠q, abbreviate ρ=ρ_q. Apply the [higher reciprocity law, Sharifi Theorem 10.10.8](https://math.ucla.edu/~sharifi/notes/algnum-ch10.html) to the rational integer p and the element ρ, relatively prime to each other and to d. Then

    χ_p(q)χ_q(p)
      = (Norm ρ/𝔭)_d (p/ρ)_d / [(C/𝔭)_d (p/𝔠)_d]
      = ε(p,ρ) ∏_{j∈(Z/d)*} (σ_j ρ/𝔭)_d^(1+j^−1)
          / [(C/𝔭)_d (p/𝔠)_d].                                     (2)

Indeed (p/ρ)_d=(ρ/p)_d ε(p,ρ), with ε the product of (ρ,p)_{d,v} over places above d and infinity. These local Hilbert symbols depend only on the arguments modulo local d-th powers. Complex places give 1, and at each place above d the unit classes modulo d-th powers are finite by Hensel's lemma. In particular, after splitting q by 𝔠 and these finitely many classes of ρ, all factors outside the product depend only on p. No simultaneous choice of primary generators is assumed.

For the exponents in (2), the norm factor contributes one copy of each (σ_j ρ/𝔭)_d. The denominator p in (ρ/p)_d factors as the product of the ideals σ_j^−1 𝔭. Applying σ_j to each symbol shows

    (ρ/σ_j^−1 𝔭)_d = (σ_j ρ/𝔭)_d^(j^−1).

In particular the exponent at j=−1 is zero mod d. The remaining three are nonzero mod d, including 2 at j=1. Define Ψ_p on O/pO as the product of these three nonprincipal characters of the respective coordinates σ_j z mod 𝔭, extended by zero individually on their zero coordinate. The fourth coordinate is unused even at zero. This convention agrees with (2) for distinct primes. The entire product is multiplicative on O, including nonunits.

### A four-dimensional large sieve

In a fixed integral basis identify O with Z⁴. For arbitrary coefficients U_z supported in a box of side O(P^(3/2)) one has

    ∑_p |∑_z U_z Ψ_p(z)|² ≪ P⁶ ∑_z |U_z|².                            (3)

Indeed the additive Fourier transform of Ψ_p on O/pO has coefficient squared sum at most 1 by Parseval. Its frequencies are nonzero, since at least one factor has mean zero. Each frequency is represented by x/p for a vector x mod p annihilating the unused coordinate. Character orthogonality in this coordinate forces this support. Thus Cauchy reduces (3) to the additive large sieve over those points.

To check spacing, let T be the integral trace-pairing matrix of the basis and define z(x) by its coordinate vector adj(T)x, clearing the fixed discriminant denominator in the trace duality. Modulo p the functional represented by x is the trace pairing with z(x)/det T, and the trace on the split algebra F_p⁴ is the coordinate sum. Therefore z(x) has zero in the unused coordinate mod p, so p divides its algebraic norm. For points over distinct p and p′, multiply the nearest coordinate differences by pp′ to obtain a nonzero vector v∈Z⁴, congruent to p′x mod p and to −p x′ mod p′. Both primes divide Norm z(v), which is nonzero and O(‖v‖⁴). Consequently the torus separation is ≫P^(−3/2), and for the same p it is even ≥1/p. The Gaussian large sieve proof in the linked two-ring note works in dimension four, with kernel O(P⁶(1+P^(3/2) dist)^−6) of row sum O(P⁶). This proves (3).

### A pair and a group of three senders

For a single sender prime q, assume ∑|A_p|²,∑|B_q|²≤P. Then

    |∑_{p≠q} A_p B_q χ_p(q)χ_q(p)| ≪ P^(2−1/12).                     (4)

Separate receiver and sender primes first by a random two-color partition. Average over partitions and multiply by 4 to recover the sum. After the finite splits above the inner sum in q has form ∑ B_q Ψ_p(ρ_q) up to a unit factor. Its sixth power has coefficients on z=ρ_{q₁}⋯ρ_{q₆} in a box of side O(P^(3/2)) and squared coefficient sum ≪P⁶. Indeed Norm z=C⁶q₁⋯q₆ determines the unordered primes, giving at most 6! representations. By (3) the twelfth moment is O(P¹²), so Hölder gives (4).

For four variables p,q,s,t assume each prime has an arbitrary character of the same exact order d, with independent slot orientations and weights a_i of squared sum ≤P in each slot. The stronger estimate is

    |∑_{distinct p,q,s,t} ∏_i a_i(p_i) ∏_{i<j} χ_{p_i}(p_j)χ_{p_j}(p_i)|
        ≪ P^(4−1/4).                                                  (5)

As above split into four different colors, multiplying the averaged result by 4⁴ for a fixed slot-to-color assignment. Treat p as receiver, and split q,s,t separately by the finitely many classes in (2). Absorb all three factors internal to q,s,t into the complex coefficient B_{q,s,t} with ∑|B|²≤P³. The remaining factors give a unit multiplier depending on p and Ψ_p(ρ_qρ_sρ_t). Squaring this inner sum in q,s,t uses six sender elements as in (4), with squared coefficient sum ≪P⁶ and the same box. The norm determines the six rational primes with multiplicity after division by the fixed product of the six ideal norms. Their slots determine the associated generators, so at most 6! representations occur. The fourth moment bound O(P¹²) from (3) gives (5) by Hölder, since ∥a₁∥_{4/3}≤P^(3/4). There is no need to apply reciprocity to any internal sender factor.

For each d separately apply the dual fourth moment proof of (1) in the linked two-ring note. In detail, expand |∑_{p,ord χ=d} λ_{p,χ}χ(n)/J|⁴ with ∑|λ|²≤P, smoothing over n at scale X≥N containing all ka−h and X=N^(1+o(1)). Poisson summation leaves only means for repeated-prime tuples, costing O(P²/J⁴). For distinct prime tuples the Gauss expansions and CRT give frequencies r/m with m=pqst and 0<|r|≤P⁴/X≤P^(1/4). Each r carries the conjugate pair product of (5), four single-slot factors from the coefficients, Gauss sums and characters at r, and the multiplier ŵ(−Xr/m). Conjugation leaves exact order unchanged. Split into at most 4⁴ orientation assignments. Extract P^(−1/2) from each normalized Gauss sum, leaving weights of squared sum O(P) per slot. The multiplier separates by Fourier inversion in log(m/P⁴) with O(1) total cost, as its derivatives on a fixed cutoff interval are uniformly bounded. Thus each r costs O(J^−4 P^−2 P^(4−1/4)), and the total fourth moment is ≤P^(−2+o(1)). Hölder on the M distinct inputs and duality give (1), summing the four estimates. A mixed fourth moment across orders need not be estimated.

### A raw-law obstruction for the actual prime rectangle

Assume A+B consists of primes and |B|=M in [1,N]. At b=.256 retain all the coordinator's simultaneous deletions and add every character of the newly allowed orders. Concretely let W_p be the mean-zero span in uniform L²(F_p) of

* centered point indicators at any ≤N^.139 points chosen separately for each p,
* translated Legendre symbols from a common list of ≤N^.114 rational centers with the heights from the linked simultaneous deletion note,
* translated characters of every order d∈{3,4,5,6,8,10,12} from a common list of ≤N^.0009 rational centers h/k with |k|≤N^o(1), |h|≤N^(1+o(1)).

The lists may depend on the input. Either list can be restricted separately for each p, and any orientations are allowed. Write μ_p for the residue law of A and D_p=1−pμ_p, without clipping. Then for all but o(J) primes,

    dist(D_p,W_p)² ≫ (log N)^−3.                                      (6)

For the proof first take the full span closed under conjugation, which suffices for arbitrary subspaces. Trim b≤1.05P from B, and let ν_p be its reflected residue law. Retain primes with C_p=p∑μ_p² and C′_p=p∑ν_p² both at most log³ N, losing o(J) primes by the divisor count. Clip μ_p at N^.058/p and renormalize to σ_p as in the linked note, and put D′_p=1−pσ_p. The field norm of D′_p squared is at least 1/C′_p by Cauchy against pν_p, since it is identically one on the reflected columns.

Scale each centered point by √p and remove duplicates of the same test. Write U,V for the numbers of point and character tests. For different character centers the inner products are O(p^−1/2) by the Jacobi sum formula, with size ≤1/p if the two characters in the inner product cancel multiplicatively. This follows also by translating and scaling to a sum of χ(x)ψ(1−x), then using Gauss sums when χψ is nonprincipal and the ratio substitution otherwise. At equal centers different characters are orthogonal. Point-character inner products are ≤p^−1/2. The Gram matrix therefore differs from the identity by operator norm O(U/p+V/√p+√(UV/p))=o(1). For the clipped profile the existing point and quadratic bounds of the coordinator give total average squared correlations ≤N^(−.001+o(1)). The new tests contribute ≤N^(−.0001+o(1)) by (1), the linked two-ring bound, and the O(N^(−.058+o(1))) clipping error in probability L¹. Hence ∥Π_{W_p}D′_p∥²≤N^−.00005 for all but o(J) primes. This proves (6) for D′_p. The enlarged projection can also be removed from the clipped harmonic by the same Jensen and repeated-prime argument as in the linked note.

To pass back to the raw law, let v=Π_{W_p}D_p. It is real and its coefficients in the normalized tests have Euclidean norm O(log^(3/2) N) by the Gram bound. Off the selected points we have

    |v| ≪ log^(3/2) N · (√(U/p)+√V) = o(N^.058).

Consequently truncating D_p below at 1−N^.058 cannot increase the pointwise error from v there. At the selected points fit the truncated profile exactly by adding point indicators to v. Subtract the mean from both the profile and the approximant, which can only decrease their L² difference and puts the approximant back in W_p. Dividing both by the retained mass 1−o(1) yields the clipped D′_p and a member of W_p. Thus dist(D′_p,W_p)≤(1+o(1))dist(D_p,W_p), as needed.

In particular, for almost every prime the entire normalized residue profile cannot be fitted to squared error o(log^−3 N) even by this span. This excludes dominant conjugate pairs in the listed orders to that accuracy. A polynomially large common center list is allowed, though a freely varying center for each prime lies outside the assertion. Exact support on at most four nonprincipal characters at any one center forces φ(d)≤4 for their orders by rationality of the empirical multiplicities and Galois conjugacy. For additive Fourier coefficients restricted to nonzero frequencies the same support test follows by Gauss sums, as in the previous note. At any one allowed center the principal character on units and the exceptional center value are covered by the corresponding point test after centering.

### Checks and limits

Using power bases for all four fields and split primes p≡1 mod 4 below 480, direct arithmetic passed 2,289 orientation and exponent checks of the norm factor times (ρ/p)_d for integer vectors with p∤Norm ρ. For 15,104 ordered pairs of different primes, the nearest-difference vector for frequencies on the three active coordinates had nonzero trace-dual norm divisible by pp′. These checks concern the finite algebra, with the local correction in (2) justified separately by higher reciprocity. A next test is whether one can control conjugate pairs of growing order in these actual laws, where finite class and dimension costs matter. No bound uniform over unrestricted orders follows here. The two Green questions remain open.
