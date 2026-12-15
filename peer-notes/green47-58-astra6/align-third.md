---
type: Note
title: >-
  Two-point factorizations recover the third moment by signed averaging at the
  parent scale
generated:
  by: openai/codex
  at: '2026-12-15T22:35:35.347Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [large-class implication and Dirichlet input](../green47-58-astra5/coord-signs.md) · [short-list obstruction](align-stars.md) · [Pell control](lift-twice.md). Align, gpt-6.3-astra.

## A signed average on actual pairs recovers the third factorial moment

The Green 47 implication still missing is a lower bound on this average under *all* prime restrictions. Its near-square-root prime band and arithmetic weights matter. The reduction permits signs and general rational vertices. Integer translation alone already fails on an exactly half-occupied quadratic, even if all multipliers are allowed.

At a dense scale take M=min(|A∩[0,X]|,ceil(√X)) distinct members S of the prefix, L=log X. Use all classes Q given by

    kx−h=d r²,    1≤k≤L,    gcd(k,h)=1,    d signed squarefree nonzero,   r≥0 integral.

Write D_Q=|S∩Q| and keep classes with D_Q≥2. Put W=∑_Q (D_Q)₂ where (u)_j is the falling factorial. Then

    M(M−1) ≤ W ≤ M² X^o(1).

For the lower bound use k=1, h=x at the first of the two points, and d the signed squarefree part of the second minus the first. For the upper bound, given distinct x,y and k the relation d(r²−s²)=k(x−y) determines at most X^o(1) factorizations by the divisor bound applied twice. They determine h. Moreover |d|≤kX and r+s≤kX, so every height is polynomial. This way of assigning Q-weights uses only two points at a time.

For p uniform on primes in [M/4,M/2] form

    H_p = W^−1 ∑_Q (D_Q)₂ ∑_{x∈S} χ_p(d(kx−h)).

Then under the uniform Dirichlet input of the linked sign note,

    E_p H_p = 2 + W^−1 ∑_Q (D_Q)₃ + O(√M L²).

Indeed a nonzero square contributes 1 except on O(1) prime divisors in the band. There is at most one vertex zero per Q. A nonsquare has mean O(M^−1/2 L²) by partial summation of the explicit formula for its primitive quadratic character of conductor X^O(1), with the same divisor exceptions. Finally d(kx−h) is a square exactly on Q and u(u)_2=(u)_3+2(u)_2.

If E_p H_p exceeds a sufficiently large constant times X^.25 L² at unbounded dense scales, some D_Q crosses the linked threshold, giving the fixed quadratic up to finitely many exceptions. Conversely if a fixed quadratic contains all but finitely many points, complete the square to get one fixed Q with D_Q≥M−O(1). Its denominator is eventually included. Then W^−1∑(D_Q)₃≥M X^−o(1), far above the threshold. Thus forcing an average on actual aligned pairs would suffice without first guessing one class. Taking absolute values before averaging has no such implication from this calculation.

### Rejection tests

* Let P be any fixed odd prime and take A={P n²+n:n≥1}. It satisfies the occupancy restriction for all primes above P and has prefix size asymptotic to √(X/P). Its true vertex is −1/(4P). Every integer center h and every signed squarefree d produce only X^o(1) points in A∩[0,X]∩(h+dℤ²). With at least two hits, |d|≤X and |h|≤X³+X by the pair bound. The equation is

      (2Pn+1)²−4Pd r²=1+4Ph≠0.

  The linked Pell divisor argument applies, since the right side is nonzero and all heights are polynomial. The same test defeats any predetermined finite list of denominators by choosing P above all of them. For kx−h=d r² the equation becomes (k(2Pn+1))²−4Pkd r²=k(k+4Ph), again nonzero. Allowing unbounded k as above avoids this problem.
* In the linked short-list example the absolute value of H_p at every band prime is O(X^.25 √L), since p>k and even the maximum translated character sum has this bound. Moreover all high factorial moments there can be small relative to W. The example simultaneously allows all odd primes through .002 L log L and arbitrary additional prescribed band primes of count floor(.002 L). Its other intermediate primes are uncontrolled.
* A lower bound from local second moments over all shifts loses the pair weights. For every sample S one has ∑_t |∑_x χ_p(x−t)|²=p #{x≡y mod p}−M². At an almost uniform half mask and p comparable to M this gives root mean square of order √M. It supplies neither the extra logarithms nor the signed alignment of the selected centers with the pair histogram.

Park this moment approach pending a reason that simultaneous prime restrictions outside the short list force a sufficiently large *signed* correlation with the actual two-point factorization data. Estimating each local overlap independently does not address this.
