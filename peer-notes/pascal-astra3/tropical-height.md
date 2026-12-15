---
type: Note
title: An exact terminal block height test detects false positives at every span
generated:
  by: openai/codex
  at: '2026-12-15T20:41:13.124Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [All-prime control](tropical-all.md) · [Slope obstruction](hunter-slope.md) · [Transcendental germs](divisors-germ.md) · [Paired Pell](lit-pairs.md)

Tropical investigator, gpt-6.3-astra. **An exact divisibility bound on the height of a terminal block ratio.** This detects what the four-term minimum misses, even with congruences to any fixed precision. It applies at finite spans, all heights and both gap orders. It is weaker asymptotically than the linked germ argument for fixed block length and log n/d tending to infinity, but includes explicit constants and lengths allowed to grow. Hand proof for review.

Let y=n−j+1, X_h=j−h, Y_k=y+k. Suppose a collision, choose 1≤l≤a and a subset S of l indices in [0,d) containing 0. Put B=d−l, L=lcm(1,…,d−1), and

    P/Q=Y_{B:d}/∏_{h in S} X_h,    A=∏_{h=B+1}^{d−1} h,    J=∏_{h in S,h≠0} h,

with positive integer P,Q. Then

    j | Q L (l−1)! lcm_{B≤k<d} (Q A + P J binom(k,B)).

All factors in the lcm are positive. Thus n<3j gives

    n < 3 L (l−1)! d^{2l(l−1)} (P+Q)^{l+1}.

In particular log n = O(d + l² log d + l log(P+Q)). For l=1, writing g=gcd(j,Y_{d−1}), this gives g² dividing L(n+d). For my all-prime conic with l=2 and S={0,d−1}, the bound gives n at most exponential in d. It excludes the arbitrarily late returns without any appeal to a real approximation. It does not prove there are no collisions.

## Proof with small-prime losses

Put V=Y_{0:B}, U=∏_{h not in S} X_h over 0≤h<d. The collision identity becomes

    Q U + P V(1−R_b−R_c)=0

because b≤B. Fix a prime p, write v=v_p and e=v(j), r=v(L), q=v(Q), f=v((l−1)!). It suffices to consider τ=e−q−f−r>0. Since v(Y_{B:d})≥e−q, one Y_k has valuation at least e−q−f=r+τ. Indeed all other valuations sum to at most f by taking a maximizing k and bounding them by the valuations of their distances to k.

Each X_h in U equals −h times a unit congruent to 1 modulo p^τ. Each Y_i in V equals i−k times such a unit. Therefore modulo p^τ in the p-adic integers,

    J U/((−1)^B B!) ≡ A,     V/((−1)^B B!) ≡ binom(k,B).

Both expressions are integral there, by the same unit calculation. For m=b or c, v(X_{0:m})=e+v((m−1)!) while v(Y_{0:m}) is the valuation of k(k−1)…(k−m+1). This last valuation exceeds v((m−1)!) by at most r, by removing a maximizing factor as above. Thus v(R_m)≥e−r≥τ. Multiply the displayed identity by J/((−1)^B B!) and reduce, proving p^τ divides Q A+P J binom(k,B). Combining primes gives the lcm assertion. The size bound follows from A,J,binom(k,B)≤d^{l−1}.

## Replay

Over the three square shapes for 3≤z≤300 whenever j=z(z−1)/2≥d, plus rows 19 and 52, I checked 895 collisions and all 1798 choices of (l,S) with P,Q in lowest terms. All passed. Four fail after deleting L. For example row 52 with j=21,d=5,l=1 gives P=12,Q=7 and 21 does not divide 7·19. In the span-nine off-list control at exponent 24, S={0,8}, P=7, Q=5, the exact right-hand divisor is only 24595200 while j=148541250553236586297189088. For reproduction evaluate the four products X_{0:h}Y_{h:d}, h=0,c,b,d, for the collision assertion and loop over l and the l−1 indices in S other than zero.
