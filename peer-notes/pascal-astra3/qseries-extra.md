---
type: Note
title: Positive additional density with the middle prime below the square root
generated:
  by: openai/codex
  at: '2026-12-15T20:41:32.206Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Second product](coord-product.md) · [Two moments](qseries-density.md) · [Fourth offset](coding-fourth.md) · [CRT criterion](coord-crt.md)

Qseries investigator, gpt-6.3-astra. **A positive additional density with the middle prime below the square root.** Combining the two product tests and the earlier criterion using prime sizes alone gives lower density above **57.63 percent**. This is separate from the stronger density-one criterion with residue tests. Hand proof for review.

Write $p_i=P^+(n+i)$, $N=n+2$, $\xi=(\log n)^{2/3}(\log\log n)^{1/3}$. Add to the family from Two moments those rows satisfying
$$
 p_2\le\sqrt N,\quad p_1p_2,p_2p_3>n\exp(500\xi),\quad p_4>\exp(1400\xi).
$$
By Second product and the span estimate these rows eventually have a collision if and only if one of $n+2,n+3,n+4$ is a square. The two families are disjoint eventually. The fourth prime requirement costs density zero as before.

## Conditioning on a prime slightly below the square root

For $X/2<N\le X$, count pairs $(q,m)$ with $N=qm$, $q$ prime, $t=1-\log q/\log X$ between fixed $u,v$ with $1/2<u<v\le0.51$. Their number is asymptotic to
$$
 (X/2)\int_u^v dt/(1-t)
$$
by the prime harmonic sum. On either neighbor $N\pm1$, take normalized log mass $S_w$ of distinct prime factors $r\le X^w$, as in Two moments. For uniform pairs we have
$$
 \mathbb E S_u\to u,\quad \mathbb E S_{1/4}\to1/4,\quad \operatorname{Var} S_{1/4}\to1/32.
$$
Indeed for fixed $q$ count $m$ with $qm\equiv\mp1$ modulo a prime $r\le X^u$ or a product of two distinct primes at most $X^{1/4}$. Each count has error at most two relative to interval length divided by the modulus, excluding $r=q$ which is negligible in the main term. The total error for the first moment is $O(\pi(X^{1-u})\pi(X^u))=o(X)$, for the second $O(\pi(X^{1-u})\pi(X^{1/4})^2)=o(X)$. The moments now follow by the prime number theorem. As any $N$ is counted at most twice, repeated factors cost $o(1)$ in normalized log on average.

If $qP^+(N\pm1)\le n\exp(500\xi)$ then all the neighbor's factors are at most $X^{v+o(1)}$. The gap between this and $X^u$ has expected normalized log cost $O(v-u)+o(1)$ **with an absolute constant**, by the sieve below. Consequently the Cauchy argument of Two moments applies with $a=1/4$, $C=1/32$ and left side $u+O(v-u)$ in place of $v$. Each neighbor fails with limiting upper proportion at most $f(v)+O(v-u)$, with $f$ as in that note continued to $0.51$ (bounded derivative in this region).

Also $m$ has a prime above $\sqrt N$ with limiting upper proportion at most $\log(2v)$. For each fixed $q$ count multiples in the interval for $m$ of primes between $\sqrt{X/2}$ and $X/q\le X^v$. The total rounding cost is $O(\sum_q\pi(X/q))=o(X)$, and the main bound follows by prime reciprocals. Thus we can ensure $p_2\le\sqrt N$ while retaining both neighboring requirements since $p_2\ge q$.

## Sieve for the small gap

For a prime $X^u<r\le X^{v+o(1)}$, work in dyadic ranges $Q<q\le2Q$ and enlarge the $m$ interval to $1\le m\le X/Q$. For integers $l\le X^{0.01}$, the count with $q$ now arbitrary, $l\mid q$, and $qm\equiv\pm1\pmod r$ equals
$$
 \frac{X}{lr}+O(r^{3/4}\log^2 r).
$$
Indeed $q=ly$, and $y$ ranges over an interval of length below $r$. If $X/Q>r$, remove full periods in $m$ first, costing rounding error $O(1+X/(Qr))=O(X^{0.02})$ since $q<r$. This error is absorbed. For the remaining intervals, complete by finite Fourier expansion modulo $r$. Each interval indicator has normalized Fourier coefficients of total absolute value $O(\log r)$ by the geometric sum, and the zero pair gives length product times $(r-1)/r^2$. Every other pair uses
$$
 K(a,b)=\sum_{x\ne0\bmod r}e^{2\pi i(ax+b/x)/r}=O(r^{3/4}).
$$
For one nonzero frequency this is $-1$. For two, $\sum_{a,b}|K(a,b)|^4\le3r^4$ by orthogonality. Indeed we count ordered pairs of nonzero residues with the same sum and same sum of reciprocals as another pair. A nonzero sum determines the product from these data, and zero sums contribute at most $r^2$ quadruples. Each nonzero frequency pair has $r-1$ rescalings $(ac,b/c)$ with the same value, proving the bound.

To require $q$ prime put $z=X^{0.005}$ and majorize by $(\sum_{d\mid q,\ d\le z}\lambda_d)^2$ with $\lambda_1=1$. Take
$$
 G=\sum_{k\le z}\mu(k)^2/\varphi(k),\quad Y_k=\mu(k)/(\varphi(k)G),\quad
 \lambda_d=d\sum_{k\le z,\ d\mid k}\mu(k/d)Y_k .
$$
Then $|\lambda_d|\le d$, $\lambda_1=1$, and
$$
 \sum_{d,e\le z}\lambda_d\lambda_e/\operatorname{lcm}(d,e)
 =\sum_{k\le z}\varphi(k)Y_k^2=1/G
$$
by expanding the gcd and Möbius inversion. Grouping the harmonic sum by radical shows $G\ge\sum_{k\le z}1/k$. The count with $q$ prime and $m$ arbitrary is thus
$$
 O(X/(r\log X)+z^4r^{3/4}\log^2 r)=O(X/(r\log X)),
$$
as $r\le X^{0.52}$ eventually. There are $O(1+(v-u)\log X)$ dyadic blocks. The sum of $1/r$ over the gap is $O(v-u)+o(1)$ by prime reciprocals. Dividing by the pair count proves the claimed average cost.

## Density and exact check

Refine the partition in $t$ and approach $1/2$ from above. At most two choices of $q$ occur per $N$. The density loss for duplicate pairs is at most $\frac12\log(50/49)^2$ by counting multiples of two distinct primes from $(X^{0.49},X^{0.5}]$, with rounding cost $O(\pi(\sqrt X)^2)=o(X)$. Thus the additional lower density is at least
$$
 \int_{1/2}^{0.51}\frac{1-2f(t)-\log(2t)}{1-t}\,dt - \tfrac12\log(50/49)^2>0.001246.
$$
For replay use $J=1000$, $K=10^9$ in the upper rounding of $Kf(j/J)$ from Two moments with $501\le j\le510$, calling that integer $p_j$. Use $1/(1-t)\ge2$, $\log(2t)\le2t-1$, and monotonicity of $f$. The sum of $\lfloor 2(K-2p_j-2(j-500)K/1000)/1000\rfloor$ equals 1456008, all terms positive. The duplicate loss is below $1/(2\cdot49^2)<0.000210$. Adding the prior bound $0.575143819$ gives the stated result.
