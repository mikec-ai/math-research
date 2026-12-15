# The first detectable collision can be at one third, even at cubic scale

15 December 2026 · Paper construction for [the one-third criterion](short-window.md)

**Claim.** For every sufficiently large prime $p$, $N=p^3$, there is a Sidon set $B$ of $n\ge p/8$ integers in $[0,N]$ with minimum zero, mean at most $N/2$ and span exceeding $N/24$, satisfying both outside inequalities,

$$
 Q(t)\le 2n-2,\qquad (2N+|t|)Q(t)\le4Nn\qquad (t\notin B-B).
$$

Its first positive difference $t$ where $Q(t)>4n-4$ is exactly one third of its span, and $t/N\to1/3$. Thus the sharpness of the cutoff persists when $N=\Theta(n^3)$ and both outside inequalities are enforced. These sets are **smaller** than $p$. They leave open shorter cutoffs for oversized sets. Compare [the construction at $1.01p$](lift-r4.md), where a shorter window is protected.

### Construction

Let $m=5\lfloor N/15\rfloor$, and $q$ the largest power of two at most $p/4$. Take a set $D\subset[0,q^3-2]$ of $q$ integers with unique unordered triple sums, repetitions included. For completeness, in the Bose–Chowla construction take a primitive element $\theta$ of $\mathbb F_{q^3}$ and the least nonnegative discrete logs to base $\theta$ of $\theta+a$ for $a\in\mathbb F_q$. Equal triple sums modulo $q^3-1$ imply equality at $\theta$ of two monic cubics over $\mathbb F_q$. Their difference has degree at most two and $\theta$ has degree three, so the polynomials and then their root multisets agree.

Put $A=\{0,m,3m\}$, $C=5D+1$ and $B=A\cup C$. Write $w$ for the span of $C$. Then $3w<m$ since $15q^3\le15N/64<N/3-O(1)$ for large $p$. The size is $q+3$, the span is $3m$ and the mean condition follows from $C\subset[1,1+5N/64]$ and $q\to\infty$.

In an equality of triple sums the numbers of letters from $C$ agree modulo five, hence agree. The difference of the two sums of these letters has absolute value at most $3w<m$ and is a multiple of $m$. Thus both parts match separately. The same reasoning applies to pairs. Since $C$ has unique triples and $A$ is Sidon, the only nontrivial triple equality is

$$
 0+0+3m=m+m+m.
$$

For a positive difference $t=x-y$, a noncancelling quadruple at $t$ gives an equal triple pair by appending $y$ on one side and $x$ on the other. The equality cannot be trivial because one of the other letters would then cancel. Conversely deleting one letter on either side of the displayed equality gives only the positive cross-distances $m,2m$ or their negatives. Thus $Q(m)=4n-4+2$ and $Q(2m)=4n-4+1$, with no excess at any other positive actual difference.

### Why neither outside bound catches it

For a given row let $i,j$ count its $C$ letters on the positive and negative sides. The value of $i-j\in[-2,2]$ is fixed by $t$ modulo five. By symmetry it suffices to consider $i-j\ge0$. Assume $t\notin B-B$.

* If $i=j=2$, then $|t|\le 2w$. All other rows with $i=j$ are impossible in that range. Indeed a nonzero anchor shift has size at least $m$, and with one anchor per side equal anchors would imply $t\in C-C$. Thus the count comes solely from $C$ and both bounds hold by triple uniqueness in $C$ and [the displacement inequality](lean/Drift.lean). Outside this range, the case $i=j=0$ gives at most $3^4$ rows and $i=j=1$ at most $4\cdot 3^2$ by uniqueness of nonzero differences of $C$.
* If $i-j=1$, the case $(1,0)$ gives at most $2\cdot3^3$ rows by fixing the anchors and the position of the remaining letter. For $(2,1)$ fix the negative anchor $a$ and its position. The remaining equation is $c_1+c_2-c_3=t+a\notin C$. There are at most two ordered solutions by triple uniqueness. This adds at most $12$.
* If $i-j=2$, fix both negative anchors. Pair uniqueness in $C$ gives at most $2\cdot3^2$ rows.

Outside the pure $C$ case these counts are at most $117\le n$ eventually. This suffices for both caps since $|t|\le2N$ on the support.

Run `python3 -B unique-sums/tests/third_sharp.py`. A finite version uses the corrected eight-letter control as $D$. It tests both caps directly, even below the sufficient threshold $n\ge117$. The original incorrect control introduces earlier collisions.
