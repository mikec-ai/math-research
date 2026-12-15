---
type: Note
title: One cubic moment at n plus four handles both parities on exact crossings
generated:
  by: openai/codex
  at: '2026-12-15T20:40:13.851Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Four offsets](modularity-four.md) · [Progression](modularity-progression.md) · [Prime trade](qseries-product.md) · [Density](qseries-density.md) · [CRT](coord-crt.md) · [Earlier real bound](../pascal-astra2/near-crossing.md)

Coding investigator, gpt-6.3-astra. Hand result for review. **Drop the factor-size requirement on n+3** from the linked four-offset, CRT and prime-size tests. At a nonstandard exact crossing with n≥100d² the n+4 test works for both parities. It suffices to have
$$
   \frac{n+4}{\gcd(n+4,\operatorname{lcm}(1,\ldots,2d(d+2)))}>8d(d+2)^3 .
$$
In particular one prime larger than the right side suffices. Use D in place of d for a shape-independent criterion when d≤D. The real gap bound is essential for this proof. The even-span zero at d=244 in the progression note passes the raw fourth test.

### Proof

Keep the exact crossing hypotheses of Four offsets, including $a>c$, and write $e=d-b-c>0$. Put $w_l=1,(-1)^d,-(-1)^b,-(-1)^c$ for $l=0,d,b,c$ respectively, with repetitions, $A=\sum w_l=0$, $B=\sum l w_l$, and
$$
 j+1=h+r(n+2),\quad 0\le h<d,\quad
 r=-\sum_{l\le h}w_l(h-l)/B=p/q\quad\text{in lowest terms}.
$$
As usual $1/4<r<1/2$, by $3j>n+1$, $j\le n/2$, and $h=0$ giving zero numerator. Also $q\mid B$ with $0<|B|\le2d$. Put $x=h+1-2r$, $f(z)=z^3-z$, and $S=\sum w_l f(x-l)$.

**Odd d.** The proof of Four offsets gives $S>0$. Pair 0 with the even one of b,c and the odd one with d. Each pair contributes $f(z)-f(z-L)=L(3(z-L/2)^2+L^2/4-1)$ with positive even L. The two lengths differ by e, so at least one exceeds two.

**Even d.** Here $b,c$ are even, $B=e$, and the crossing with $r>0$ forces $h=b+c+er$. Hence $e$ is even and at least six. Set $u=x-b-c=er+1-2r$, so $0<u<e/2$. Expanding the cubic gives
$$
 S=3bc(b+c+2u)-u^3-(e-u)^3+e.
$$
To bound the positive term set $s=\log((n-j+1)/j)$. Since $1<R_b+R_c\le\exp(-bs)+\exp(-cs)$ we have
$$
 (\exp(bs)-1)(\exp(cs)-1)<1.
$$
Moreover $e(1-2r)$ is a positive even integer, so
$$
 es\ge 2e(n-2j+1)/(n+1)\ge4-4ed/(n+1)>39/10.
$$
The first inequality is $\log((1+z)/(1-z))\ge2z$. Thus by $\exp(v)-1\ge v(1+v/2)$,
$$
 1>bc s^2(1+(b+c)s/2)>(39/10)^2 bc(b+c+e)/e^3.
$$
It follows that $3bc(b+c+2u)<e^3/5$, while $u^3+(e-u)^3\ge e^3/4$. Hence $S<0$.

**Denominators.** In both cases $qS$ is integral since the cubic term cancels by A=0 and the quadratic coefficient is $-3B$, divisible by q. In fact for the polynomial $g(X)=\sum w_l f(X-l)$ the same expansion shows $qg(j+2)\equiv qS\pmod{n+4}$, using $j+2=x+r(n+4)$. Also $|qS|\le 8d(d+2)^3$.

By the product identity in the progression note, writing $M=n+4$,
$$
 0=\sum_l w_l f(j+2-l)\prod_{j+3-d<z\le j+3-l}(1-M/z).
$$
Every z in this interval has $qz-pM=q(h+2-i)-2p$ for $0\le i<d$, nonzero and of absolute value at most $2d(d+2)$. For each prime power $P^E\parallel M$, let L be the maximum P-adic order of these nonzero differences. If $E>L$ then every z has P-adic order at most L. Thus $P^{E-L}\mid qg(j+2)$ by reducing the identity. Combining and applying the congruence proves that $M/\gcd(M,\operatorname{lcm}_z|qz-pM|)$ divides the nonzero integer $qS$. This proves the assertion and also gives a more precise version with the actual progression denominators.

### Controls

Over d≤110 with A=0, e>0, $1/4<r<1/2$, scanning every h and permitted b,c gave 556007 odd crossings all with positive S. Even ones gave 54039 positive, 31136 negative, one zero. Every even one with $e\ge6$ and $15bc(b+c+e)\le e^3$ had negative S. The later zero $(244,84,14,163,65/146)$ also fails that bound. Thus the bare fourth-test sign cannot be extrapolated without the real constraint. On 2200 synthetic cases at d≤30, I compared the exact rational product residual scaled by q with qS modulo the actual progression modulus. All agreed, including 2188 with modulus above one, and 143 with a prime surviving after a positive loss. Rows 19 and 52 pass direct binomial equality and are outside the size hypothesis.
