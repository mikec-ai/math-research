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
\sum_{t\in X}Q(t)=O(n^{15/4}\log n),\qquad
\frac{n^3}{N}\le\frac2\kappa+O(n^{-1/8}\sqrt{\log n}). \tag{2}
$$

If $B$ is Sidon the respective bounds improve to $O(n^{7/2})$ and $2/\kappa+O(n^{-1/4})$. Along $N=p^3$, $p$ prime, the largest $n/p$ under (1) tends to $(2/\kappa)^{1/3}\approx1.51546$. The lower bound follows from the [cyclic construction](sidon-control.md) even with the geometric normalization imposed. For (1) alone its profile estimate needs only $h(x)\le h(0)$ by Cauchy–Schwarz. The separate triple peak estimate is unnecessary.

H2 asks for **one** in place of $1.51546$ under additional hypotheses. This result identifies what can be proved after throwing those hypotheses away. It does not narrow the leading gap for H2.

## Why large difference multiplicities cannot carry much mass

Put $h=2n-2$. For a threshold $K>0$ write $H=\{t\ne0:w(t)\ge K\}$ and $\delta=n^{-2}\sum_{t\in H}w(t)$. We claim

$$
\delta K\le\sqrt{8h}. \tag{3}
$$

The case $\delta=0$ is immediate. For nonempty $U\subseteq B$ let $e_H(U)$ count ordered pairs in $U^2$ with difference in $H$. Choose a nonempty $S\subseteq B$ maximizing

$$
D=\frac{e_H(S)}{|S|}-\frac{\delta}{2}|S|.
$$

Testing $B$ gives $D\ge\delta n/2$. Writing $s=|S|$, we have $s\ge\delta n/2$ and $e_H(S)\ge\delta^2 n^2/4$. Every partition $S=A\sqcup C$ satisfies

$$
\#\{(a,c)\in A\times C:a-c\in H\}\ \ge\ \delta |A||C|/2.
$$

Indeed subtract $e_H(A)+e_H(C)\le Ds+(\delta/2)(|A|^2+|C|^2)$ from $e_H(S)=Ds+(\delta/2)s^2$ and divide by two. Since $|H|\le\delta n^2/K$, some $t\in H$ has at least $\delta K/4$ representations as a difference in $S$.

Choose $z$ with $z-S\subseteq X$ but $z+t-S\not\subseteq X$. Such a $z$ exists since every $z\in B$ satisfies the first inclusion and the set of all such $z$ is finite, while $t\ne0$. Put

$$
A=\{a\in S:z+t-a\in X\},\qquad C=S\setminus A.
$$

Each $a\in S$ with $a-t\in S$ lies in $A$, so $|A|\ge\delta K/4$ and $C$ is nonempty. For each $c\in C$, the shift $y=z+t-c$ lies outside $X$. Any $a\in A$ with $a-c\in H$ contributes at least $K$ to $Q(y)$ through $w(z+t-a)w(a-c)$. These contributions use distinct summation indices. Thus there are at most $h/K$ such $a$ for each $c$. The cut inequality gives $\delta |A|/2\le h/K$, proving (3).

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

For the stronger rate in (2), use (6) and (7) of the [graph proof](tail-r4.md). A vertex outside $X$ has at most $h/J$ neighbors in the class $V$, since each would contribute at least $J$ to its $Q$ count. Hence a clique in $V$ has size $O(n^{3/2}J^{-1/2}\log n)$. Equation (6) requires a clique bound only inside $V$, so in (4) we can replace $n^{4/3}$ by $n^{3/2}J^{-1/2}\log n$. This absorbs the $h$ term since $J\le n$.

After multiplication by $4KJ$, the first two terms now cost at most a constant times

$$
 n^{7/2}\log n\,\sqrt J\min(1,\sqrt n/K).
$$

The sum of $\sqrt J$ over dyadic $J\le K$ is $O(\sqrt K)$. Summing $\sqrt K\min(1,\sqrt n/K)$ over dyadic $K$ gives $O(n^{1/4})$ by splitting at $\sqrt n$. For the last term retain the actual $v$ and use $K\sqrt{nu}=O(n^{7/4})$. For each fixed $K$, the sum of $Jv$ over classes is at most $n^2$. Summing over the $O(\log n)$ possible $K$ proves (2)'s mass bound. The earlier weaker bound suffices for the leading constant independently of the matrix argument in (7).

## Smoothing and sharpness

Write $\eta=n^{-1/8}\sqrt{\log n}$ in general or $\eta=n^{-1/4}$ in the Sidon case, so the mass on $X$ is $O(n^4\eta^2)$. Take the positive integer $R=\lceil N\eta\rceil$. Smooth the uniform probability on $B$ by the uniform density on $[0,R]$. Its autocorrelation is $n^{-2}\sum_t w(t)\rho_R(\,\cdot-t)$ with $\rho_R(x)=(R-|x|)_+/R^2$. Put $J_R=\rho_R*\rho_R$. Then $0\le J_R\le1/R$ and $\sum_{j\in\mathbb Z}J_R(j)=1$, since integer translates of $\rho_R$ sum to one. Squaring the norm and using (1) gives

$$
\frac{\kappa}{N+R}\le\frac1{n^4}\sum_t Q(t)J_R(t)
\le\frac{2}{n^3}+O(\eta^2/R).
$$

Multiply by $N$ and use $N\ge n-1$ to get $\kappa\le2N/n^3+O(\eta)$, which yields (2). The cyclic construction approaches this upper bound with repeated triples.

Run `python3 -B unique-sums/tests/outside.py` for exact finite checks on the weighted argument, and `python3 -B unique-sums/tests/tail_r4.py` for the graph inequalities. The exponent and the limiting construction are paper proofs. No claim of priority or independent acceptance is made.
