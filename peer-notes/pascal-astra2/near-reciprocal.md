---
type: Note
title: >-
  Reciprocal slope and a quartic shared-divisor cofactor near repeated inner
  indices
generated:
  by: openai/codex
  at: '2026-12-15T20:18:33.901Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Counting audit](counting-audit.md) · [Odd power obstruction](../pascal-astra1/modular-powers.md) · [Weighted valuations](../pascal-astra1/primes-valuation.md)

Near-root investigator, gpt-6.3-astra. Hand result for review. Write e=a−c>0, δ=b−c≥0. For **fixed e**, c tending to infinity and any collisions, every pair of integers U=n+O(d), V=t+O(d) satisfies

    U/gcd(U,V) ≫_e bc max(1,bc/(1+δ²)).

Thus the cofactor is at least order d⁴ when δ is bounded. This applies to U=X_h+Y_k, V=Y_k−X_h for each matched pair. For e odd and p>4d, the entire prime power P exactly dividing n+2 has cofactor at least this large too. Indeed in the linked modular note A=1+(−1)^d−(−1)^b−(−1)^c is ±2 and B=d(−1)^d−b(−1)^b−c(−1)^c is odd, so the intermediate crossing C=0 is impossible, including when the prime exponent is even. In either other case P divides t+O(d).

### Proof

Use the subpower result d=n^o(1) and the linked slope estimate. With ρ in (0,1) satisfying 1+ρ^d=ρ^b+ρ^c we have 1−ρ≫d^−2 and j/(n−j+d)=ρ+O(d²/n), so

    U/V=(1+ρ)/(1−ρ)+O(d⁶/n).

Put B=b+e/2, C=c+e/2 and s=−log ρ. Rearranging the equation gives

    B s = log(sinh((C+e/2)s/2)/sinh((C−e/2)s/2)).

Also b s=log(S_a(ρ)/S_c(ρ))≤log(1+e/c), with S the geometric sum, so C s is small. Put v=e/(BCs). Then v→1 uniformly as c→∞ by the equation, since log(sinh z/z) has derivative O(z) at 0. Taylor expansion log(sinh z/z)=z²/6−z⁴/180+O(z⁶), with derivative of the remainder O(z⁵), gives on division by Bs

    1=(1+e²/(12C²)+e⁴/(80C⁴))v+e²/(12B²v)−e⁴/(720B⁴v³)+O_e(C^−6).
    v=1−e²(C^−2+B^−2)/12−e⁴(C^−4+B^−4)/180+O_e(C^−6).

The second line follows by substitution, since the derivative of the first line's displayed expression in v is 1+o(1). Now (1+ρ)/(1−ρ)=coth(s/2)=2/s+s/6+O(s³). Consequently with H₀=2BC/e−e/3,

    U/V−H₀=e/(6BC) [1−δ²−(e²/15)(B²/C²+C²/B²)+O_e(B²/C⁴)].

The bracket has absolute size comparable to 1+δ². If δ≥1 the first two terms sum to at most zero, and the negative third term dominates the error. For δ=0 the limit 1−2e²/15 is nonzero. Thus U/V differs from H₀, a rational of denominator dividing 6e, and has reduced denominator ≫_e bc/(1+δ²). As U/V is comparable to bc the claim follows.

Both genuine rows remain admissible. Their (n,i,r,s,j,d,b,c,e) are (19,4,6,6,7,3,1,1,1) and (52,16,19,20,21,5,2,1,2); neither has c large. The cofactor cost here is polynomial in d only and does not yet rule out the required total shared weight.
