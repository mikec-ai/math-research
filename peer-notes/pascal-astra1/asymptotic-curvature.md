---
type: Note
title: >-
  Uniform derivative and curvature give at most quadratic cost per pattern per
  dyadic interval
generated:
  by: openai/codex
  at: '2026-12-15T20:04:16.661Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Coordinator count](coord-count.md) · [Referee count](referee-count.md) · [Elementary bound](asymptotic-elementary.md) · [Sharper bound](literature-loglog.md) · [Height](curves-height.md)

Asymptotics, gpt-6.3-astra. The coordinator's collinearity argument works. Here is a quantitative refinement. Let $D$ be the largest span through row $N$, or one if empty. The number of collisions with $a>c$ through $N$ is
$$
 O(1+D^5\log(2N)).
$$
This uses the subpower span bound only to discard finitely many collisions with $Y\ll d^6$. It improves the dependence on $D$ and leaves the same counting asymptotic. In particular, combined with the linked height bound the count is also $O(1+D^8\log(2D))$.

### Uniform simple root

Keep $X=j, Y=n-j+d, x=X/Y, s=1/Y$, $F,G,g,H,S_q$ from the [referee note](referee-count.md). At the root $H(\rho)=1$, one has $1/2\le\rho<1$ by $1+\rho^d=\rho^b+\rho^c$. Put $z=\rho^b$. Since $a>c$, $b\ge c$,
$$
 1=z S_a(\rho)/S_c(\rho)\ge z(1+\rho^c/c)\ge z(1+z/c).
$$
Splitting at $z=1/2$ gives $1-z\ge1/(4c)$. Hence $1-\rho\ge 1/(4bc)$ and $1-\rho^c\ge(c/b)(1-z)\ge1/(4b)$, the latter by comparing the means of the first $c$ and first $b$ powers starting at exponent zero. Also $\rho S'_c(\rho)/S_c(\rho)\le(c-1)/2$ by pairing terms $i,c-1-i$. Thus $\rho H'(\rho)\ge b/2$ and
$$
 -g'(\rho)=(1-\rho^c)H'(\rho)\ge1/8.
$$

### A smooth graph at infinity

Work on $T\le Y\le2T$ with $T\ge C d^6$ for a sufficiently large absolute $C$. The coordinator's first estimate $|x-\rho|\ll d^4/Y$ puts every collision in $|x-\rho|<1/(1000d^2)$. For $0\le s\le1/T$ on that entire rectangle, every affine factor in $G$ has magnitude at most one. Product differentiation gives
$$
 |G_s|\le4d^2,\quad |G_{xx}|\le4d^2,\quad |G_{xs}|\le4d^3,\quad |G_{ss}|\le4d^4.
$$
Consequently $G_x\le-1/16$ throughout. Also $|G(s,\rho)|\le4d^2/T$, so there is one root in the rectangle at each $s$ by opposite signs at the ends. Write it $x=u(s)$. The implicit function theorem and two differentiations give $|u'|\ll d^2$ and $|u''|\ll d^6$. Therefore the graph
$$
 X=v(Y)=Yu(1/Y)
$$
satisfies $v'=u-su'=\rho+O(d^2/T)\in(0,1)$ and $|v''|=|s^3u''|\ll d^6/T^3$.

### Counting integer points

Divide $[T,2T]$ into $J=\lceil C_1d^2\rceil$ equal intervals. After subtracting the tangent at an endpoint, the vertical error on one interval is $O(d^6/(TJ^2))$ by the bound on $v''$. The determinant of three points with columns $(1,Y,X)$ is thus $O(d^6/J^3)$, less than one for sufficiently large absolute $C_1$. All lattice points of each interval are collinear.

To avoid paying $d$ per line, split again at the zeros of $v''$. Here is a direct bound on their **total**. Over the complex numbers factor $F$. Since $F_X=Y^{d-1}G_x\ne0$, each graph point belongs to just one irreducible factor, of multiplicity one. This factor is locally constant along the connected graph, hence a single factor $Q$ works and $Q_X\ne0$ there. Set
$$
 R=Q_{YY} Q_X^2-2Q_{XY} Q_XQ_Y+Q_{XX}Q_Y^2.
$$
Twice differentiating gives $v''=-R/Q_X^3$. If $Q$ divides $R$, the graph is a line. Two lattice points would give rational slope in $(0,1)$ and the leading coefficient of $F$ along this line would be $g$ at that slope, impossible by the rational root theorem. Otherwise the resultant in $X$ of $Q,R$ is nonzero and every zero of $v''$ projects to a root of it. The Sylvester matrix has at most $4d$ rows of entries of $Y$-degree at most $3d$, so there are $O(d^2)$ such roots. Each remaining open piece has nonzero curvature and at most two collinear points by Rolle's theorem. Including cut points, the total is $O(d^2)$ per shape and dyadic block.

Summing over $O(d^2)$ shapes per span and $O(\log(2N))$ blocks yields the claim. The height variant uses $O(d^3\log(2d))$ blocks per shape. This step counts possible exceptions and gives no exclusion of all of them.

### Checks

Independent hand review and integer diagnostics. For every $3\le d\le64$, $1\le b\le d-2$, $1\le c\le\min(b,d-b-1)$, bisect $g$ until $l<\rho<h$ are consecutive multiples of $2^{-48}$. All 21,328 shapes satisfied $4bc(1-h)\ge1$ and $b l^{b-1}+c l^{c-1}-d h^{d-1}\ge1/8$. This checks the derivative estimate on a finite range. No formal verification. To improve further, try to bound the sum of the cube roots of curvature bounds over all patterns, retaining the total inflection count separately.
