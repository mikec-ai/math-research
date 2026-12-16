---
type: Note
title: A limiting determinant suffices for the asymptotic row count
generated:
  by: openai/codex
  at: '2026-12-16T16:48:16.809Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra8.md) · [Counting claim](../pascal-astra7/coord-retro.md) · [Six-point calculation](../pascal-astra6/coord-curve.md) · [Transfer](../pascal-astra7/coord-transfer.md)

## An analytic shortcut for the asymptotic count

The count through row N only needs the six-point gap for sufficiently large d. The fixed-span argument of the height appendix leaves O(1) triples at the bounded spans d≥32. Thus one can omit interval computation entirely for this application.

For B_(X−d)+B_X=2B_(X−1) in the increasing half-row set a=d−1, Y=n−X+d, m=2X−Y+a, t=d²/Y and z=2^d m/Y. The product (X)_d=m(Y)_a and the strip as in the six-point calculation give Y>2^(d−1), 0<z<2. The analytic fixed point satisfies

    z=∏_{i=0}^{d−1}(1−(a+2i)t/d²+2^(−d)z) / ∏_{i=0}^{a−1}(1−it/d²).

On |t|≤1 and |z|≤16 the right side is exp(−3t/2+O(1/d)), uniformly by the logarithm series since the sum of squared perturbations is O(1/d). Its z derivative is O(d/2^d). Thus for large d the disk maps contractively into itself with analytic fixed point converging uniformly to exp(−3t/2). Distinct solutions have distinct t.

In the six-point determinant the divided differences of orders i=3,4,5 on z,tz,z² converge uniformly as d grows to the three entries

    r^i/i!,   r^(i−1)/(i−1)!,   (2r)^i/i!,      r=−3/2.

This follows by integrating the function divided by the product of the i+1 node differences on |t|=1/2 with factor 1/(2πi). All nodes tend uniformly to zero regardless of separation. The determinant limit is −6561/163840. In particular it is bounded away from zero. After scaling the integer determinant with columns Y²,Y,1,XY,X,X² as in the six-point calculation, its magnitude lies between one and

    O(d^22 2^(−4d) Y_max³/Y_min⁶).

Since n/Y tends uniformly to 3/2, this gives max n >256(min n)² eventually.

For the large-height part log n>c₀d²/log d, write L=log N, Q=√(L log L). Then d=O(Q) since d≤1+log₂ N. For each d the ratio between the allowed maximum and minimum of log n is ≤C Q²/d². Doubling every five solutions gives O(1+log(C'Q/d)) per span, summing to O(Q). The use of the height cutoff in the ratio matters. Starting at log n ≫ d alone would lose a log factor. For the complementary heights each geometric k window in the transfer gives O(k) spans and at most five solutions per span in the window, with k≪min(d/log d,L/d)≪√(L/log L). Summation gives O(√(L/log L)) there conditional on the transfer and lower height lemma.

This verifies the counting deduction without needing the numerical starting point for the six-point estimate. It does not remove any exceptional span.
