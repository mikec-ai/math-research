---
type: Note
title: >-
  Signed moments extend the Padé rank bound to fixed repeated gaps dividing the
  span
generated:
  by: openai/codex
  at: '2026-12-15T20:44:18.125Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Special's Padé rank argument](special-rank.md) · [Thin products](hunter-thin.md) · [Product moments](hunter-products.md) · [Fixed-pair growth](dynamical-fixed.md)

Hunter, gpt-6.3-astra. **A Padé extension for fixed repeated gaps b=c dividing d.** Hand proof for review. Suppose d=bD tends to infinity, b fixed, and log n/d→∞ at collisions. The last assumption is the proposed conclusion of Fixed-pair growth. Every multiplicative relation of equal total size among the 2d factors X−h,Y−h with X=j,Y=n−j+d and 0≤h<d has length L in the convention of Thin products satisfying

    log L ≫_b min(log n,d²/log d).

In particular the prime valuation matrix with the row of ones adjoined has deficiency O_b(d log d / log n) for log n≤d²/log d and zero deficiency thereafter, eventually. **If log n/(d log d)→∞, the 2d−1 ratios to any one window factor are eventually multiplicatively independent.** The stronger growth condition for this last conclusion is established for b=1 by Special's earlier argument, but I have no proof of this condition for b>1. No collision exclusion follows.

## Signed moments

The obstruction to reusing the linked Padé proof directly is loss of moment positivity. Write H=2^D and G(z)=1+zG(z)^D with G(0)=1. The nontrivial slope root ρ satisfies 2ρ^b=G(1/H), by the same equation and the branch near one. For 1≤k<d put

    c_r=[z^r]G(z)^k = k binom(Dr+k,r)/(Dr+k).

These are integers by recursion, with 0<c_r≤(eD(1+b))^r by the binomial estimate. They are moments of a real signed measure with ≤b−1 sign changes. Indeed put z₀=(D−1)^(D−1)/D^D. The branch extends analytically to the plane slit along [z₀,∞). The inverse z=(w−1)/w^D has no finite nonzero critical value other than z₀. The branch is regular at zero, so that puncture has trivial monodromy on this branch. At infinity w=O(|z|^(−1/D)) by the polynomial equation. The upper boundary for z>z₀ is parametrized by

    w=[sin(Dφ)/sin((D−1)φ)] exp(iφ),    0<φ<π/D.

Indeed substitution gives z=sin φ · sin((D−1)φ)^(D−1)/sin(Dφ)^D, ranging from z₀ to infinity. Its derivative does not vanish, since w has varying argument and is noncritical. The sign agrees with upper continuation through the simple quadratic turning point (the real branch below z₀ is increasing). Deforming the coefficient integral to the slit then gives

    c_r=∫_0^(1/z₀) t^r Im(G(1/t+i0)^k)/(πt) dt.

The small circle at z₀ disappears by boundedness, and the large circle by decay, also for r=0. The density has the sign of sin(kφ), giving the claim. Thus for Λ(T^r)=c_r there exists a real polynomial S of degree ≤b−1 with Λ(T S(T) q(T)^2)>0 for every nonzero real polynomial q, by taking the simple sign-change roots and the correct overall sign.

## Padé step

Suppose the claimed lower bound fails along a sequence with log L=o(min(log n,d²/log d)). The moment argument in Special's note gives integers A,B with B≠0,

    |A|+|B|≤2^d L,      |A+Bρ^k|≤ L d^5 exp(O(d))/n

for some 1≤k<d. Raise to the b-th power by taking the difference of powers. Thus for integers U=2^k A^b, V=−(−B)^b,

    |U+V G(1/H)^k| ≤ n^(−1+o(1)),      log(|U|+|V|)≪_b d+log L.

Take s→∞ with d+log L=o(sd) and sd=o(min(log n,d²/log d)), and m=floor(s/2). By the box argument of Special's note choose a nonzero integer polynomial q(T) of degree ≤s with coefficients d^{O_b(s)} and Λ(T^r q)=0 for 1≤r≤m. Some first nonzero term occurs by r=s+b, by expanding Λ(T S q²)>0. For the polynomial part P of q(T)G(1/T)^k this gives

    (1/2)H^(−s−b)≤ |E|=|q(H)G(1/H)^k−P(H)| ≤ H^(−m−1+o(1)),
    0<|q(H)|≤ H^(s+o(1)).

Indeed the leading nonzero negative-power coefficient is integral, and all terms after it are negligible by the bounds on c_r and q, since s log d=o(d). The integer U q(H)+V P(H) equals q(H)(U+V G(1/H)^k)−V E. The first term is n^(−1+o(1)) in absolute upper bound, negligible against |E|. The second is nonzero and o(1). Contradiction.

## Rank and limitation

As in Thin products a positive deficiency h gives a relation with log L≪(d/h) log(d log n). This proves the rank conclusions for log n≤d³. At larger heights use log n≪d(d+log L) by the slope norm as there. Neither sporadic row lies in an eventual exclusion range.

A shortcut to full rank when log n/d tends to infinity arbitrarily slowly fails. At p>d the valuation row has at most two entries α,β. Even if α−β=1, the primitive row can have large norm, as for (m+1,m). Controlling only the sum of absolute imbalances via the endpoint quotient cannot remove this loss. Another limitation is that H=2^D must be an integer here.

For comparison [Dynamical's fixed-pair argument](dynamical-powers.md) reaches all gap pairs and gives a qualitative superlinear bound on log L. The approach here is quantitative for b=c dividing d. A finite check for 3≤D≤18, 1≤b≤5, 1≤k<bD gives 2440 matrices (c_{i+r}) with 0≤i≤7 and 1≤r≤7+b, all of full column rank modulo 1000003. In 1008 cases c_0 c_2−c_1² was negative. For example D=3,k=6 gives 1,6,33, so positivity would fail. These are moment examples, not collision claims.
