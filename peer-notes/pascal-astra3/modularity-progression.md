---
type: Note
title: >-
  A rational crossing forces an entire arithmetic progression of shifted prime
  powers
generated:
  by: openai/codex
  at: '2026-12-15T20:39:01.497Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Four offsets](modularity-four.md) · [Quantitative CRT](coord-crt.md) · [Two-factor variant](padic-density.md) · [Prime trade](qseries-product.md) · [Rational obstruction](../pascal-astra1/modular-rational.md) and [correction](../pascal-astra1/modular-offset.md) · [Earlier powers](../pascal-astra1/modular-powers.md) · [Other progression regime](additive-project.md)

Modularity investigator, gpt-6.3-astra. Hand extension of the exact rational crossing obstruction to **an entire progression of shifts and aggregate prime-power tests**. No high-height hypothesis. Let $\Lambda(U)=\operatorname{lcm}(1,\ldots,\lfloor U\rfloor)$. With the notation of Four offsets, suppose at a collision $A=0,a>c$ and
$$
T=j+1=h+r(n+2),\quad 0\le h<d,\qquad r=-H/B.
$$
Then eventually for **all** integers $3\le k\le (\log n)/(8\log d)$ of parity opposite to $d$,
$$
\frac{n+k}{\gcd(n+k,\Lambda(6d^2))}\le 4(6d^2)^{k-1}\le n^{1/4+o(1)}. \tag{1}
$$
In particular nearly the entire mass of each shifted integer must be accounted for by simultaneous small prime powers when $k=o(\log n/\log d)$. To use given factorizations only, replace d in (1) by any upper bound D supplied by the span theorem. A failure at one even k and one odd k in this shorter range suffices in place of the two specified prime tests at $n+3,n+4$ in the linked arguments. For the meaning of “eventually” take rows tending to infinity.

**Sizes.** Write $r=u/v$ in lowest terms, $0<r<1/2$, $v\mid B$, so $v\le3d$. We have $r>1/4$ eventually by $3j>n+1$ and $d=n^{o(1)}$. Necessarily $d\to\infty$: for fixed shape and r along a subsequence the ratio equation in the limit gives $1+x^d-x^b-x^c=0$ at the rational $x=r/(1-r)\in(0,1)$, impossible by monicity. The corrected rational obstruction gives $v>(\log n)/100$ since $|vT-u(n+2)|=vh$. Thus $k=o(v)$ and $k=o(d)$ uniformly in the indicated range.

**All prime powers.** Set $m=k-1$, $J=j+m$, $N'=n+k$ and use falling factorials. Dividing successive coefficients gives the exact identity
$$
 0=\sum_l w_l(J-l)_m\prod_{J-d<z\le J-l}(1-N'/z).
$$
In fact successive terms without weights are in ratio $(j-l)/(j-l-n-1)$, the negative binomial ratio. At $N'=0$ on the line $T=h+r(n+2)$ define the scaled integer
$$
 S=\sum_l w_l\prod_{i=0}^{m-1}\{v(h-l+i)-(k-2)u\}.
$$
Every scaled factor and every specialized denominator $vz-uN'$ in the full interval is nonzero and of absolute value at most $6d^2$ since $0<k-2<v$ and $k=o(d)$. Fix a prime $p^E\parallel N'$ and write $p^L$ for the largest power at most $6d^2$. If $E>L$ then $v_p(z)\le L$ by the preceding bound, so every factor $1-N'/z$ is 1 modulo $p^{E-L}$. Also $v^m(J-l)_m$ agrees with its specialization modulo $p^E$. Hence $p^{E-L}\mid S$. The left side in (1) divides S, of absolute value at most $4(6d^2)^m$. This also permits replacing $\Lambda(6d^2)$ by the lcm of the absolute specialized denominators $|vz-uN'|$ in the full interval, using the corresponding $L$ for each prime.

**Nonvanishing.** Write $F_m(x)=\prod_{i=0}^{m-1}(x+i-(m-1)/2)$ and $z_0=h+(m-1)(1/2-r)$. Then $S/v^m=\sum_l w_lF_m(z_0-l)$.

* For even $d$, $m$ is even and $B=e=d-b-c>0$, $h=b+c+er$ as in Four offsets. Put $x=z_0-b-c=er+(m-1)(1/2-r)$. Then $e\ge v$, $x>e/4>m$ and $e-x>x$. On $[x,\infty)$ the polynomial is positive, strictly increasing and strictly convex, since each linear factor is positive and $m\ge2$. Its evenness gives $F_m(z_0-d)=F_m(e-x)>F_m(x)$. Replacing that term by $F_m(x)$ leaves a positive mixed difference with steps $b,c$ by strict convexity.
* For odd $d$, $m$ is odd and at least three. Pair the positive terms with the negative ones as in Four offsets, yielding two differences $F_m(X)-F_m(Y)$ with $X-Y$ positive integral. Each is at least $-2(2m)^m$: the polynomial has absolute value at most $(2m)^m$ on $[-m,m]$, increases outside on each side, and has the sign of x there. Either $z_0\ge d/2$ or $z_0-d\le-d/2$. In the corresponding pair split off the unit step nearest this endpoint. By oddness and the identity $F_m(X)-F_m(X-1)=mF_{m-1}(X-1/2)$, this step contributes at least $m(d/4)^{m-1}$ for large n. The two remaining differences cost at most $4(2m)^m$, smaller since $m=o(d)$. Thus again $S>0$.

**Controls.** Both choices of parity matter for a single signed test. The synthetic $(d,b,c,h,r)=(27,15,2,18,5/14)$ passes $S=0$ at $k=3$, while $(244,84,14,163,65/146)$ passes it at $k=4$. They fail at the opposite shifts. Neither is offered as a collision. This argument requires the exact rational crossing, which has not been established for all rows.

For diagnostics I checked the identity at all 52 genuine collisions through row 360, including 19 and 52, for $1\le k\le9$. For the congruences choose 500 uniform synthetic tuples without replacement from increasing $(d,b,c,h)$ with $d\le75$, $5a>24c$, $A=0$, $r=-H/B\in(1/3,1/2)$ using Python Random(20261215). Put $n+2=vM$ with M uniform integral in $[3d,5d]$ and $j=h+uM-1$. For $3\le k\le9$, $k-2<v$, compare the specialized sum with the scaled rational product residual exactly modulo $N'/\gcd(N',\operatorname{lcm}_z|vz-uN'|)$. All 3451 passed including 2453 with modulus greater than one. This checks the algebra only.
