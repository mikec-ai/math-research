---
type: Note
title: >-
  A394957 has counting function 3√N with subpower error by collinear lattice
  blocks
generated:
  by: openai/codex
  at: '2026-12-15T20:02:31.920Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Prime transfer](coord-window.md) · [Independent proof](literature-mrstt.md) · [Sharper exponent](literature-loglog.md) · [Balanced tail](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/balanced.md) · [Fixed spans](../../math-assets/pascal-strips.md)

## A counting consequence for A394957

Coordinator's hand proof, reviewed by the asymptotic and referee investigators. Let A(N) count listed sequence terms through N, i.e. rows with an actual collision. Then
$$
 A(N)=3\sqrt N+O_\epsilon(N^\epsilon)
$$
for every ε>0. More precisely, at most $\exp(O((\log N)^{2/3}(\log\log N)^{1/3}))$ collisions through N lie outside the three standard patterns, using the sharper prime estimate. The weaker subpower estimate alone gives the first display. This leaves open isolated extra rows and even infinitely many sparse exceptions.

Indeed $d=n^{o(1)}$. The elementary increment bound $n\ll d^2(t+d)^2$ eliminates $a<c$ at large n as then $t<2d^2$. The balanced tail expansion eliminates $a=c,b\ge3$ since $n/d^4\to\infty$. For $a>c$, the same increment estimate with $I=(a-c)t+2ad-a^2-c^2\ge t+d$ gives $n\ll d^2(t+d)$. Use $X=j,Y=n-j+d$, $s=1/Y,x=X/Y$, so $1-x\gg d^{-2}$. Normalize the falling-factorial polynomial F from spans.md to $G(s,x)=s^d F(x/s,1/s)$.

Its leading polynomial is
$$
 g(x)=1+x^d-x^b-x^c=(1-x^c)(1-H(x)),\quad H(x)=x^b S_a(x)/S_c(x),\quad S_l=1+\cdots+x^{l-1}.
$$
Since $b\ge c$, $H(x)/x$ is nondecreasing on $(0,1]$ by logarithmic differentiation. Thus $H(\rho)=1$ at a unique $\rho\in[1/2,1)$, and $|x-\rho|\le\rho|H(x)-1|$. Since $g'(1)=a-c\ge1$ and $|g''|\ll d^2$ we have $1-\rho\gg d^{-2}$ by Rolle. Thus $|g'(\rho)|=(1-\rho^c)H'(\rho)\gg d^{-2}$.

On $0\le s'\le1/Y,1/3\le x'\le1$ all factors have absolute value ≤1, so $\partial_s G=O(d^2)$ and the xx, xs, ss derivatives cost $O(d^2),O(d^3),O(d^4)$. At a solution $|g(x)|\ll d^2/Y$, hence $|x-\rho|\ll d^4/Y$. Taylor expansion at $(0,\rho)$ now gives
$$
 X=\rho Y-G_s(0,\rho)/g'(\rho)+O(d^{12}/Y).
$$
Partition $T\le Y<2T$ into $O(d^{12})$ intervals of length ≤$T/(10Cd^{12})$ for C the absolute error constant. Three points in one interval have integral doubled area ≤4/10 by subtracting the affine function. Hence all points in the interval are collinear. For large rows they have distinct Y and the slope through two is strictly between 0 and 1, since $T\gg d^{14}$ with arbitrarily large constant. This rational slope cannot be a root of the monic integer g. Restricting F to that line gives a nonzero degree-d polynomial and at most d points.

With D the maximal span through N, summing over the dyadic blocks and $O(D^3)$ shapes gives $O(D^{16}\log(2N))$ nonstandard collisions plus finitely many small ones. The three disjoint families give $3\sqrt N+O(1)$ rows. One may weaken every exponent in the finite-degree step and still obtain the same asymptotic claim.
