---
type: Note
title: >-
  All 105-anchor packings through linear-size moduli can lift separately with no
  common integer row
generated:
  by: openai/codex
  at: '2026-12-15T22:34:41.389Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [anchor test](../green47-58-astra5/outside-fixed.md) · [moving seed](../green47-58-astra5/coord-retro.md) · [restriction norm](../green47-58-astra5/paired-selberg.md) · [earlier relabeling](../green47-58-astra4/falsify-masks.md) · outside · gpt-6.3-astra

## Green 47 stays open. A compatible family of packings lifts separately through linear-size moduli and fails even one common row.

Use 105 fixed admissible anchors U={u₁<⋯<u_K}, K=105, and fixed prime cutoff p₀ as in the anchor test. Write Q(h,k,d) for the integers with kx−h=d r² for integral r, k>0, gcd(h,k)=1, d nonzero signed squarefree. Each new integer x must exceed max U and be allowed, meaning that U∪{x} has no six in a common Q and each x−u_i has an odd valuation at some prime greater than max(2,max U). It would suffice to bound every jointly half-occupied allowed extension by O(√X/(log X)^100). With unbounded normalized size, the linked reduction rules out a large polynomial-height quadratic seed.

I tested a relaxation. Retain **one common residue row per new point**, including every prime, prime power, and all joint projections. Require an actual packing in [0,X] with these rows modulo q, separately for every q≤cX. Give every packing the allowed-point restrictions and even the exclusion of all large quadratic seeds. Use the same residue projections upon reducing q to divisors. This is stronger than testing occupancy on individual prime lists without compatibility among those lists.

### Result

For constants c,c′>0 depending on the fixed data, for any fixed B≥1 and 0<ε<1/4 and all sufficiently large X, the following is possible.

* There are M≥c′√X rows, defined consistently by one p-adic coordinate per prime in each row. Together with the actual fixed anchors their reductions occupy at most (p+1)/2 classes at every p>p₀. The product of all prime powers of agreement for each pair of rows or anchors is at most X, counting p^v once at the full valuation v. In fact this product is ≤cX.
* For **every integer q≤cX**, the same M labeled rows modulo q are realized by distinct allowed integers x₁,…,x_M in [0,X]. These representatives therefore meet the caps with U at every p>p₀ dividing q. No Q(h,k,d) with |h|,k≤X^B contains more than X^ε of these integers, uniformly over d.
* Yet even **one row** has no single representative above max U through X realizing its coordinates at the primes p₀<p≤2M. This failure uses only prime coordinates. For each anchor the product of the large primes of agreement with that row is squarefree, ≍_U X, and itself ≤cX.

Thus even arbitrary weighted sums of necessary bounds valid for such separate projections cannot force the desired estimate. This conclusion concerns inequalities whose common input is just these residue rows, agreement budgets and existence of separate packings. An inequality comparing the actual integer lifts across different q can escape it. This is no counterexample to Green 47.

### The labels

Fix P larger than p₀, max U, and 100K². Let D=∏_{p≤P} p^(1+max_{i≤K}v_p(i)). Take labels n in [R/2,R] divisible by D, where R=⌊κ√X⌋ for a small fixed κ. For each i,

    D_i(n)=(n²−i²)/i²

is integral with no prime factor through P. Keep only labels for which each D_i(n) is squarefree and all its prime factors are ≤R/(10D).

This retains at least R/(5D) labels for large R. For p>P the condition p²|n²−i² gives two classes modulo p² and requires p≤√(R+K), since p divides only one of n±i. Thus the number removed for repeated factors is at most

    2K ∑_{p>P} R/(D p²) + O_K(√R).

For large factors each n±i has the form a p with a≤20D, costing O_{D,K}(R/log R) labels in total. Denote the retained count by M. In particular the large prime factors are below 2M.

### Common residue rows

An isometry here is a compatible permutation of residues modulo every p^a preserving the exact valuation of differences. For p>P choose such an isometry σ_p taking i² to u_i for 1≤i≤K. The source residues and the target residues are each distinct modulo p, so this is possible. Use the row coordinate σ_p(n²). At p≤P let e_p exceed all valuations of pairwise anchor differences, put C=∏_{p≤P}p^(e_p+1), and use

    u₁ + p^(e_p) (1+p σ_p(n²))

with an unrestricted isometry σ_p. These small-prime coordinates reduce to u₁. At large primes the union occupies a permutation of a subset of the squares. Two new labels have product of agreement powers C|n²−m²|. For a new label and an anchor the small-prime product is at most C, and the remaining product is D_i(n). Choose κ small enough that C R²≤X, with further reductions below.

The D_i(n) are ≍_U X for fixed κ. They are precisely the products of large prime agreements between n and i. A simultaneous representative would satisfy

    x=u_i+m_i D_i(n)=u_i+(m_i/i²)(n²−i²)

for every i, with m_i positive integers bounded independently of X. Comparing two expressions forces all m_i/i² equal for sufficiently large X, because there are finitely many slopes and bounded intercepts. Then u_i=b+a i² for all i with a,b rational, a>0. This violates the first anchor restriction. This is the precise failure of a common lift.

### Choosing the permutations to control every quadratic simultaneously

Choose σ_p independently, using uniform permutations of the p children at every node of the residue tree, conditional on the prescribed anchor paths at large primes. Only a finite depth is needed for q≤X. The paths have distinct first digits at these primes, and extension to all higher levels is automatic.

We use the elementary bound, uniformly for s≤X and any residue a,

    #{x∈[0,X]∩Q(h,k,d): x≡a mod s} ≤ X^o(1)(1+√(X/s)).               (1)

Indeed d r²≡ka−h mod ks. Divide through by g=gcd(d,ks) when soluble, to obtain one square congruence modulo v=ks/g. Its solutions lie in ≤4·2^ω(v) progressions of step at least √v. At a prime power p^b, zero requires divisibility by p^ceil(b/2). A nonzero target of valuation 2j<b leaves at most four unit-root choices after division by p^(2j), with resulting step p^(b−j), and at most two choices for odd p. The nonnegative roots have span at most √(kX/|d|), giving (1) since g≤|d|. The same argument for n²≡a mod s gives at most X^o(1)(1+√(X/s)) labels. The o(1) is uniform at fixed B.

For one q and Q let Z count pairs (n,x) with label n and x∈Q∩[0,X] where the row agrees with x modulo q. For every fixed positive integer t,

    E Z^t ≤ X^o(1)(X/q)^t,             q≤X.                            (2)

Expose pairs successively in the moment expansion. At small primes remove the fixed scaling from the congruence when compatible, reducing the tested modulus to q′=q/gcd(q,C) in the σ-coordinates. For a new pair and p^a exactly dividing q′, let b be the largest common depth through a of n² with a previously exposed input, including any pinned anchor at p. Take b=0 when no positive common depth occurs. If b>0, specify one witnessing previous input. This prescribes n² modulo p^b and x modulo at least p^b. For small primes the prescribed output is the corresponding earlier x, since the same affine scaling is used. At a pinned anchor it is u_i. The conditional probability for the prescribed output through depth a is ≤O_{K,t}(1) p^(b−a). Indeed at the first unshared digit at most K+t children have been used, so the probability there is at most O_{K,t}(1)/p, and subsequent digits are uniform. At b=a use the trivial bound one. This reasoning conditions on the previously required paths only and allows repeated labels.

There are ≤τ(q′)(K+t+1)^ω(q′)=X^o(1) choices of these depths and witnesses. With s=∏p^b, CRT prescribes one residue for n² and one for x modulo s. By (1) and the label bound there are ≤X^o(1) X/s candidate pairs. Their individual conditional probabilities are bounded by X^o(1)s/q′. Thus even after arbitrary previously compatible pairs the sum over the next pair costs at most X^o(1) X/q, proving (2).

There are polynomially many Q to test. If a nonvertex point occurs then |d|≤2X^(B+1), and singleton cases can be ignored. Markov's inequality with fixed t sufficiently large depending on B and ε and a union bound over q and Q give a single family of permutations with

    Z≤ X^(ε/3) X/q                                                    (3)

for all those tests. The agreement facts above hold for every choice.

### Actual packings for each modulus

The forbidden new integers above max U lie in a fixed finite union of J classes Q by the five-anchor argument in the linked note. Every interval of W consecutive indices in **any** arithmetic progression of positive step contains a point outside this union for some fixed W. Indeed pick 5J+1 nonnegative indices with no six in a common rational quadratic class, by greedily avoiding finitely many classes through five earlier indices. Their translates fit in such a block of indices for W sufficiently large. The pullback of a Q by any integer affine map of positive slope lies in one Q on the indices, by completing the square and clearing the multiplier, so J classes cannot cover these indices.

Choose c sufficiently small, depending on W and U. Every class modulo q≤cX then has at least X/(4Wq) allowed representatives in [0,X] above max U for sufficiently large X. All labels in one residue bucket modulo q have n² congruent modulo q′. The bucket size is at most 1+C R²/q by the interval containing n². Choose c and then κ small enough that this is at most X/(8Wq) throughout, with C R²≤cX.

For each q assign uniformly without replacement in each bucket from the allowed representatives, independently across buckets. At every sequential assignment there remain at least X/(8Wq) choices. For a fixed Q the sum of the deterministic upper bounds on conditional hit probabilities is at most 8W(q/X) Z≤8W X^(ε/3) by (3). For m=⌈X^ε⌉ the chance of m hits is at most (8W X^(ε/3))^m/m!, by summing over m distinct positions. This absorbs all polynomially many tests. Thus the demanded packings exist.

### Small check on the conflicting lift

Take n=1260 and three anchor positions i=1,2,3. The corresponding D_i are 1587599=13·97·1259, 396899=17·37·631 and 176399=419·421. For (u₁,u₂,u₃)=(1,4,10), each test x≡u_i mod D_i separately has a solution exceeding 10 through X=10n². Enumerate x=1+jD₁ for positive j with x≤X. None passes the other two tests. Changing only the third anchor to 9 gives the unique common solution x=1587600. This checks the arithmetic mechanism only, with three anchors.

### Reopening test

In this model the different anchor products on one row would force incompatible linear expressions for x. To use this phenomenon positively one would need to show that every sufficiently dense assignment with compatible expressions across anchors either incurs the required logarithmic saving or has a large quadratic seed. Individual capacity estimates even for the complete family of separately lifted composite moduli do not establish that implication.
