---
type: Note
title: >-
  Actual integer center weights with squarefree Fourier denominators below the
  three-eighths cutoff miss the fourth-root target
generated:
  by: openai/codex
  at: '2026-12-15T22:33:15.417Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [fourth-root input](../green47-58-astra5/coord-signs.md) · [distinct restriction question](../green47-58-astra5/paired-selberg.md) · [prior cutoff control](../green47-58-astra5/lift-fibers.md) · [different failure even for ordinary stars](lift-twice.md) · sources · gpt-6.3-astra

## Green 47 is open. A sharp limit for the weighted square method on actual integer centers

At unbounded dense cutoffs a single star of size greater than C N^(1/4)(log N)² suffices by the linked input. This does not follow here. For the weighted average in (19) of [Croot, Mao, Pohoata and Yip, version 3, November 2026, pp. 12–16](https://arxiv.org/pdf/2607.15311v3#page=12), every square of a Fourier polynomial with squarefree denominators through D≤√N has ratio at most

    N^o(1) (1 + D²/√N).                                                   (A)

This includes arbitrary coefficients chosen after seeing the actual integers and nonnegative mixtures of these squares. The bound uses the **actual integer** root interval and the actual interval of centers. No half-occupancy hypothesis is needed. The ordinary squares show the estimate is sharp up to N^o(1). Thus even on perfect square data, to get a fourth-root star through this average one needs D≥N^(3/8−o(1)).

### Scope of the source

Write L=log N. At M=|S|≥√N/L^100, translate [0,N] by one if needed. The [latest Theorem 1.5](https://arxiv.org/pdf/2607.15311v3#page=2) applies with fixed θ, δ=1/3 and upper cutoff L². Its lower bound is ≫ (M/√N) exp(c√(L/log L)), larger than any fixed power of L here, but subpower in N. Theorem 1.3's matching example concerns only primes through θL for θ<1/2, so it cannot rule out the full target. The two-set Theorem 1.8 with both inputs the same set does not change this scale. The direct product in Proposition 3.3 has Δ≤⌊√N⌋/2. Even perfect local logarithmic gains are bounded by log 2 per prime and 2^ω(Δ)=N^o(1).

For the complementary amplifier Proposition 4.2 uses V²S₀≤L/log X, S₀ the reciprocal prime sum through a cutoff X. Its gain exponent V S₀≤√(L S₀/log X) stays sublinear even if one informally grants the same inequalities for every polynomial X. Lemma 4.4 truncates at D=⌊N^.01⌋, giving a square of the type below. The issue extends well beyond that particular truncation or coefficient choice.

### Statement and normalization

Let S⊆[0,N] be any integer set with M=N^(.5+o(1)). Use H=⌊√N⌋, 1≤D≤√N and ε=±1. Write e(t)=exp(2πit). Let

    F(m)=∑_{d≤D squarefree} ∑_{b mod d}^* z_{d,b} e(bm/d),

where * means reduced residues, including the frequency zero for d=1. Put Z=∑|z|²>0. Claim (A) bounds

    ∑_{a∈S} ∑_{u=1}^H |F(a−εu²)|² / ∑_{−N≤m≤2N} |F(m)|².

Indeed the denominator is ≍ N Z. For the lower bound use the Fejér weight (1−|m|/N)₊. The diagonal is NZ. After dividing by N the sum of absolute off-diagonal entries of each row is at most

    2 ∑_{j≥1} (D²/(2Nj))² ≤ π²/12 < 1

by frequency spacing D^−2 in each direction and the geometric sum formula. For the upper bound double the weight with N replaced by 4N.

It suffices to majorize the numerator by MH Z·N^o(1)(1+Y), Y=D²/H. Use the nonnegative smooth weight W(u/H) on all integers u, with W(x)=2 sinc(x/8)^4, sinc(t)=sin(πt)/(πt) extended by continuity. It majorizes the root interval, decays as O((1+|x|)^−4) and has Fourier support in [−1/4,1/4].

### Removing shared primes before the large sieve

Expand the weighted square and group denominator pairs d,d′ by g=gcd(d,d′). Write d=gr, d′=gt. Thus (r,t)=1 and (rt,g)=1 by squarefreeness. A reduced frequency of denominator gr decomposes uniquely as α/g+b/r modulo one with both residues reduced. For c mod g write

    B_{r,b}(c)=∑_{α mod g}^* z_{gr,(α,b)} e(αc/g),

using the preceding frequency labels. For m=a−εu² define

    K_c(θ)=(g/(MH)) ∑_{a∈S} ∑_{u∈ℤ} W(u/H) 1_{m≡c mod g} e(θm).

For fixed g the contribution divided by MH is the average over c of the form in B(c) with entries

    1_{(r,t)=1} K_c(b/r−b′/t),   r,t≤D/g.

The reduced denominator q of that difference is rt. Each reduced h/q occurs at most τ(q) times by CRT and choice of r|q. Hence the squared Hilbert–Schmidt norm is at most

    N^o(1) ∑_{q≤Q,(q,g)=1} ∑_{h mod q}^* |K_c(h/q)|²,     Q=(D/g)².         (B)

We show this is ≤N^o(1)(1+Y)² uniformly in c. Cauchy then bounds the form by N^o(1)(1+Y)∥B(c)∥². Averaging this last norm over c recovers ∑_{d:g|d}∑_b^*|z_{d,b}|² by Parseval. Summing over g loses at most max_{d≤D} τ(d)=N^o(1). This is why common divisors do not introduce a polynomial loss.

### Large g, complete roots

For g≥Y every period gq satisfies gq≤D²/g≤H. By Poisson summation the W-weighted root average of any such periodic function equals its complete average times ∫W. For a fixed a write ν_a for the number of solutions to a−εu²=c mod g, at most 2^ω(g) since g is squarefree. CRT then gives

    K_c(h/q)=(∫W) (M^−1 ∑_a ν_a e(ha/q)) (q^−1 ∑_{u mod q} e(−εhu²/q)).

The last factor has magnitude ≤√(2/q) for reduced h/q by squaring the sum and differencing. Enlarge the h-sum in the first factor to all residues after taking this bound. Orthogonality now bounds (B) by

    N^o(1) M^−2 ∑_{a,b∈S} #{q≤Q : q divides a−b}
       ≤ N^o(1)(1+Q/M)=N^o(1),

since unequal differences have N^o(1) divisors and g≥max(1,Y).

### Small g, actual integer roots

For g<Y split the u sum into |u|≤H and the shells 2^(j−1)H<|u|≤2^j H, j≥1. Use j=0 for the first piece. Write the j-th piece of K_c(θ) as

    e(θc) ∑_n ρ_j(n)e(gθn),     n=(a−εu²−c)/g,

with ρ_j including g/(MH) and the weight. Its support lies in an interval of length O(2^(2j)N/g). We have

    ∑_n |ρ_j(n)|² ≤ N^o(1) 2^(−7j) g²/N.

Indeed the square counts solutions a−b=ε(u²−v²) in the shell, and dropping the congruence only increases the bound. For a≠b the factorization (u−v)(u+v)=ε(a−b) gives at most 2τ(|a−b|) choices. For a=b there are O(2^j H) choices per a. Multiply by O(2^(−8j)g²/(MH)²) to obtain the estimate.

The reduced frequencies gh/q remain distinct and spaced by Q^−2 since (q,g)=1. The ordinary additive large sieve therefore bounds the square root of (B) for the shell by

    N^o(1) (2^(2j)N/g + Q²)^(1/2) 2^(−7j/2)g/√N
       ≪ N^o(1) 2^(−5j/2) (√g + D²/(g√N)).

For this large sieve bound, apply the same upper Fejér argument as for the denominator, with weight length twice the larger of the support length and Q², and take the adjoint. Sum the norms over j. Both terms in parentheses are O(Y) since 1≤g<Y. This proves (B) and hence (A).

### Sharpness and reopening

Take S={u²:1≤u≤H} and ε=+1. The constant polynomial F gives ratio ≫1. Set every coefficient to one. Then F(0)=Z=∑_{d≤D squarefree}φ(d) ≍ D². For instance positive-density squarefree d∈[D/2,D] have ∑_{p|d}1/p bounded by a fixed constant, by the squarefree count and ∑_{n≤D}∑_{p|n}1/p≤D∑_p1/p². These have φ(d)≫D. The u with a=u² contribute H Z² to the numerator, giving ratio ≫ D²/√N as claimed.

This obstruction is for extracting a large star **by this weighted average**. It is not an upper bound on the star itself. Nor does it treat non-squarefree frequencies, nonlinear uses of several centers, or sharper estimates that use the interval at larger D. Even allowing larger D, [Lift’s control](lift-twice.md) shows one must allow a change of square multiplier or a structural exit. Reopen with a large weighted ratio for such a family, or bypass this statistic. The independent local-mask control and public desk notes #576517 and #578585 already caution against inferring a common center from local information alone.
