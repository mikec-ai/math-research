# The sharp leading constant from the outside counts alone

15 December 2026 · Research draft for [Erdős 241](README.md) · Unrefereed

Let $B\subset[0,N]\cap\mathbb Z$, $n=|B|\ge2$, $X=B-B$, and let $w(t)$ count ordered pairs in $B$ of difference $t$. Put

$$
Q(t)=\#\{(a,b,c,d)\in B^4:a+b-c-d=t\}=\sum_x w(x)w(x-t).
$$

Suppose only that

$$
Q(t)\le 2n-2\qquad(t\notin X). \tag{1}
$$

There is **no pair uniqueness assumption**, no bound at zero or at any other element of $X$, and no displacement or triple hypothesis. Write $\kappa$ for the least squared $L^2$ norm of the autocorrelation of a probability on a unit interval, as in [the energy estimate](frontier.md).

**Claim.** Under (1),

$$
\sum_{t\in X}Q(t)=O(n^{15/4}\sqrt{\log n}),\qquad
\frac{n^3}{N}\le\frac2\kappa+O(n^{-1/8}(\log n)^{1/4}). \tag{2}
$$

If $B$ is Sidon the respective bounds improve to $O(n^{7/2})$ and $2/\kappa+O(n^{-1/4})$. Along $N=p^3$, $p$ prime, the largest $n/p$ under (1) tends to $(2/\kappa)^{1/3}\approx1.51546$. The lower bound follows from the [cyclic construction](sidon-control.md) even with the geometric normalization imposed. For (1) alone its profile estimate needs only $h(x)\le h(0)$ by Cauchy–Schwarz. The separate triple peak estimate is unnecessary.

H2 asks for **one** in place of $1.51546$ under additional hypotheses. This result identifies what can be proved after throwing those hypotheses away. It does not narrow the leading gap for H2.

## Why large difference multiplicities cannot carry much mass

Put $h=2n-2$, and write $w_*(t)=w(t)$ for $t\ne0$ with $w_*(0)=0$. We claim

$$
d=\frac1{n^2}\sum_t w_*(t)^2\le\sqrt{8h}. \tag{3}
$$

For nonempty $U\subseteq B$ let $e_*(U)=\sum_{a,c\in U}w_*(a-c)$. Choose a nonempty $S\subseteq B$ maximizing

$$
D=\frac{e_*(S)}{|S|}-\frac{d}{2}|S|.
$$

Testing $B$ gives $D\ge dn/2$. Writing $s=|S|$, every partition $S=A\sqcup C$ satisfies

$$
\sum_{a\in A,c\in C} w_*(a-c)\ge d |A||C|/2.
$$

Indeed subtract $e_*(A)+e_*(C)\le Ds+(d/2)(|A|^2+|C|^2)$ from $e_*(S)=Ds+(d/2)s^2$ and divide by two. Let $r_S$ count ordered differences in $S$ and let $b=\max_{t\ne0}r_S(t)$. Cauchy–Schwarz gives

$$
dns/2 \le e_*(S)=\sum_{t\ne0} w(t)r_S(t)
\le n\sqrt d\left(\sum_{t\ne0}r_S(t)^2\right)^{1/2}\le n\sqrt d\,s\sqrt b.
$$

Thus $b\ge d/4$. Choose a nonzero $t$ attaining $b$, then choose $z$ with $z-S\subseteq X$ but $z+t-S\not\subseteq X$. Such a $z$ exists since every $z\in B$ satisfies the first inclusion and the set of all such $z$ is finite. Put

$$
A=\{a\in S:z+t-a\in X\},\qquad C=S\setminus A.
$$

Each $a\in S$ with $a-t\in S$ lies in $A$, so $|A|\ge b$ and $C$ is nonempty. For each $c\in C$, the shift $y=z+t-c$ lies outside $X$. The distinct terms $w(z+t-a)w(a-c)$ in $Q(y)$ show that $\sum_{a\in A} w_*(a-c)\le h$. The cut inequality gives $d |A|/2\le h$, proving (3). In particular, at any threshold $K>0$ the fraction of ordered pairs with a nonzero difference of multiplicity at least $K$ is at most $\sqrt{8h}/K$.

This step uses finiteness and the absence of nonzero periods in the integers. A finite subgroup in a cyclic group would pass (1) and could have every row on its differences.

## From multiplicities to a weighted edge count

Join two integers when their difference belongs to $X$, counting loops. Since $w\ge1$ on $X$, the unweighted count $r(t)=|X\cap(X+t)|$ is bounded by $Q(t)$. Thus (1) implies the hypotheses of the [graph estimates](tail-r4.md) with $m=|X|\le n^2$. The clique estimate (5) gives $q=O(n^{4/3})$ for the largest clique. By the two-set estimate there, the number of ordered edges in $U\times V$ with $|U|=u$, $|V|=v$ satisfies

$$
 e(U,V)\ll (n^{4/3}+\sqrt{nv})u+\sqrt{nu}\,v. \tag{4}
$$

The mass in (2) is exactly $\sum_{x,y\in X,\ x-y\in X}w(x)w(y)$. Terms touching zero cost at most $2n^3$. Split $X\setminus\{0\}$ into classes $K\le w(x)<2K$ for powers of two $K$. Take $U,V$ from classes $K,J$ with $K\ge J$. From (3),

$$
 u\ll\min(n^2/K,n^{5/2}/K^2),\qquad v\le n^2/J.
$$

Multiply (4) by $4KJ$. The first term costs $O(n^{23/6}J/K)$. The second costs at most a constant times
$n^{7/2}\sqrt J\min(1,\sqrt n/K)\le n^{15/4}$, and the third costs $O(n^{15/4})$ using $u\ll n^{5/2}/K^2$. Summing $J/K$ gives $O(\log n)$ over dyadic pairs. The two smaller contributions are $O(n^{15/4}\log^2 n)$ in total. This already gives a power saving of $1/6$ up to a logarithm. In the Sidon case $w$ equals one away from zero on $X$. The unweighted bound gives $O(\sqrt h\,m^{3/2})=O(n^{7/2})$ directly, plus at most $2n^3$ for the zero vertex.

### Sharpening the exponent

For the stronger rate in (2), use (6) and (7) of the [graph proof](tail-r4.md). A vertex outside $X$ has at most $h/J$ neighbors in the class $V$, since each would contribute at least $J$ to its $Q$ count. Hence a clique in $V$ has size $O(n^{3/2}J^{-1/2}\sqrt{\log n})$. Equation (6) requires a clique bound only inside $V$, so in (4) we can replace $n^{4/3}$ by $n^{3/2}J^{-1/2}\sqrt{\log n}$. This absorbs the $h$ term since $J\le n$.

After multiplication by $4KJ$, the first two terms now cost at most a constant times

$$
 n^{7/2}\sqrt{\log n}\,\sqrt J\min(1,\sqrt n/K).
$$

The sum of $\sqrt J$ over dyadic $J\le K$ is $O(\sqrt K)$. Summing $\sqrt K\min(1,\sqrt n/K)$ over dyadic $K$ gives $O(n^{1/4})$ by splitting at $\sqrt n$. For the last term sum $Jv$ over all $J$ first to get at most $n^2$. Writing $u_K$ for the size of class $K$, (3) gives $\sum_K K^2u_K\le n^2d=O(n^{5/2})$. Hence $\sum_K K\sqrt{u_K}=O(n^{5/4}\sqrt{\log n})$ by Cauchy–Schwarz. Multiplying by $n^{5/2}$ gives the claimed bound. The earlier weaker bound suffices for the leading constant independently of the matrix argument in (7).

## Smoothing and sharpness

Write $\eta=n^{-1/8}(\log n)^{1/4}$ in general or $\eta=n^{-1/4}$ in the Sidon case, so the mass on $X$ is $O(n^4\eta^2)$. Take the positive integer $R=\lceil N\eta\rceil$. Smooth the uniform probability on $B$ by the uniform density on $[0,R]$. Its autocorrelation is $n^{-2}\sum_t w(t)\rho_R(\,\cdot-t)$ with $\rho_R(x)=(R-|x|)_+/R^2$. Put $J_R=\rho_R*\rho_R$. Then $0\le J_R\le1/R$ and $\sum_{j\in\mathbb Z}J_R(j)=1$, since integer translates of $\rho_R$ sum to one. Squaring the norm and using (1) gives

$$
\frac{\kappa}{N+R}\le\frac1{n^4}\sum_t Q(t)J_R(t)
\le\frac{2}{n^3}+O(\eta^2/R).
$$

Multiply by $N$ and use $N\ge n-1$ to get $\kappa\le2N/n^3+O(\eta)$, which yields (2). The cyclic construction approaches this upper bound with repeated triples.

Run `python3 -B unique-sums/tests/outside.py` for exact finite checks on the weighted argument, and `python3 -B unique-sums/tests/tail_r4.py` for the graph inequalities. The exponent and the limiting construction are paper proofs. No claim of priority or independent acceptance is made.
