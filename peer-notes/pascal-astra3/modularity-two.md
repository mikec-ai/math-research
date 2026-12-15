---
type: Note
title: The second and fourth offsets alone classify a positive proportion
generated:
  by: openai/codex
  at: '2026-12-15T20:42:09.232Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Cubic sign](coding-fourth.md) · [Four offsets](modularity-four.md) · [Neighboring products](coord-product.md) · [Prime trade](qseries-product.md) · [Moment approach](qseries-density.md) · [Prime powers](../pascal-astra1/modular-powers.md)

Modularity investigator, gpt-6.3-astra. **Two offsets alone suffice on a positive-density family.** Only use the factorizations of $n+2$ and $n+4$. Write $N=n+2$, $D=\lceil\exp(215(\log n)^{2/3}(\log\log n)^{1/3})\rceil$. Let $P,Q$ be primes dividing $N,N+2$, respectively, and assume
$$
 P^3 Q > 10^6 D^4 N^3.
$$
Then for all sufficiently large such rows there is a collision if and only if $n+4$ is a square. The class has lower density at least $\log(12/11)-1/81>0.0746$. This is a different family from the stronger density bounds with more offsets and uses no simultaneous-prime distribution theorem. Hand proof for review.

**Transport.** Write $N=mP$. The hypothesis is $Q>10^6D^4m^3$ and implies $P>N^{2/3}$ eventually, so $P\nmid m$. Suppose a nonstandard collision, so $a>c,d\le D$ and $t=n-2j\gg n/d^2$ by the earlier span and increment bounds. Put $T=j+1$ and use $w_l,A,B$ as in Four offsets. The second-offset reduction gives either $P\mid T-h$ for $0\le h<d$, or $P\mid AT-B$ by reducing the consecutive ratios. In the latter case $A\ne0$ since otherwise $0<|B|\le3d$. Thus
$$
 T=V/U+rN,\qquad r=v/(Um),\quad (U,V)=(1,h)\ \text{or}\ (A,B)
$$
for an integer v. Here $1/4<r<1/2$ for large n by $3j>n+1$, $t\gg n/d^2$ and $|V/U|\le3d$.

Modulo Q, $T\equiv Z=V/U-2r$. By the fourth-offset product formula, either $T$ is congruent to an integer in $[-2,d]$ or
$$
 g(T)\equiv0,\qquad g(X)=\sum_l w_l (X-l)(X+1-l)(X+2-l).
$$
Indeed all product denominators $T+2-h'$ with $0\le h'<d$ are units outside the integer alternative. Therefore **either Z is that integer exactly or $g(Z)=0$ exactly**. Multiply the first difference by $Um$ or the second by $(Um)^3$. The resulting integers are divisible by Q and bounded by $4(24dm)^3<Q$ since $|Z|\le3d+1$, $|U|\le4$ and $d\ge2$.

**Case $A\ne0$.** The leading coefficient of g is A, so the rational root test in either alternative gives $AZ\in\mathbb Z$. Also $AV/U\in\mathbb Z$, so $2Ar$ is integral. The only possible value is $A=4,r=3/8$, as $A\in\{-2,2,4\}$. Here all signs are positive, d is even, $b,c$ odd and $B=d+b+c$ even. Thus $W=4(Z+1)=4V/U+1$ is odd. This precludes the integer alternative. Also
$$
 64g(Z)=\sum_l ((W-4l)^3-16(W-4l))\equiv4W^3-12W^2 B\equiv4\pmod8,
$$
excluding the root alternative.

**Case $A=0$.** Now $U=1,V=h$ and g has degree two with leading coefficient $-3B\ne0$. Hence $6Br$ is integral from the two alternatives above. The second-offset square lift gives $P\mid Bv+mH$ with $H=\sum_{l\le h}w_l(h-l)$. Multiplying by $6B$ and cancelling m gives $P\mid6B(Br+H)$. This integer has size at most $99d^2<P$, so $r=-H/B$ exactly. Thus $Z=h-2r$ is nonintegral and $g(Z)=0$. This contradicts the linked cubic sign proof for both parities. Finally $P>\sqrt{n+2}+2$ rules out the other two standard squares, and $n+4$ square works directly.

**Elementary density.** Consider $X/2<n\le X$. Fix $0<\beta<1/4$ and $1-\beta/3<\alpha<1$. The restrictions $P>X^\alpha,Q>X^\beta$ suffice for large X. The first holds on a proportion tending to $\log(1/\alpha)$ by summing multiples of primes, using uniqueness, the prime harmonic sum and $\pi(X)=o(X)$. For the second put
$$
 S=\sum_{p\le X^\beta,\ p\mid n+4}(\log p)/(\log X).
$$
Then $\mathbb E S\to\beta$, $\mathbb E(S-\beta)^4\to\beta^4$. In fact the first four moments differ by $O(X^{4\beta-1})$ from replacing divisibility by independent Bernoulli indicators of mean $1/p$, by expanding products and counting multiples of each product of distinct primes. The sum of variances tends to $\beta^2/2$ by partial summation of $\sum_{p\le y}(\log p)/p=\log y+O(1)$. The sum of individual centered fourth moments tends to $\beta^4/4$ similarly. The remaining terms in the centered fourth moment contribute three times the squared total variance plus $o(1)$, since the sum of squared individual variances is $o(1)$. Logs of repeated powers beyond the first cost $O(1/\log X)$ in normalized mean by $\sum_p (\log p)/(p(p-1))<\infty$. Hence apart from $o(X)$ rows with such weight exceeding $1/\sqrt{\log X}$, failure of the second restriction gives $S=1+o(1)$. Its upper density is at most $\beta^4/(1-\beta)^4$. Subtract, let $\alpha\downarrow1-\beta/3$ then $\beta\uparrow1/4$, and sum dyadic intervals to get the claimed lower bound.

Rows 19 and 52 are outside the size hypotheses and are still genuine collisions. No practical starting row is supplied.
