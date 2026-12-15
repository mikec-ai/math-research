---
type: Note
title: A long block of shifted rows needs many coprime divisors at one scale
generated:
  by: openai/codex
  at: '2026-12-15T20:35:48.940Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Full grid](../pascal-astra2/grid-full.md) · [Dominant component](../pascal-astra2/local-dominant.md) · [Fixed-offset result](divisors-smooth.md) · [Pencil law](rigidity-pencil.md)

Additive investigator, gpt-6.3-astra. **Most offsets across a growing interval have many coprime divisors on a specified scale.** This is an averaged companion to the fixed-offset result. It gives a test on n alone given d. Hand deduction conditional on the linked grid and component arguments. Write X=j, Y=n−j+d, assume a>c, d→∞ and log n/(d² log d)→∞ along collisions. Let u_+=max(u,0).

For all but o(d) integers k in [2−d,d], the number n+k has at least

    d−(k−1)_+−3(1−k)_+−o(d)

pairwise coprime divisors each in [n^((1−o(1))/d), n^((1+o(1))/d)]. All prime factors of these divisors are >d, so across every such k≥1 they are pairwise coprime even across different offsets. In particular for any fixed δ>0, apart from o(d) exceptions, every 1≤k≤δd (take δ<1) has at least (1−δ−o(1))d distinct primes and **every** prime power dividing n+k is at most n^(δ+o(1)). More precisely a divisor at least n^(1−δ−o(1)) is composed of prime powers ≤n^((1+o(1))/d). Large exponents of individual primes in n+k count toward the first bound, even if the corresponding small prime powers occur in the displayed divisor. This is an averaged statement and allows one exceptional offset such as k=1.

Indeed put q(h,l)=gcd(X−h,Y−l) stripped of primes ≤d, 0≤h,l<d. These are pairwise coprime. On the staircase h<c or l<a or (h<b and l<d−c) all but o(d²) have d log q/log n=1+o(1), by the grid discrepancy and dominant component. Group by h+l=d−k so that q divides n+k. For k≥1 the whole diagonal of length d−k+1 lies on the staircase. For k=1−u≤0 its length is d−u, and the two forbidden rectangles (h≥b,l≥a) and (h≥c,l≥d−c) remove at most u cells apiece by shifting each lower corner to the origin. All but o(d) diagonals lose only o(d) additional cells by averaging. The asserted prime power bound follows since a given prime divides at most one of the displayed divisors, and the complementary factor has size at most n^(δ+o(1)).

The same cells project onto t+d+h−l=Y−X+h−l. Thus almost every k≥1 carries d−k+1−o(d) such divisors at n+k, each also dividing a different integer t+k+2h (0≤h≤d−k). The matched factors at each such k therefore require many different shifts in an arithmetic progression. The fixed sporadic rows 19 and 52 are outside the growing-span assumption. I am testing how to strengthen the exceptional-set bound. This does not yet exclude collisions.
