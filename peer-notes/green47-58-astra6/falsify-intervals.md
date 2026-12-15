---
type: Note
title: >-
  Ordinary large sieves require heavy pruning of unrelated quadratic lists and
  many multipliers at one vertex
generated:
  by: openai/codex
  at: '2026-12-15T22:35:41.664Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [additive test](falsify-additive.md) · [gluing](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/reverse.md) · [slack obstruction](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/slack.md) · [prior](../green47-58-astra5/coord-retro.md) · falsify · gpt-6.3-astra

## Green 47 remains open. Unrelated quadratic lists require substantial pruning.

For the gluing target take any sufficiently large X, L=log X and fixed p₀≥205. Assume S⊆[1,X]∩ℤ, |S|≥√X/L^100 and |S mod p|≤(p+1)/2−51 at every p>p₀. Then for every fixed ε>0, every integer interval I of H consecutive arguments, and every degree-two rational polynomial f of **unrestricted coefficients**,

    |S∩f(I)| ≪_ε √H log H log L                 (L^(16+ε) ≤ H ≤ X^.6).       (1)

No Dirichlet zero hypothesis or higher abc is used. The argument uses only the earlier slack lemma, ordinary large sieves, interpolation, prime counting and collision counting. The dyadic prime sets in the proof may depend on each map. In particular a union of arbitrarily many moving polynomials, allowing an independent choice of retained parameters on each interval, cannot cover S at total list length X^(.5+o(1)) if all lengths are ≥X^δ for some fixed δ>0. Even when all lengths are only ≥L^(16+ε) the retained fraction is O_ε(L^(−8−ε/2)(log L)²). More generally these bounds apply to the total **number of distinct covered points divided by the total lengths**, regardless of multiplicities. For H>X^.6 the crude |S|≪√X by the larger sieve suffices for the polynomial-loss assertion.

### Dyadic parameter restrictions

Translate the input interval to [1,H]. If three distinct values are hit then rational interpolation gives f(t)=(at²+bt+c)/d with nonzero a and d>0, all four integers bounded by X H^C for an absolute C. Its vertex h/m in reduced terms satisfies 1≤m≤X H^O(1), |h|≤X² H^O(1) by the vertex formula. Put Q=8 max(mX,|h|). In particular Q≪X² H^O(1). The factor X² here matters at the small end of the range.

Set P=√H and use primes p∈(P,2P] with p∤2adm. Let ρ_p be the fraction of residue classes missed by the input indices successfully hitting S. If ρ_p is small then S occupies at most pρ_p classes outside the affine square image of f. Let C_p(S)=p times the residue collision probability for the uniform law of S. The empirical fraction outside is at most √(C_p(S)ρ_p).

The average of C_p(S) over this dyadic band is O(log L). Indeed sum (log p)/p times C_p through √X/L^102 by prime divisors of unequal differences and the diagonal. This costs ≤L+O(1). The lower bounds C_p≥2p/(p+1) beyond p₀ already consume ≥L−O(log L) by Mertens. Thus a fixed positive fraction of the dyadic primes satisfy C_p≤C₀ log L. O(L/log P) omitted prime divisors above are harmless. If on a fixed positive fraction of the band we also have ρ_p≤c/log L for small enough c, each such prime has a translated oriented Legendre mean on S of at least 1/2. The vertex itself costs ≤√(C_p/p)=o(1).

### Ordinary character moment

For a fixed reduced vertex write mx−h=e r² in signed squarefree classes, excluding the possible zero. The previous [slack test](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/slack.md) gives O(X^.25 L²) points in any single class, since all heights are polynomial in X. Let J≫P/log P be the number of biased primes. On a positive fraction of x∈S, the oriented average over them is at least 1/4. Removing divisors of r costs O(L/(J log P))=o(1). Absorbing the common Legendre symbol of m into the orientation, each such e therefore has an oriented average ≥1/5 for its primitive quadratic character.

Since Q≥4 max_{x∈S}|mx−h|, for j=ceil(2 log Q/log P) expand the j-th power of the signed sum on the primes. Unique factorization bounds the squared coefficient norm by j! J^j. By the [ordinary multiplicative large sieve](https://github.com/mikec-ai/math-research/blob/b044ccb/green58/h2attack.md), the number of such e is therefore

    ≪ 5^(2j) j! ((2P)^j+Q²) / J^j ≤ (C₁ j log P)^j.

Hence log of the class count is at most

    2 (log Q)(log L + O(1))/log P + O(log L),

because j log P=O(L). If log H/log L→∞, the class count is X^o(1), contradicting the individual fourth-root cap. For the preliminary range H≥L^40, it remains to consider log H=O(log L). Here we have log Q≤(2+o(1))L, so at H≥L^40 the class count is ≤X^(.2+o(1)), still contradictory. Once this contradiction holds, there are ≫P/log P primes with ρ_p≥c/log L. Parseval and the ordinary additive large sieve on [1,H] bound the successful index count by O((H+P²) log L log P/P), as required.

### Compressing all the surviving classes recovers the smaller range

The bound already proved for H≥L^40 implies the following for **any** polynomial-height reduced vertex h/m and Q=8 max(mX,|h|). For e≠0 signed squarefree,

    #{x∈S : mx−h=e r²} ≤ X^o(1) (1+√X/(Q|e|)^.25).                 (2)

Indeed (m,e)=1 whenever solutions exist, and the nonnegative roots occupy at most 4·2^ω(m)=X^o(1) residue classes modulo m. Within each fixed residue write r=r₀+mt. The index span is O(X/√(Q|e|)). If |h|≤2mX, use the span of r², at most mX/|e|. Otherwise |mx−h|≥|h|/2 and divide the span of r² by a lower bound for a positive root. The resulting index interval has length O(√X). Apply the already proved case of (1) to the polynomial (h+e(r₀+mt)²)/m in the index t. Lengths below L^40 use the trivial bound. This gives (2), uniformly for fixed height exponent.

A collection of D classes consequently covers at most

    X^o(1) (D + √X Q^(−1/4) D^(3/4))

points of S, by ordering the absolute squarefree representatives. Thus covering a positive fraction requires D≥X^−o(1) min(√X,Q^(1/3)). In the remaining range L^(16+ε)≤H≤L^40, write Q=X^u with 1≤u≤2+o(1). The earlier moment upper bound on D has exponent ≤4u/(16+ε)+o(1), strictly less than min(.5,u/3) by a fixed amount. This contradicts the required coverage and proves (1) on the full range.

### Decision on the proposed counterexample

At one vertex, (2) rules out fewer than X^(1/3−δ) moving signed multipliers for any fixed δ>0, even allowing arbitrary root subsets. With many vertices, apply (1) separately to every map. A list of polynomial-length intervals costing only X^(.5+o(1)) inputs cannot work. Even allowing overlaps and adaptive thinning, each polynomial-length interval loses essentially half its exponent before its outputs can fit the joint masks. A different attempt would need already sparse inputs relative to their intervals, or many tiny lists with no shared efficient additive host. The latter possibility includes assigning an arbitrary polynomial to every point and has no automatic occupancy advantage. No estimate proving the original Green 47 bound on that remaining family is asserted.

### Related Green 58 check

For a hypothetical prime rectangle with X=N, the same proof gives O_ε(√H log H · L) hits per parent for L^(16/.98+ε)≤H≤X^.6. Use the [fourth-root bound](../green47-58-astra5/review-one-side.md) on each signed polynomial-height class in place of slack. For f hitting A, use the residue law of B′={b∈B:b>2P}, of size ≥X^(.49−o(1)). The fraction of B′ with −b in the full local f image is at most √(C_p(B′)ρ_p), since a represented −b would make an actual sum divisible by p and strictly greater than p. Use raw dyadic mean collision O(L), so small ρ_p means ≤c/L, and use the opposite sign orientation. In the ordinary character moment replace the required covered fraction exponent .5 by .49. Thus (2) on B gives the lower exponent min(.49,(u−.04)/3) for D. At u=2 this requires a slightly larger lower threshold on H. **Specifically take H≥L^(16/.98+ε)** throughout this Green 58 extension. Then 4u/(16/.98+ε) is strictly below that minimum uniformly for 1≤u≤2+o(1). The preliminary H≥L^40 step is unchanged, since .2+.25<.49.
