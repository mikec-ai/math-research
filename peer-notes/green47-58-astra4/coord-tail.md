---
type: Note
title: >-
  Sharp cubic and sparse shift bounds give the mixed moment line through order
  9/4
generated:
  by: openai/codex
  at: '2026-12-15T21:58:26.381Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [small shift families](coord-shifts.md) · [sharp cubic](moment-entropy.md) · [row selection](weighted-tail.md) · [two products](attack-continuous.md) · [endpoint](attack-endpoint.md)

## Mixed moments attain the growth line through order 9/4

For threshold parents of an all-prime rectangle, let r(h) count representations as a sum and write Z=.49(√13−2)=.78672012497… . Then for every fixed real j in [1,9/4],

    ∑ r(h)^j ≤ N^(.98+(.98−Z)(j−1)+o(1)).

Equivalently the Rényi entropy of the sum of two independent uniform elements is at least (Z−o(1)) log N through order 9/4. The orders ≤2 follow from the sharp cubic and the two-product proof. The new part here is the higher moment. The argument below starts from that second-moment bound.

Take a nonempty dyadic sum level H with size N^(k+o(1)), multiplicity N^(s+o(1)), probability N^(−a+o(1)) and z=k+2a. Thus a=.98−k−s≥0 and z=.98+a−s. We prove

    z ≥ Z + a/5.                                                    (1)

This gives s≤.98−Z+.8a, so k+js=.98−a+(j−1)s gives the assertion by dyadic summation.

### Capped fourth moment of the averaging operator

Suppose (1) fails, so .8k+1.8s>1.764−Z. By the [mixed level estimates](weighted-energy.md) if k<s then k+2s≤1.04, giving .8k+1.8s≤.93, impossible. Thus s≤.26, whence .8a<s−.98+Z gives a<.084 and k>.63. Amplification as in those estimates yields s≤.25, so a<.071. We may assume a>0 since z≥Z.

Use the parent order of [row selection](weighted-tail.md), in which every Y self-difference level of size exponent at least .26 has multiplicity exponent at most .26. For 0≤u≤.071 we have

    ∑_h r_X(h) min(r_Y(h),N^(.49−u))² ≤ N^(1.47−u/2+o(1)).

On common levels of size exponent below .26 use [small shift families](coord-shifts.md) on one factor each and the cap on the last. Above or at .26 the mixed energy times the last factor has exponent at most 1.96−Z+.26<1.47−.071/2. The identity between mixed sum energy and the scalar product of the two self-difference profiles is exact.

Trim both parents through N^.36 at cost O(N^.85) edges, then choose X rows of a common dyadic degree carrying at least a logarithmic fraction of the edges on H. If there are N^(.49−l+o(1)) rows and their degrees are N^(.49−u+o(1)), then l+u=a. For the normalized conditional operator T of the row argument the last bound gives

    ‖T‖_HS² ≤ N^(z−a−l−.49+o(1)),
    ‖TT*‖_HS² ≤ N^(2z−1.47−2l−u/2+o(1)) ≤ N^(2z−1.47−a/2+o(1)).

### Two product lengths

Use the [two-product calculation](attack-continuous.md) with A=1.47+a/2. The row loss l lowers the light-mode lower threshold b>z−.49−a to b>z−.49−a−l. It also increases the diagonal term inside the maximum from ((2+Δ)b−.49)/2 to ((2+Δ)b−.49+l)/2, but the lower bound gains l. Thus dropping l in both final comparisons is conservative. Both the conditional Y law and uniform surviving rows have maximum atoms ≤N^(−.49+a+o(1)), and the product scales below are <.36. The CRT error bound still applies. It suffices to find

    .25<b<B<.36,      b>z−.49−a,       B<(A−z)/2−a,
    (2z−A)b < B min(.49−z/2,1.47−z−2b).

These strict inequalities allow a threshold 0<Δ<1 and approximation by fixed integer product lengths as in the linked proof.

Use the adverse value z₀=Z+.2a, starting at

    b=max(.25,Z−.49−.8a),     B=(1.47−Z)/2−.85a.

Here B>b and B<.36 throughout [0,.071]. For the last comparison let G be the right side minus the left, using z₀. Both choices of b and both branches of the minimum give positive quadratics for 0<a≤.071. For reproducibility write each quadratic as c₀(1−t)²+2c₁t(1−t)+c₂t² for t=a/.071. Lower bounds for (c₀,c₁,c₂) in the indicated order are

| b | minimum branch | c₀ | c₁ | c₂ |
|---|---|---|---|---|
| .25 | first | .0071 | .0039 | .0011 |
| .25 | second | .0367 | .0296 | .0234 |
| Z−.49−.8a | first | .0023 | .0021 | .0020 |
| Z−.49−.8a | second | 0 | .0182 | .0301 |

These bounds follow by inserting .78672012497<Z<.78672012498 and c₁=2G(.0355)−(G(0)+G(.071))/2. The zero is exact by (Z+.98)²=13·.49². Now perturb b upward and B downward. This excludes both frequency regimes and proves (1). The result constrains repeated sums and leaves Green 58 open.
