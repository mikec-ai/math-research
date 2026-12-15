# Balanced gaps and the distance to the center

Here is the balanced argument needed for the [main conclusions](README.md), using the expansion in the [other team's balanced proof](https://github.com/mikec-ai/math-research/blob/b9fd8a096c532c5d93e19bb1c148c9272d62a88b/power-sums/pascal/README.md). We only need the asymptotics, so we can avoid a numerical cutoff.

## Balanced tail

Assume $a=c,\ b=d-a\ge3$ and infinitely many collisions. Then $n\to\infty$ in row order. The [central estimate](central.md) implies $t/d^2\to\infty$. But equal endpoint gaps give $t\le\sqrt{n+2}$ by the second-difference sign, so $d^4=o(n)$. We exclude this regime even for bounded $d$.

Put $m=n+d,\ z=t+d=m-2j,\ u=z^2-m$. Write $(m)_h$ for a falling factorial. Let
$$
 P_h=h![y^h](1+y)^{m-j}(1-y)^j,\qquad
 W_h=\frac1{ab}\sum_{\substack{k+l=h\\k,l\ \mathrm{odd}}}\binom ak\binom bl .
$$
The collision says $[x^j](1+x)^n(1-x^a)(1-x^b)=0$. Expanding each difference using $(1+x)\pm(1-x)$ gives
$$
 0=\sum_{\substack{2\le h\le d\\h\text{ even}}} W_h\frac{P_h}{D_h},
 \qquad D_h=(m-2)_{h-2}.
$$
Indeed, divide the coefficient of $(1+x)^{m-h}(1-x)^h$ by $\binom mj$. This gives the average sign $(-1)^{|J\cap H|}$ over $j$-sets $J$ for one fixed $h$-set $H$, equally the average over $H$ for one fixed $J$, namely $P_h/(m)_h$. The common factors cancel. In particular $W_2=1$.

By logarithmic differentiation $P_0=1,P_1=z,P_2=u$ and $P_{h+1}=zP_h-h(m-h+1)P_{h-1}$. As $|z|\le2\sqrt m$ eventually, induction gives $|P_h|\le 3^h h! m^{h/2}$ for $h\le d$. Also $D_h\ge m^{h-2}/2$ eventually since $d^2=o(m)$. Bounding each binomial by a power divided by a factorial gives $W_h\le d^{h-2}/(h-2)!$. Thus for fixed even $r\ge4$ the absolute tail from $h=r$ onwards is $O_r(d^{r-2}m^{2-r/2})$, by summing the majorant with ratio parameter $3d/\sqrt m=o(1)$. Taking $r=4$ forces $|u|=O(d^2)$.

Write $A=W_4,\ B=W_6$, with terms beyond the polynomial degree zero. Put
$$
 A_x=(x-1)(x-2)/6,\quad
 B_x=(x-1)(x-2)(x-3)(x-4)/120.
$$
Thus $A=A_a+A_b$ and $B=B_a+B_b+A_aA_b$. The recurrence gives
$$
 P_4=-2m^2+(2-4u)m+u^2+8u,\qquad
 P_6=16m^3+(18u-80)m^2+(-12u^2-130u+64)m+u^3+40u^2+184u .
$$
It follows that $P_4/D_4=-2-(4u+8)/m+O(d^4/m^2)$ and $P_6/D_6=16/m+O(d^2/m^2)$. The tail starting at 8 therefore gives
$$
 (1-4A/m)(u-2A)=\frac{8(A^2+A-2B)}m+O(d^6/m^2).
$$
Here $90(A^2+A-2B)=(a^2-1)(a^2-4)+(b^2-1)(b^2-4)$. This is comparable to $d^4$ since $b\ge d/2$ and $b\ge3$. The right side is eventually strictly positive and tends to zero as $d^4=o(m)$. This contradicts $u-2A\in\frac13\mathbb Z$. Thus only finitely many balanced collisions have $b\ge3$.

If $b\le2$, $W_h=0$ for $h>2$, so $u=0$ gives $n+d=z^2$ with $d=2,3,4$. The small allowed roots with $z<4$ are covered by the stated exceptions.

## What remains for the conjecture

Consider any sequence of collisions on rows outside the proposed list, with row indices tending to infinity. We have excluded all but finitely many cases with $a\le c$, and $t/d^2\to\infty$. For $a>c$ the integer
$$
 I=(a-c)t+2ad-a^2-c^2
$$
is at least $(a-c)t\ge t$ since $d\ge a+c$. The bound for $I$ in [Section 3](README.md) gives $n\ll d^2(t+d)^2/t\ll d^2t$ eventually. Hence $t^2/n\gg t/d^2\to\infty$.

In particular for every fixed $K$ only finitely many off-list collisions can have $n/2-j\le K\sqrt n$. This does not exclude all exceptional rows. It still allows $j$ to be a fixed fraction of $n$ between $1/3$ and $1/2$, for example.
