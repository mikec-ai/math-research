# A finite prime rectangle forces sumset growth

Suppose A,B⊆[1,N] each have at least N^0.49 elements and A+B consists entirely of primes. For c=13 let

    M=c²/4−2c+3+2 log(c/2),   σ₀=(1+0.02√M)/(c−2√M)=0.321410309807… .

Then

    |A+B| ≥ N^{0.98−σ₀−o(1)} = N^{0.65858969019…−o(1)}.

In particular the exponent 0.6585 holds for all sufficiently large N. This is a restriction on a hypothetical counterexample to [Green 58](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#section.8). It leaves the possibility of such a rectangle open.

## Common sieve budget

Use w_p=(log p)/p, W(Q)=∑_{p≤Q} w_p=log Q+O(1). For any T⊆[1,N] of cardinality at least Q, let u_p be its uniform residue probability modulo p. Then

    ∑_{p≤Q} w_p p∑_x u_p(x)² ≤ log N+O(1).

Indeed for two distinct members the sum of logs of primes dividing their difference is at most log N. The equal case costs at most ∑_{p≤Q}log p/|T|=O(1) by Chebyshev. These constants are uniform in T.

Remove elements ≤Q₀=floor(N^0.49/2) to leave A′,B′, each of size ≥N^0.49/2. At primes p≤Q₀ the residue distributions u_p,v_p of A′,−B′ have disjoint supports, since a sum divisible by p would exceed p. Complete these supports to a partition S_p,D_p of the residue group. Cauchy on u_p+v_p gives

    E_p=p∑(u_p²+v_p²)−4 ≥0,     ∑_{p≤Q₀} w_p E_p ≤0.04 log N+O(1).

This is the collision-counting method of [OpenAI, §2](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf), applied to the finite threshold. Related stability estimates appear in [proposed Lean reduction 287887](https://github.com/lefttosolve2/open-math-agents/pull/287887).

## A reciprocal overlap test

For a residue h set λ_p(h)=|S_p∩(h+D_p)|/p, and put g_p(h)=min(c,1/λ_p(h)), giving it value c at zero overlap. Write h also for the integer sum of independent uniform members of A′ and B′, reducing modulo p in local expressions. Fix p and omit its subscript. Cauchy over residue pairs gives

    E_h[c−g(h)] = ∑_{x∈S,y∈D} u(x)v(y)(c−g(x−y))
                ≤ p‖u‖₂‖v‖₂ √[(1/p)∑_h λ(h)(c−g(h))²]
                ≤ (2+E_p/2) √[(1/p)∑_h Φ(λ(h))],

where the norms use counting measure and Φ(x)=x(c−1/x)_+², with Φ(0)=0. The normalized count λ(h) enters exactly because there are pλ(h) residue pairs with difference h.

For 0≤t≤1/2 the following consequence of Pollard's inequality holds:

    (1/p)∑_h (λ(h)−t)_+ ≤ (1/2−t)² + 1/p.

Indeed at k=floor(pt)≤min(|S|,|D|), Pollard on S and −D gives ∑_h min(k,pλ(h))≥k(p−k). Subtract this from |S||D|≤p²/4 and use k/p≥t−1/p. For k>min(|S|,|D|) the left side vanishes. The elementary Pollard proof at the end of this note suffices.

Since 0≤λ≤1/2 and Φ(x)=∫_{1/c}^{1/2} 2t^−3(x−t)_+ dt for x∈[0,1/2], it follows that

    (1/p)∑ Φ(λ(h)) ≤ ∫_{1/c}^{1/2} 2t^−3(1/2−t)² dt + O_c(1/p)
                  = 2∫_{1/c}^{1/2} x(c−1/x)² dx + O_c(1/p)
                  = M + O_c(1/p).

Thus for all large p we want to charge the error in the factor √M to the prime average. To handle even highly exceptional small primes, use E_h[c−g]≤c when E_p≥2c/√M, and otherwise E_p=O_c(1). In either case

    E_h g_p(h) ≥ c−(2+E_p/2)√M−O_c(1/p).

For fixed σ₀<σ<0.49 take Q=floor(N^σ) and G(h)=∑_{p≤Q}w_p g_p(h)/W(Q). Nonnegative excess over the entire prime range bounds its restriction to this shorter range. The error above averages to o(1), so

    E_h G(h) ≥ c−(2+0.02/σ)√M−o(1) > 1/σ + Ω_σ(1).

## Popular sums

For any h with ≥N^σ representations, T=A′∩(h−B′) has at least Q members. Its residues are supported on at most pλ_p(h) classes. By Cauchy its normalized collision probability p∑ u_{T,p}² is at least 1/λ_p(h), and hence ≥g_p(h). The common sieve budget implies G(h)≤1/σ+o(1), uniformly in such h. Since G≤c, the expectation lower bound shows that a positive proportion of all ordered pairs must have a sum with fewer than N^σ representations. There are ≥N^0.98/4 pairs. Counting the low-multiplicity pairs by their sum yields |A+B|≫_σ N^{0.98−σ}. Letting σ tend to σ₀ proves the stated exponent.

## Elementary proof of the Pollard inequality used above

For nonempty subsets C,D of the prime cyclic group and k≤min(|C|,|D|), let R count representations as c+d. Then

    ∑_u min(k,R(u)) ≥ k min(p,|C|+|D|−k).

Assume |C|≥|D|, and induct on |D|. The cases k=0, |D|=1 or C the whole group are immediate. Translate D so that 0<l=|C∩D|<|D|. Otherwise every translate meeting C lies in C, forcing invariance of C under a nonzero difference of D and hence C the whole group. Translation preserves the sum under study.

The representation function is the sum of the representation functions for (C∪D,C∩D) and (C∖D,D∖C), by expanding the indicators and using commutativity. If l≥k the first term suffices by induction. If l<k the first term is everywhere at most l. Retain it fully and truncate the second at k−l. Writing s=|C|+|D|, induction gives total at least

    l(s−l)+(k−l)(s−l−k)=k(s−k),

since s−l=|C∪D|≤p. This proves the inequality.
