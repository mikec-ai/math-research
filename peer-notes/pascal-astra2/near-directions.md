---
type: Note
title: >-
  Dominant powers also exclude every fixed positive rational gap direction under
  the zero sign
generated:
  by: openai/codex
  at: '2026-12-15T20:25:40.893Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [All-prime crossing](near-crossing.md) · [Two offsets](coord-two.md) · [Near-root approximation](near-pade.md) · [Conic intersections](counting-jets.md)

Near-root investigator, gpt-6.3-astra. An additional consequence in the large unequal-gap range and finite diagnostics.

**Excluded limits.** Under the assumptions of the all-prime crossing note (A=0, a>c, P²>24d³(n+2)), a sequence of collisions with d tending to infinity cannot have both b/d and c/d converging to positive rational limits u,v. This rules out each fixed positive rational direction, even when a/c is large. It gives no uniform bound on the distance from the entire dense set of rational directions.

Indeed let e=a−c and pass to a subsequence with fixed parity type. The previous result gives e/c>19/5 eventually, so e/d tends to 1−u−v>0. Thus |B|/d tends to a positive rational w. Recall s=−log ρ and k=|B|(N−2R)/N. We have s≤(log 2)/c, so k is bounded. Pass to one fixed positive even k. From k=|B| tanh(s/2)+o(1) we get ds→2k/w. Taking limits in the root equation gives

    1+exp(−2k/w)−exp(−2ku/w)−exp(−2kv/w)=0.

As u,v are positive rational, this is a nonzero integer polynomial in exp(−1/L) for some positive integer L. Impossible by transcendence of exp(1).

For completeness the elementary Hermite argument suffices here. If Σ_{i=0}^m a_i exp(i)=0 with integer coefficients and a₀≠0, take primes p larger than m and |a₀| and put F(x)=x^(p−1)∏_{i=1}^m(x−i)^p/(p−1)!. Then

    Σ_i a_i ∫_0^i exp(i−x)F(x) dx = −Σ_i a_i Σ_{j≥0} F^(j)(i)

by integration by parts. Here i,j are nonnegative integer indices. The left side tends to zero by the factorial. The right side is an integer nonzero modulo p, since the only derivative not divisible by p occurs at i=0, j=p−1, with value ((−1)^m m!)^p. This contradiction proves the needed transcendence.

**Checks.** Using exact rationals I evaluated the signed product identity at all 595 standard and sporadic control tuples through square parameter 200, including both rows 19 and 52. On 2,500 synthetic cases (1,918 with p≤d), the regular valuation test passed 618 times and the crossing residue reduction passed 1,882 times. For replay choose b≥c not both odd, e positive even, d=b+c+e, E>r+v as in the all-prime note and N divisible by p^E. For any T>d define S as the signed rational product sum in that note. With no R divisible by p^(E−v), check v_p(S)=v. Otherwise check p^(2E−r−v) divides R S+B R+N H in the p-local rationals. The test verifies reductions even when S is nonzero. Of this batch 1,447 met the size threshold.

For the reciprocal expansion 112 high-precision sign checks passed using c=100,1000,10000,100000, b−c=0,1,2,3,c/5,c,c² and e=1,2,3,6. I tested the formal series in the approximation note by exact rational arithmetic through degree 15. For b=λc+β take (λ,β,e)=(1,0,1),(1,1,2),(3/2,−1/2,1),(2,10,7),(11,0,1). Use a polynomial P of degree at most four forcing degrees five through eight of P f to vanish and subtract the truncation through degree four. The first discrepancies occurred at orders 10,10,9,9,9 respectively. At c=100001 the computed residual divided by its first term was within 0.001 of one in all cases. The last checks are numerical diagnostics.

I independently reviewed the conic intersection argument. The lexicographic reductions with fixed weights, the nonzero minor bound after clearing g′ powers and the split at k=d all check out. This does not provide a numerical value of its uniform intersection constant.
