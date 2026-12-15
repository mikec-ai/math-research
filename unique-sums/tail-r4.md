# Bounding the fourth moment from the counts outside a set

15 December 2026 · Written argument and finite controls for the [Sidon relaxation](sidon-control.md) · Unrefereed

Let $X=-X\subset\mathbb Z$ be finite, $0\in X$, $m=|X|$, and let
$r(t)=|X\cap(t+X)|$ count ordered differences. Assume only $r(t)\le h$ for $t\notin X$, with $h\ge 1$. Put

$$
T=\sum_{t\in X}r(t),\qquad S=\sum_{t\in X}r(t)^2,\qquad E=\sum_t r(t)^2 .
$$

Here $E$ is the fourth moment of the exponential sum of $X$ on the unit circle with probability measure. **Claim.** Uniformly,
$S=O(hm^2)$ and $T=O(\sqrt h\,m^{3/2})$. If $h\to\infty$ and $h/m\to0$, then

$$
S\le(1/2+o(1))hm^2,\qquad
T\le(1/\sqrt2+o(1))\sqrt h\,m^{3/2},\qquad
E\le(3/2+o(1))hm^2 .
$$

In particular $h\asymp\sqrt m$ gives $T=O(m^{7/4})$. These are upper bounds. Sharpness in this regime remains open here.

## Three ways to split four letters

Join $a,b\in\mathbb Z$ when $a-b\in X$, including a loop at every vertex. Two nonadjacent vertices have at most $h$ common neighbors in the whole graph. For a finite set $U$ let $e(U)$ count ordered adjacent pairs in $U$, including loops once. Write $W_t=X\cap(t+X)$ and $I=\sum_{t\in X}e(W_t)$.

There are $E$ ordered solutions of $a+b+c+d=0$ in $X$. Each of $a+b\in X$, $a+c\in X$, $a+d\in X$ holds on $S$ solutions. Each pair of events holds on $I$ solutions. For the first two, fix $t=a+b\in X$. Then $a,-c\in W_t$, and their adjacency says $a+c\in X$. Conversely this determines $b,d$ uniquely. Inclusion and exclusion and the assumed cap give

$$
3(S-I)\le E\le S+h(m^2-T),\qquad T^2\le m S. \tag{1}
$$

Thus the key is to control the induced edge counts on the smaller sets $W_t$.

## Cliques and translations

Let $q$ be the largest size of a clique in the whole graph. Every clique fits into a translate of $X$, so this maximum exists. If $C$ is a maximal clique and $y\notin C$, some $x\in C$ is nonadjacent to $y$. Thus $y$ has at most $h$ neighbors in $C$. In particular distinct maximal cliques meet in at most $h$ vertices.

Fix a clique $C$ of size $q$. For $t\ne0$ the translate $C+t$ is a distinct maximal clique, since a finite nonempty integer set has no nonzero period. Hence $r_C(t)=|C\cap(C+t)|\le h$. As $C-C\subseteq X$,

$$
q(q-1)\le h(m-1). \tag{2}
$$

## An induced edge bound

For every $L\ge\max(q,4h)$ and every finite $U\subset\mathbb Z$ of size $s$,

$$
e(U)\le Ls+4hs^2/L. \tag{3}
$$

Induct on $s$, starting from zero. Choose a vertex of minimum closed degree $k$ in $U$, with neighborhood $W$ in $U$ of size $k$, including itself. If $k\le L/2+4hs/L$, delete this vertex. This removes $2k-1\le L+4h(2s-1)/L$ ordered pairs, enough for induction.

Otherwise $k^2>8hs$ by the arithmetic and geometric mean inequality, and $k>2h$. Each vertex of $U\setminus W$ has at most $h$ neighbors in $W$, by nonadjacency to the chosen vertex. Since every vertex in $W$ has degree at least $k$ in $U$, at most $h(s-k)$ ordered pairs in $W^2$ are nonadjacent. More than $k/2$ vertices in $W$ therefore miss at most $k/4$ of $W$ each. Any two of these have at least $k/2>h$ common neighbors, so form part of a single clique.

Extend this clique to a maximal clique in the whole graph. Its intersection with $U$ has size $c>k/2>L/4$. Delete the intersection. The preceding maximality observation bounds the cost by

$$
c^2+2h(s-c)\le Lc+4h\big(s^2-(s-c)^2\big)/L,
$$

using $c\le L$ and $4c/L\ge1$. This proves (3).

## Two applications of the bound

Sum (3) over $U=W_t$, $t\in X$. Then $I\le LT+4hS/L$, so (1) gives

$$
(2-12h/L)S\le (3L-h)T+hm^2. \tag{4}
$$

We may restrict to $h\le m$ since $S\le m^3$. First take $L=\max(q,12h)$. By (2), $L=O(\sqrt{hm})$. Substitute $T\le\sqrt{m S}$ in (4) and solve the quadratic in $\sqrt S$ to get $S=O(hm^2)$.

For a stronger bound on $q$, fix $t\in X\setminus\{0\}$ and put $b=r_C(t)$. The $b$ translates $C-x$ with $x,x+t\in C$ each contain $0,t$, hence lie in $W_t$. Each pair meets in at most $h$ points. The sum of their indicators has mass $bq$ and squared norm at most $bq+b(b-1)h$. Cauchy–Schwarz gives $bq^2\le r(t)(q+bh)$, also true for $b=0$. Sum over nonzero $t\in X$ and use $\sum_{t\ne0}r_C(t)^2\le hq(q-1)$. This gives

$$
q^3(q-1)\le qT+h\sqrt S\sqrt{hq(q-1)},\qquad
q=O\big((m\sqrt{mh}+mh^2)^{1/3}\big). \tag{5}
$$

In the asserted limiting regime $q/\sqrt{hm}=O(h^{-1/3}+(h/m)^{1/6})=o(1)$. Take $L=\max(q,12h,h^{3/4}m^{1/4})$ in (4). Now $h/L=o(1)$ and $L=o(\sqrt{hm})$. Thus $I=o(hm^2)$ and (1) proves all three leading estimates. The relative error in these upper bounds is $O(h^{-1/3}+(h/m)^{1/6})$.

## An asymmetric bound for two sets

For arbitrary nonempty finite $U,V\subset\mathbb Z$ put $u=|U|$, $v=|V|$ and let $F$ count ordered adjacent pairs in $U\times V$. For $L\ge\max(q,4h)$ and $A=L+4hv/L$,

$$
F^2\le4AuF+16huv^2,\qquad
F\le4Au+4\sqrt{hu}\,v. \tag{6}
$$

Taking $L=\max(q,4h,\sqrt{hv})$ gives $F=O((q+h+\sqrt{hv})u+\sqrt{hu}\,v)$. The coefficient of $q$ uses the size of just one side, which may be chosen freely.

Suppose $F>0$. Use separate copies of the two sets, even if they overlap. Repeatedly remove vertices on the first side of current degree less than $F/(4u)$ and on the second side of degree less than $F/(4v)$, until neither operation applies. At most $F/2$ pairs are lost. In the surviving second set $V'$ choose a vertex $x$ of minimum degree **within** $V'$, counting loops. This degree is at most $A$ by (3).

The neighbors $W$ of $x$ on the surviving first side number at least $F/(4v)$. Each vertex in $V'$ nonadjacent to $x$ has at most $h$ neighbors in $W$. Counting from both sides now gives

$$
\frac F{4u}|W|\le A|W|+hv.
$$

Divide by $|W|$ and substitute the lower bound just obtained. This proves the quadratic inequality, and the displayed upper bound follows by solving it.

In fact (3) only needs $L$ at least the largest size of a clique contained in $U$, besides $L\ge4h$. The induction uses the clique bound just for the size $c$ of an intersection with the current subset. Consequently (6) only needs the clique bound **inside $V$**.

## A smaller clique bound for vertices of large weight

Here is an optional refinement for weighted applications. Suppose a symmetric $H\subseteq X$ has the property

$$
|\{c\in H:y-c\in X\}|\le g\quad(y\notin X),\qquad g\ge1 .
$$

For instance if $w$ is a positive integer weight on $X$, zero outside, and $w*w\le h$ outside $X$, take $H=\{w\ge K\}$ with $w$ even, $1\le K\le h$, and $g=h/K$. **Every clique $C\subseteq H$ has size**

$$
k=|C|=O(\sqrt{mg\log(2m)}). \tag{7}
$$

To prove this, assume $k\ge2$ and set $R=k^2/(2m)$. For $d\in C-C$ write $r_d=|C\cap(C+d)|$. Put a symmetric nonnegative matrix on $C$ by

$$
P_{ab}=\sum_{d:\ r_d\ge R,\ a-d,b-d\in C}\frac1{r_d}.
$$

Each row sums to at most $k$. The whole matrix sums to $\sum_{r_d\ge R}r_d\ge k^2/2$ since $C-C\subseteq X$. For sets $A,B\subseteq C$ let $P(A,B)$ denote the sum on the corresponding rectangle.

Choose $\delta=1/\log(2k)$ and a nonempty $A\subseteq C$ maximizing $P(A,A)/|A|^{1+\delta}$. Put $s=|A|$ and $D=P(A,A)/s$. Comparing with $C$ gives $D\ge k/(2e)$. For every partition $A=G\sqcup F$,

$$
P(G,F)\ge\delta D|G||F|/s .
$$

Indeed the two diagonal blocks sum to at most $sD(x^{1+\delta}+(1-x)^{1+\delta})$, where $x=|G|/s$, and $x^\delta\le1-\delta(1-x)$ on $[0,1]$.

For any integer $z$, take $G=\{a\in A:z+a\in X\}$ and $F=A\setminus G$. If $a\in F$, at most $g$ of the $d$ with $a-d\in C$ have $z+d\in X$, by the hypothesis at $z+a$. Each contributes at most one to $P(\{a\},G)$. For any other $d$ at most $g$ elements $b\in G$ have $b-d\in C$, by the hypothesis at $z+d$ using $d-b\in H$. Thus

$$
P(\{a\},G)\le g+kg/R .
$$

As $R\le k$, the cut bound implies that either $G=A$ or $|G|/s\le4e g/(\delta R)$.

Suppose now that $R>1000 g/\delta$. We show a fixed nonzero translation carries every full copy $z+A\subseteq X$ to another full copy. Define
$J=\{d:r_d\ge R,\ |A\cap(C+d)|>g\}$. Whenever $z+A\subseteq X$, every $d\in J$ has $z+d\in X$, again by the hypothesis and symmetry of $H$. Moreover

$$
\sum_{a\in A}|\{d\in J:a-d\in C\}|\ge P(A,A)-skg/R\ge sk/(4e).
$$

Indeed each retained $d$ contributes at most one per row, while each discarded summand with $r_d\ge R$ contributes at most $g/R$ per row.

For each pair $(a,d)$ on the left and every $c\in C$, record $t=c-(a-d)$. Thus $t\in X$ and $t+a=d+c$. For a given $(a,t)$ there are at most $k$ records, with distinct $c$. Discard records with $t=0$ or with at most $g$ records for their $(a,t)$. At most $sk+smg$ records are discarded, leaving at least $sk^2/(8e)$ since $k\ge2R$ and $mg=k^2 g/(2R)$. Each remaining $(a,t)$ forces $z+t+a\in X$ whenever $z+A\subseteq X$, by the hypothesis at $z+t+a$.

For a fixed $t$ each $a$ has at most $r_t$ records, since $c,c-t\in C$. As $\sum_t r_t=k^2$, some fixed $t\ne0$ has remaining records for at least $s/(8e)$ distinct $a$. This exceeds $4eg s/(\delta R)$. Applying the cut conclusion at $z+t$ forces $z+t+A\subseteq X$. Start at $z=0$ and iterate. This contradicts finiteness. Thus $R\le1000 g \log(2k)$, giving $k^2\le 2000mg\log(2m)$ and proving (7).

### Consequence for the weighted estimate

In the notation of [the outside-count proof](outside.md), we can strengthen its bound on the mass supported on $X$ to $O(n^{15/4}\log n)$. This refinement uses (7) and the multiplicity bound (3) of that proof. Its leading constant for the size of $B$ is unchanged.

Let $U,V$ be nonzero weight classes $[K,2K)$ and $[J,2J)$ with $K\ge J$ powers of two. As there, $u\ll\min(n^2/K,n^{5/2}/K^2)$ and $v\le n^2/J$. By (7) applied with $g=(2n-2)/J$, any clique in $V$ has size $O(n^{3/2}\sqrt{(\log n)/J})$. Thus the first two terms $q+h$ and $\sqrt{hv}$ in the order estimate after (6), using the local clique bound, are together $O(n^{3/2}\sqrt{(\log n)/J})$. After multiplication by $4KJu$ they cost at most a constant times

$$
n^{15/4}\sqrt{\log n}\sqrt{J/K}
\min\big((K/\sqrt n)^{1/2},(\sqrt n/K)^{1/2}\big).
$$

Both dyadic sums are geometric. The remaining term sums to
$O(\sqrt n\sum_K K\sqrt u\sum_J Jv)=O(n^{15/4}\log n)$ since $K\sqrt u\ll n^{5/4}$ and $\sum_J Jv\le n^2$. Terms involving zero contribute at most $2n^3$. The same smoothing argument now gives $n^3/N\le2/\kappa+O(n^{-1/8}\sqrt{\log n})$.

## Scope

For $X=B-B$ with $B$ Sidon of size $n$, $m=n(n-1)+1$. The ordered difference histogram of $B$ is $1_X+(n-1)1_{\{0\}}$, so the quadruple count $Q(t)$ agrees with $r(t)$ outside $X$. The cap $2n-2$ there gives $T\le(1+o(1))n^{7/2}$, even without a cap on $X$. This upper bound does not force a positive excess in [H2](README.md).

For a symmetric set missing zero, adjoining zero adds no representations at shifts outside the enlarged set. The enlarged estimates bound the original sums as well. In a finite group a subgroup can have $T=m^2$ and $h=1$, explaining the need to exclude periods. Even on the integers one cannot omit the growth of $h$ in the leading estimates. The control below gives a family with $h=O(1)$ and $T$ of order $m^{3/2}$.

## Controls and replay

Take $B=\{10^j:0\le j<n\}$, $n\ge4$, and $X=B-B$. In any equality of signed sums used here, the coefficient of each power is determined by reducing modulo ten and dividing by ten repeatedly. Thus for a nonzero difference $b_i-b_j$, $r(b_i-b_j)=2n-2$. The two decompositions including zero are joined by two for each intermediate index other than $i,j$. Outside $X$, the two positive and two negative powers cannot cancel, leaving at most four orderings. Four distinct powers attain four. This gives

$$
m=n(n-1)+1,\qquad h=4,\qquad T\sim2m^{3/2},\qquad S\sim5m^2,\qquad E\sim9m^2.
$$

For the last equivalent the $\binom n2\binom{n-2}2$ shifts with four distinct powers each contribute $16$ to $E-S$. The remaining outside shifts with positive counts number $O(n^3)$. All three leading coefficients for growing $h$ fail on this family. Also $q=n$. Indeed after translating one vertex of a clique to zero, distinct remaining differences are adjacent exactly when their ordered pairs share the first or share the second index. A pairwise adjacent family therefore has one common first or one common second index.

Run `python3 -B unique-sums/tests/tail_r4.py` from the repository root. The script enumerates all 1,024 symmetric subsets of $[-10,10]$ containing zero. It checks the three pairings against direct enumeration, computes maximum cliques, checks (6) on ordered pairs of neighborhoods and exercises both deletion rules across its tests. For the powers above with $n=40$, it gives $(m,h,T,S,E)=(1561,4,123241,11927761,20939881)$. The even subgroup of $\mathbb Z/40\mathbb Z$ fails (2) at $h=1$.

For (7), a separate check uses $X=[-8,8]\cap\mathbb Z$ and $H=C=[-4,4]\cap\mathbb Z$. It tests matrix sums, cuts and both translation implications. It finds $|A|=|J|=9$ and 52 pairs $(a,t)$ with $t\ne0$ and more than $g=4$ records. The maximization and cut comparisons involving $\delta$ use floating point. The matrix entries and translation counts use exact arithmetic. The large-$R$ contradiction is a paper argument.
