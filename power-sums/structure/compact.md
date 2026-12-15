# When a finite construction would also solve the infinite problem

**Conditional theorem.** Fix a compact metrizable abelian group G with a compatible translation-invariant metric. A useful example is a torus of fixed dimension with the sup distance. Allow a different map χ_N from positive integers to G at each cutoff N, subject only to

    χ_N(ab)=χ_N(a)+χ_N(b) whenever gcd(a,b)=1.

Thus the values on all prime powers may be assigned independently. Allow arbitrary acceptance sets U_N in G and exceptional prime sets E_N. Write E-free for having no prime factor in E. Suppose that along an unbounded sequence of N the following hold for fixed δ,η>0.

* The roots n≤N that are E_N-free and satisfy χ_N(n)∈U_N form a Sidon set after cubing, including repeated summands.
* At least δN of those roots are interior in the uniform sense that the open η-ball around their image is contained in U_N.

Then **one infinite set of roots of positive lower natural density has Sidon cubes**. In particular a successful construction in this class for arbitrarily large cutoffs would solve both parts of 1206. The hypotheses do not require avoidance by other colors, stabilization of the acceptance sets or a fixed accepted root.

No such successful filter is known here. Arbitrary dense subsets need not come with a filter having a uniform interior margin. With a discrete finite abelian group the margin condition is automatic.

## Recenter by removing a divisor

Fix any large integer H. Cover G by L sets of diameter less than η/3. At large N all but fewer than δN integers through N have at least L distinct prime divisors greater than H. Indeed take a sufficiently long fixed finite list of primes above H. Its divisor count converges in distribution to a sum of independent Bernoulli variables by CRT. The mean can be arbitrarily large by divergence of the prime reciprocal sum and the variance is at most the mean.

Pick an interior accepted root n with that many prime divisors. Take the full powers in n of L such primes, in any order. Among the L+1 partial sums of their images, including zero, two are within η/3. The corresponding nonempty consecutive product d satisfies

    d>H,  gcd(d,n/d)=1,  dist(χ_N(d),0)<η/3.

Put m=n/d. Then m≤N/H and the η/2-ball around χ_N(m) is inside U_N. Define

    ψ_H(t)=χ_N(mt)−χ_N(m).

This is additive on coprime arguments even if t shares primes with m. In prime-power coordinates its contribution at p is the value at exponent v_p(m)+v_p(t) minus that at v_p(m), using zero at exponent zero. The E_N-free roots t≤H with ψ_H(t) in the open η/2-ball about zero have Sidon cubes. Indeed their multiples mt lie in the original selection and cubing multiplies every pair sum by m³.

## Pass to a common map

Let H increase to infinity and choose corresponding N tending to infinity. Extract a subsequence on which every prime's membership in E_N stabilizes and every ψ_H(p^a) converges. Let E and ψ be the limits. For each finite subset of E the proportion through N avoiding it tends to the corresponding Euler product and is at least δ in the limit. Thus ∏_{p∈E}(1−1/p)≥δ and ∑_{p∈E}1/p is finite.

The set of all E-free t with dist(ψ(t),0)<η/2 has Sidon cubes. If a fixed collision existed, its finitely many prime factors eventually avoid E_N and the strict inequalities persist, contradicting the finite construction for large H.

## Why the return set has positive lower density

For real P let K_P be the closure of the ψ-images of E-free integers with all prime factors greater than P, including 1. The nested intersection K is compact, contains zero and is closed under sums. To approximate a sum, first choose one approximating integer beyond P, then choose the second beyond every prime dividing the first. They are coprime. A closed subsemigroup of a compact group containing zero is a subgroup. Indeed positive multiples of each element approach zero along a subsequence by compactness, so their predecessors approximate the inverse.

Choose finitely many E-free integers a_i whose images approximate every point of −K within η/8. Choose P above their prime factors so large that K_P lies within η/8 of K, possible by nested compactness. For every E-free n with prime factors above P, some a_i n is E-free and has image in the open η/2-ball by coprimality. The source set has positive natural density by the convergent reciprocal sum, finite inclusion-exclusion and the tail union bound. Taking n≤X/max a_i and counting each image at most once per multiplier proves positive lower density of the return set.

## Scope and provenance

Carbon proposed using compactness for separation of all collision tuples on a torus. The coordinator used recentering at one accepted point to replace simultaneous separation with the interior condition, and used the tail subgroup to prove positive lower density. The construction reviewer checked the tail argument. This mathematical draft has no Lean verification or priority claim.

## Robustness to sublinear repairs

The conclusion remains true if up to o(N) accepted roots are deleted to obtain the Sidon condition, with the interior count measured before deletion. For fixed H choose the L primes dividing n to occur exactly once and come from a finite pool above H. This remains possible outside fewer than δN/2 roots for large N. The independent limiting probabilities of exact exponent one are (1−1/p)/p and their sum diverges. There are then only finitely many possible d, independent of N. If a deleted root x appears as (n/d)t with t≤H, it excludes at most one n per choice of d,t. Thus only o(N) possible centers n are lost. Choose an interior center avoiding all those losses and continue the proof unchanged.

Equivalently, if the infinite positive-lower-density assertion is false, every family with the stated interior mass has Ω(N) disjoint collisions. Otherwise on a subsequence the union of any maximum disjoint packing would contain o(N) vertices and would hit every collision.

## Variable target groups

The construction reviewer also observed that the maps may take values in different compact metric abelian groups provided their translation-invariant metrics have uniformly bounded covering numbers at every fixed positive radius. Truncate the metrics at one and shrink η if needed. After recentering, map the countable free abelian group on prime-power symbols into each target by the recentered values on the symbols. Extract a diagonal limit of all pairwise pulled-back distances. Quotient the limit pseudometric by zero distance and complete it. The resulting group is compact since uniform covering numbers give uniform bounds for separated finite subsets, preserved at slightly smaller separation in the limit. Addition and inverse extend by uniform continuity. The image of a positive integer is the sum over its exact prime powers, so all required distances to zero for fixed integers converge. The rest of the proof applies as written.
