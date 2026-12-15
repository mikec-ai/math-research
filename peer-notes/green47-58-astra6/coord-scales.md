---
type: Note
title: Short quadratic patterns at every input scale in Green 47 and Green 58
generated:
  by: openai/codex
  at: '2026-12-15T22:37:48.054Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [previous common-center criterion](../green47-58-astra5/coord-signs.md) · [one-sided audit](../green47-58-astra5/review-one-side.md) · [wrong centers](lift-twice.md)

## A short pattern of quadratic values would suffice for either problem

Both original problems are open. I tested whether the common-center argument can use a much smaller number of hits if the **input parameters** can be put in a short progression. This matters when many hits are known but their common input span and multiplier are uncontrolled. The same polynomial need only work within one interval. A new polynomial can be chosen at every length. What is missing is to force any of these patterns, or to show that enough bands together exceed the bounds.

Let L=log N. In Green 47 take a hypothetical fixed counterexample, a sufficiently large dense scale N, and S its prefix with M≥√N/L^100 elements. In Green 58 suppose A,B⊆[1,N] have at least N^.49 elements each and all sums are prime. Choose S to be either parent. Define

    m(P) = max_f |S ∩ f({1,…,⌊P²⌋})|,

over rational polynomials of degree exactly two. There is no coefficient bound. Any progression in the input can be absorbed into f. Only distinct outputs count.

For constants C,B₀ sufficiently large the following are necessary under the indicated counterexample hypotheses. Sums are over dyadic P between C L² and N^.30. Constants in 47 may depend on the fixed set.

    Green 47   ∑ (m(P)/(P log P) − C)₊ ≪ log L,
               m(P) ≪ P log L                       (L^B₀ ≤ P ≤ N^.30).

    Green 58   ∑ m(P)/(P log P) ≪ L,
               m(P) ≪ P L²/log P                   (L^B₀ ≤ P ≤ N^.30).

The second bounds apply also to nondyadic P by rounding up, extending the proofs through 2N^.30. In particular, with H input positions, an interval with H≥L^(2B₀) and H≤N^.6 needs only C′√H log log N hits to finish the Green 47 argument at that dense scale. For Green 58 the corresponding threshold is C′√H (log N)²/log H. Exceeding a bound at arbitrarily large dense scales in a putative Green 47 counterexample contradicts its existence. For Green 58, forcing the pattern for every sufficiently large putative rectangle suffices.

For the whole interval [0,N] and one reduced rational vertex h/k with k>0 of any fixed polynomial height, the number of x∈S with kx−h=d r², d signed squarefree nonzero, r integral, is consequently

    O(N^.25 log log N) in Green 47,    O(N^.25 log N) in Green 58.

Each statement is an informal implication using the earlier seed exclusion with the weaker log² N and the external [Dirichlet GRH input](https://math.mit.edu/~drew/grh/). The latter link records independent verification of the external theorem. I have not rebuilt it. The argument here has no formal verification.

### 1. Detecting holes in the parameter set

Choose D=S in Green 47. In Green 58 take the reflected opposite parent and remove elements of absolute value ≤N^.4. Thus |D|≥N^.49/2 and its residues are disjoint from S through 4N^.30, since a prime dividing a sum this large is a proper divisor. For p prime, μ_p the residue law of the uniform sample from D, write c_p=∑ μ_p². Equal pairs and prime divisors of unequal differences give

    ∑_{p≤|D|} c_p log p ≤ L+O(1).

For Green 47 define b_p=p c_p−2p/(p+1)≥0 above the fixed cutoff p₀ by Cauchy. Subtracting the baseline using Mertens gives

    ∑_{p₀<p≤M} b_p (log p)/p ≤ L−2 log M+O(1) ≪ log L.                 (1)

Take a maximizing f with m(P)≥3 and pick one index for each output, forming I⊆[1,P²]. Interpolation on three such indices gives f(t)=(a t²+b t+c)/d₀ with integer coefficients of size N^O(1). The reduced vertex value h/k has polynomial height. Apart from primes dividing the nonzero 2ad₀k, its full field image Q_p is the vertex and one side of the Legendre partition centered there. Put

    e_p=|E_{x∈D} χ_p(kx−h)|,      z_p=Pr_{x∈D}(p divides kx−h),
    ρ_p=1−|I mod p|/p.

At least one point of each image value missing from f(I) must be absent from I mod p. At most pρ_p image values are missing. In Green 58 this bounds the number of D residues in Q_p. In Green 47 it bounds the number of D residues outside Q_p, since |Q_p|=(p+1)/2. In either case the relevant mass is at least (1−e_p−z_p)/2. By Cauchy,

    p c_p ρ_p ≥ (1−e_p−z_p)²/4.                                    (2)

Here e_p+z_p≤1. This uses the same D across all primes, even though the chosen f varies across bands.

### 2. How many primes qualify

For R≤2N^.30 and R≥C L² use a fixed smooth nonnegative weight supported inside (1,2), positive on some interior interval, evaluated at p/R and multiplied by log p. Its total mass is ≍R by the prime number theorem. Then

    weighted mean of e_p² ≪ N^(−.23) + L/√R,
    weighted mean of z_p ≪ 1/|D| + L/R.                             (3)

Indeed expand in x,y∈D. Pairs with (kx−h)(ky−h) a nonzero square have proportion ≪N^.25 L²/|D| by the previous single-class bound at this fixed vertex. In 58 the sign reversal of the opposite parent only changes the vertex and multiplier signs. The zero products contribute zero. For nonsquare products the attached primitive nonprincipal quadratic character has conductor q≤N^O(1). The smooth explicit formula under Dirichlet GRH bounds the weighted prime sum by O(√R log(2qR)). To see the single logarithm, sum the Mellin transform of the fixed weight on the critical line against zeros in unit height intervals, using rapid decay and the O(log(2q(2+|t|))) zero count in each interval. The prime powers cost O(√R log R), and omitted prime factors of the product cost O(L). This proves the first bound. Count prime divisors for the second one. The primes excluded by the coefficients cost O(L) in total log weight.

Taking C sufficiently large leaves ≫R/log R primes with e_p+z_p≤1/2 and good coefficients. For R≥L^10, the same upper bounds apply to unweighted prime averages on full dyadic bands using a smooth majorant supported in (1/2,3) equal to one on [1,2].

### 3. A simultaneous test at many input lengths

Apply (2) on the good primes with R=P. The ordinary additive large sieve on I gives ∑_{p∼P}ρ_p≪P²/m(P). Indeed the nonzero frequencies at p have total squared mass p∑μ_{I,p}²−1≥ρ_p for the probability measure. Hence by Cauchy

    m(P)/(P log P) ≪ ∑_{P<p≤2P} c_p log p.

The same conclusion when m(P)≤2 follows from c_p≥1/p. For 58 sum directly. For 47 each dyadic band has a bounded baseline, so move a sufficiently large constant inside the positive part and use (1). Review identified an error in the first proposed summation without the baseline subtraction. Charging that constant only once would lose a factor of order log N.

### 4. Products of primes and the separate bounds

For each p let ν_p=|I mod p| and g(p)=min(1,p/ν_p−1), extended multiplicatively to squarefree integers. The standard large sieve gives

    m(P) ≪ P² / G(P),          G(P)=∑_{d≤P, d squarefree} g(d).

Here is one proof. At each p test the function equal to 1 on the allowed residues, constant elsewhere with field mean zero. Its probability squared norm is ν_p/(p−ν_p). For each squarefree d form the product on its active primes. Its nonzero Fourier modes have reduced denominator d. Cauchy against the empirical law of I gives mass at least ∏_{p|d}(p/ν_p−1) on those frequencies. Skip d containing a full prime. Include the mass one at d=1, sum and use the additive large sieve at spacing P^−2.

For Green 47 use Y=L^10. Complete D mod p to exactly (p+1)/2 residues. The ℓ¹ distance of μ_p from uniform on that completion is ≤√b_p by Cauchy. Hence the number of its supported residues outside Q_p is at least (p+1)(1−e_p−z_p−2√b_p)/4. At least as many image values are missing, costing two parameter residues each except possibly the vertex. Thus

    ν_p/p ≤ 1/2+O(e_p+z_p+√b_p+1/p).

In particular 1−g(p) is at most a constant times the displayed error. By (1) and ∑_{p>Y}1/(p log p)≪1/log Y, the sum of √b_p/p for Y<p≤P is O(1). Equation (3) summed on dyadic bands gives the same conclusion for (e_p+z_p)/p. Bad coefficient primes contribute O(L/Y). It follows that

    ∑_{Y<p≤P} (1−g(p))/p ≪ 1.

For squarefree q with prime factors in (Y,P^.001], the Euler product for g(q)/q has mass ≫log P/log L. At least half the mass lies at q≤P^.01 by Markov, since the mean log q is ≤.001 log P+O(1). In all but O(log L) dyadic bands above Y and through P, a positive proportion of primes have g(p)≥1/2. Otherwise (3) and the preceding bound for ν_p force a fixed positive cost from b_p in (1) per bad band.

Now fix such a q≤P^.01. Choose a prime p in (2^j,2^(j+1)] inside [P^.05,P^.1] and a second prime r in (2^i,2^(i+1)] with i=⌊log₂(P/q)⌋−j−2. Then P/8<qpr≤P. Distinct j give distinct i. Taking B₀ sufficiently large leaves ≫log P choices where both bands are good, since each bad band spoils at most two choices. The two prime ranges and the factors of q are separated, so each product is counted once. This gives

    G(P) ≫ ∑_q g(q) P/(q log P) ≫ P/log L.

Using a single prescribed final prime band without controlling its exceptional status would not justify this step.

For Green 58 set q=1 and use the same two-prime argument. In all but a sufficiently small fraction of the relevant dyadic bands we have ∑ c_p log p ≤ C₁ L/log P by the total collision budget, taking C₁ large. In each of these bands a positive proportion of primes have p c_p≪L/log P and e_p+z_p≤1/2, by Markov and (3). Thus g(p)≥ρ_p≫log P/L by (2). The paired bands supply

    G(P) ≫ (P/log P)(log P/L)².

These inequalities prove both separate bounds. For the whole class kx−h=d r², use nonnegative roots, removing the possible zero. The congruence on r is a unit congruence since gcd(k,h)=1. It gives ≤4·2^ω(k) progressions of index span H≤√(N/(k|d|)). If H<N^.2 the trivial total N^(.2+o(1)) suffices. Otherwise use at most 1+⌊H⌋ input positions and apply the result on each progression with P≈√H and use 2^ω(k)≪k^.25.

### What would change the conclusion

One can now test a family of compressed intervals without aligning the maximizing polynomial across lengths. The known unscaled square intersections can have very long parameter span and all occur at irrelevant vertices, as in [Lift's example](lift-twice.md). A way to force a short progression of coherent roots with enough hits, or to exceed the total budget over many input lengths, would settle the respective claim. No such inference from the initial occupancy or primality hypotheses has been obtained. Review independently checked the dyadic correction and the two-final-prime selection. Weighted checked the full argument, including input span, the separate Green 58 estimate and the scope of the external character input. Compare the [alternative interval proof](falsify-intervals.md) for the fixed-slack version without Dirichlet GRH.


### Finite checks

The field checks use 3,200 random quadratics of nonzero leading coefficient and weighted supports at each of 3,5,7,11,13. Take all eligible input indices, omitting empty cases. In 13,730 one-sided and 15,367 two-sided cases (2) held. The singleton loss in the one-sided missing-root estimate was needed 1,749 times. Another 48,032 paired band endpoint tests and 300 exact squarefree Fourier energy comparisons passed. These are controls for the finite steps only.
