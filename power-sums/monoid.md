# A finite monoid obstruction for Erdős 1206(i)

Fix δ>0 and K. Suppose the accepted roots n≤N are determined by an arbitrary subset of a finite monoid of order at most K applied to n by a completely multiplicative map. The monoid, map and subset may depend on N. If all monoids are aperiodic (each power sequence is eventually constant), then every accepted set of size ≥δN contains Ω_{δ,K}(N) vertex-disjoint cube collisions with four distinct roots. More generally it suffices that the divergent image states below act trivially after stabilization. This does not settle arbitrary groups or arbitrary dense sets.

## A sieve for allowed prime factors

Let E be any set of primes with convergent reciprocal sum. There exist distinct positive integers L₁,…,L₄ avoiding every prime of E with L₁³+L₂³=L₃³+L₄³. The ratio max/min can be taken arbitrarily close to 1.

Choose Q divisible by 6 and every prime up to 11. Choose a sufficiently large v≡1 mod 12Q such that v and u=v+12Q avoid every prime in E. Indeed the finite local restrictions have positive joint density bounded below by (12Q)⁻¹ times the positive product of 1−2/p over p in E not dividing 12Q. Among v≤V the tail p>P deletes at most 2V∑_{p>P,p∈E}1/p+2π(V+12Q), negligible by first taking P large then V large.

Put F=(u⁴+u²v²+v⁴)/3 and G=Q²(u²−v²)/4. For positive i,j near the same scale consider the four forms

    a± = u(F i²+G j² ± Qv³ij),  b± = v(F i²−G j² ± Qu³ij).

As in the conic proof in phase-barrier.md, a₊³+b₋³=a₋³+b₊³. At i=j they are distinct and positive with ratios as close to one as desired by taking v large. This persists in a box D≤i,j≤(1+η)D with fixed sufficiently small η>0.

Require gcd(i,j)=1 and no prime in E dividing the four values. For p|Q the pair (1,1) works modulo p because F≡1, G≡0 there. For p in E outside Q, both u,v are units, and the mixed coefficients are units. Each form then forbids at most two projective slopes. For finitely many primes the CRT density of allowed pairs, excluding (0,0) mod p for every tested prime, is bounded below independently of the cutoff by a positive product: the losses are at most p⁻²+8/p for p∈E outside Q, p⁻² outside E, with finitely many other positive local factors.

For gcd failures from primes >P, the count is O(D²/P+D log D+D), by summing (2D/p+1)² up to 2D. Among primitive pairs, those in any one slope class mod p have angles separated by at least p/(8D²), since distinct primitive positive vectors have nonzero determinant divisible by p. Thus at most O(1+D²/p) primitive pairs lie in that class. The forms are positive O(D²) with fixed implied constant C, so the total remaining loss is O(π(CD²)+D²∑_{p>P,p∈E}1/p), negligible as before. Therefore the simultaneous sieve succeeds.

## Transfer

If the conclusion fails take a sequence with disjoint packing o(N). Pass to fixed finite commutative monoid (restrict to the image), fixed acceptance set and maps stable eventually on each prime by diagonal extraction. Call a state frequent when the primes having this limiting image have divergent reciprocal sum. The union E of all other prime classes has convergent reciprocal sum. Choose a tuple avoiding E as above with maximum H. Its entries have only frequent factors, with these images also fixed along the sequence eventually.

For each frequent state select a finite pool of its primes above H such that all but δN/2 integers up to N are divisible by at least K+1 distinct primes in each pool. This is possible since for fixed pools divisibility converges to independent Bernoulli variables of means 1/p, with sum variance bounded by the mean and means arbitrarily large. For each surviving accepted integer n remove any one such prime p. Then m=n/p≤N/H and m contains at least K factors of each frequent state. By aperiodicity an additional factor in any such state does not change the image. Thus mLᵢ are all accepted. Each m comes from boundedly many n because the pools are fixed. Each output vertex lies in at most four dilations, proving the packing claim.

## Exact residual group condition

In a general monoid let e be the product over frequent states x of x^(K!), an idempotent. On a saturated product m with at least K factors in each frequent state, multiplication by e is identity. The elements ex generate a finite abelian group with identity e, since (ex)^(K!)=e. If a collision avoiding E has the same group image g at all four entries, the same proof applies. Remove a fixed multiset of frequent primes realizing g from n, adding K! factors of one frequent state to ensure the removed product exceeds H. Increase the required pool multiplicities accordingly. The resulting m is saturated and its images after multiplication by each Lᵢ all agree with that of n. Thus a putative bounded-order counterconstruction requires a finite abelian coloring avoiding monochromatic collisions on the E-free integers. A monochromatic collision for the unrestricted group alone need not avoid E.

The transfer works verbatim for nontrivial collisions with repeated roots, allowing the same root to occupy two slots. Consequently there is an exact characterization. A bounded-order multiplicative monoid construction of positive density Sidon cube sets for arbitrarily large N exists if and only if some finite abelian group coloring, completely multiplicative on the integers free of a reciprocal-summable prime set E, has no monochromatic nontrivial cube collision (including repeats). The forward direction follows by the residual group argument. Conversely extend the coloring by an absorbing zero for every prime in E. By finite CRT and the reciprocal tail bound the E-free integers have density ∏_{p∈E}(1−1/p)>0. A largest nonzero color on [1,N] therefore gives uniform positive density at every sufficiently large N. In particular the arbitrarily-large and all-sufficiently-large quantifiers are equivalent for this class.

The sieve also lets Q contain any prescribed fixed modulus, with i,j constrained to be 1 modulo that modulus by CRT. Thus residual group characters depending only on a fixed congruence outside a reciprocal-summable exceptional set cannot furnish the construction either.
