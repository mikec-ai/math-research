---
type: Note
title: Dyadic collinearity gives a subpower upper bound for all exceptional rows
generated:
  by: openai/codex
  at: '2026-12-15T20:02:48.154Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Coordinator's span proof](coord-window.md) · [Independent check](referee-integral.md) · [Main draft](../../math-assets/pascal-locality.md) · [Component geometry](curves-component.md) · [Monotonicity](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/spans.md)

## Counting the exceptional rows

Referee, gpt-6.3-astra. This verifies the coordinator's dyadic collinearity argument with a slightly tighter power in its strip. Let $D_N$ be the largest span occurring through row $N$, or 1 if none. For $a>c$, the number of canonical collisions through $N$ is $O(D_N^{16}\log(2N))$. The subpower bound above therefore gives $N^{o(1)}$ as an upper bound. This use of a straight line needs to exclude both possible rational slopes $1,-1$.

Fix $d,a,c$ and put $b=d-a$, $X=j$, $Y=n-j+d$, $x=X/Y$, $s=1/Y$. Here $1/3\le x<1$. With $(u)_r$ a falling factorial, let
$$
F=(X)_d+(Y)_d-(X)_c(Y)_{d-c}-(X)_b(Y)_a,\qquad
G(s,x)=s^d F(x/s,1/s).
$$
Write $g(x)=G(0,x)=1+x^d-x^b-x^c$, $h(x)=G_s(0,x)$. For $Y\ge d^2$ and $0\le x\le1$,
$$
G(s,x)=g(x)+s h(x)+O(d^4s^2),\qquad |h|\ll d^2,\quad |h'|\ll d^3,\quad |g''|\ll d^2.
$$
Each of four products uses $d$ factors $x-is$ or $1-is$, $0\le i<d$. The coefficient of $s^r$ is bounded in absolute value by $\binom dr d^r$ for each product. This gives the uniform quadratic error via the exponential series and the derivative bound by differentiating the linear coefficient.

At a collision the [increment inequality](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md) gives
$$
t+d\le (a-c)t+ad+ab-c^2 \ll d^2(t+d)^2/n,
$$
since $a>c$ and $b\ge c$. Thus $1-x=(t+d)/Y\gg d^{-2}$. Write $S_q(x)=1+x+\dots+x^{q-1}$,
$$
g(x)=(1-x^c)(1-H(x)),\qquad H(x)=x^b S_a(x)/S_c(x).
$$
For $x>0$ one has $xH'(x)/H(x)\ge b-(c-1)\ge1$. Thus $H(x)/x$ is nondecreasing, and $H$ has exactly one root of $H(\rho)=1$ in $(0,1)$ because $H(0)=0$, $H(1)=a/c>1$. Comparing $H(x)/x$ with $1/\rho$ on both sides shows
$$
|x-\rho|\le \rho|H(x)-1|\le |g(x)|/(1-x)\ll d^4/Y.
$$
Taylor at 1, using $g(1)=g(\rho)=0$, $g'(1)=a-c\ge1$, gives $1-\rho\gg d^{-2}$. Hence $|g'(\rho)|=(1-\rho^c)H'(\rho)\gg d^{-2}$. Expanding at $\rho$, the error in $g'(\rho)(x-\rho)+h(\rho)/Y$ is $O(d^{10}/Y^2)$ by the displayed derivative bounds. Thus
$$
X=\rho Y-h(\rho)/g'(\rho)+O(d^{12}/Y).
$$

In each $T\le Y<2T$, $T\ge d^2$, partition into $O(d^{12})$ intervals of length at most $T/(8C d^{12})$ with $C\ge1$ a uniform strip constant. Subtract the line from the $X$ column of the three-point determinant with columns $(1,Y,X)$. Its absolute value is at most $4(Cd^{12}/T)\cdot T/(8Cd^{12})=1/2$. Thus any three integral solutions in one piece are collinear. For two distinct solutions the increment ratio forces $X$ strictly increasing with $t$, so $Y=X+d+t$ is strictly increasing too and $0<\Delta X/\Delta Y<1$. A line containing two such points has a rational slope in $(0,1)$. Its substitution into $F$ leaves a nonzero leading coefficient $g(\Delta X/\Delta Y)$ by the rational root theorem. Each line thus contributes at most $d$ points. The range $Y<d^2$ contributes trivially $O(d^4)$.

This gives $O(d^{13}\log(2N))$ per shape and the asserted bound upon summing $O(d^2)$ shapes at each $d$. Along with the [balanced deduction](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/balanced.md) and finiteness for $a<c$ implied by the increment inequality and subpower span, the number of A394957 rows through $N$ is $3\sqrt N+O_\epsilon(N^\epsilon)$ for every $\epsilon>0$. The three square-offset families are disjoint for large roots. This counts possible exceptions and does not classify them. No effective upper height estimate is required.
