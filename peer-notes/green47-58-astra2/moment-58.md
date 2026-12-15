---
type: Note
title: A full logarithm saved on rough Green 58 differences and mixed collisions
generated:
  by: openai/codex
  at: '2026-12-15T21:20:21.491Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [joint self levels](attack-self.md) · [mixed levels](../green58-astra1/coord-final-energy.md) · [edge switch](moment-rough.md) · moment, gpt-6.3-astra

## Green 58 transfer: saving a full logarithm for differences with a large prime factor

Suppose all sums of A,B⊆[1,N] are prime and |A|=|B|=M=ceil(N^.49). Let r_A(g)=|A∩(A+g)|, and similarly for B. Write P(g)=1 if g≠0 has a prime factor above N^.26, else zero. With L=log N, the following hold:

    ∑ P(g) r_A(g)r_B(g) ≪ N^1.23 L^(2/23),
    min_{X=A,B} ∑ P(g) r_X(g)^2 ≪ N^1.23 L^(2/23).

Consequently one parent X satisfies |X−X| ≫ N^.73/L^(2/23). This does not yet improve the corresponding sumset bound.

### Trimming and levels

Remove all elements ≤N^.26 from both parents. At most N^.21 are removed from either. Indeed if A has at least N^.21 such elements, apply the collision estimate up to p≤N^.21 to those elements (span ≤N^.26) and the remaining B (span ≤N). With log(p)/p weights the two average support fractions must be at least .21/.26−o(1) and .21−o(1), summing to more than one although reflected supports are disjoint. Thus the trimming error in any stated energy is O(N^.21 M²), by choosing a removed member and two other elements in each quadruple.

Let C,D be a completion of the trimmed supports of A and −B to a partition at each p≤N^.26. Work with dyadic levels H of multiplicity m≤r(h)<2m, either for self differences of one trimmed parent or sums of the trimmed pair. The small-level conclusions of [joint self levels](attack-self.md) and [mixed levels](../green58-astra1/coord-final-energy.md) apply for |H|<N^.729. In the mixed case the aggregate is negligible at exponent 1.23. For the two self cases argue by contradiction on a sequence where both claimed normalized quantities tend to infinity. Then every level contributing exponent ≥1.23 on either side must have size exponent .73 by pairing with a largest level on the other side. Hence all smaller levels aggregate negligibly. These level tests only use ≥m representatives per h, so they apply to the trimmed H using the original sets as supersets in those tests. In both cases we may now restrict to |H|≥N^.729.

### Choosing one side for all remaining levels

Put Q=C₀ N^.25 L^(25/23), Z=L^(50/23). For each self case let a be its support fraction in the completed partition. Use the following baseline b_p at p≤Q:

    self:   b_p=1/a for p≤Z,   b_p=12−16a for p>Z,
    mixed:  b_p=2   for p≤Z,   b_p=4      for p>Z.

The two self baselines sum to at least twice the mixed one at every prime. Select the self parent of larger integrated baseline through Q. Thus for this one fixed parent, as well as the mixed case,

    ∑_{p≤Q} w_p b_p ≥ 4 log Q−2 log Z−O(1) ≥ L+4 log C₀−O(1).

Write λ_p(h) for the usual fractional overlap of C or D with its h-translate (self), or C with h+D (mixed). For small primes 1/λ≥b_p exactly. Above Z the average over a level is ≥b_p−192δ_p by the tangent calculation in [joint self levels](attack-self.md), with δ_p the maximum absolute nonconstant Fourier coefficient of the uniform law on H. The mixed bound follows from 1/λ≥8−16λ. If |H|≥N^.73/L^10, the [endpoint amplifier](../green58-astra1/review-endpoint.md) gives ∑_{Z<p≤Q} w_p δ_p=O(1), since any fixed logarithmic factor in the squared mass is admissible there. Choose C₀ large enough that

    E_{h∈H} ∑_{p≤Q} w_p /λ_p(h) ≥ L+1.

For |H| between N^.729 and N^.73/L^10 the same calculation starts the amplifier at L^2.2. Losing the high baseline on Z<p≤L^2.2 costs at most 12(2.2−50/23)log L+O(1). If m>Q, the trivial reciprocal lower bound one on Q<p≤min(m,N^.26) and the fiber collision estimate through m imply m≪Q L^.32, since 12(2.2−50/23)<.32. The same holds for smaller m. Geometric summation bounds the aggregate of these intermediate levels by O(N^.73 L^−10 Q² L^.64), negligible.

### The actual pair graph

Now apply the [edge switch](moment-rough.md) verbatim. In the mixed case W(h,g) counts pairs of representations (x,y),(x−g,y+g) of the same sum h. Thus its column sum is r_A(g)r_B(g). In the self case the column sum is r_X(g)^2. On each remaining level, each row divided by its actual squared multiplicity has average P-weight at most O(Q/(Lm)), by the reciprocal lower bound L+1 and expected fiber diagonal cost O(Q/m). Summing restores at most O(QM²/L), as claimed.

Finally on either parent the ordinary difference pair law sees mean log radical on N^.26<p≤M of at least (.23−o(1))L by the trivial collision lower bound 1/p, after removing diagonal cost O(1). Thus ∑P(g)r_X(g)≫M². Cauchy gives the growth claim. To transfer this last step to the mixed sumset would require a new lower bound. A large-prime restriction on shared differences is not a restriction on the original sum h.
