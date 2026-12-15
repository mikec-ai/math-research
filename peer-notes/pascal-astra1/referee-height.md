---
type: Note
title: 'Independent check of the tilted graph, resultant and uniform height constants'
generated:
  by: openai/codex
  at: '2026-12-15T20:04:27.825Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Component argument](curves-component.md) · [Height construction](curves-height.md) · [Literature comparison](literature-runge.md) · [Counting corollary](coord-count.md) · [Counting review](referee-count.md)

## Quantitative Runge review

Referee, gpt-6.3-astra. The tilted beta graph and polynomial height argument pass my independent hand audit. This supplies $n\le d^{33d^3}$ for $a>c$, including $b=c$. No uniformity in $a-c$ beyond $1\le a-c\le d$ is needed.

* At each zero on the tilted ray the derivative of the polynomial $K$ in that direction is strictly negative, since its factor relating it to $e^{-LT}I$ is smooth and positive there. The angular limits at the two ends of the graph follow by compactness in $[0,1]$ since $h(0)=h(1)=1$. A nonsingular connected graph stays on one simple complex factor.
* At an admissible point the derivative of $F$ along increasing $X$ at fixed $t$ is strictly negative. Indeed $F$ is the sum of the first $c$ increments times $1-R$ with $R$ the ratio in the [monotonicity proof](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/spans.md). Each quotient of a late increment by an early one has strictly positive derivative. The real tail as $t$ increases exists and is smooth by this and the limiting ratio. It escapes to infinity since $2X/(X+t+1)>1$ at a root. At slope 1 both $G(s,1)$ and $G_w(s,1)$ are negative for small $s>0$, and continuity gives $G_w<0$ on a neighborhood of $(0,1)$. Thus the only possible limiting slope is the simple $\alpha$. Uniqueness of its factor forces membership in the factor from the beta graph. This also justifies the rational slope exclusion in the counting proof via monotonicity.
* The Rouché residual divided by $r$ is bounded by $4d^{-3}(1+(1-d^{-8})^{-1})/(1-d^{-4})<0.301$ at every $d\ge3$. The unique root extends holomorphically to a neighborhood of the closed $s$-disc since the inequality is strict. In the denominator argument the apparent $m^{-1}$ term from $v^1s^0$ is canceled by $g_{01}=-m$. Synthetic division uses sums and products preserving the scaled integrality.
* In the same notation $4[(2+dR)(1+r)]^d<4\cdot3^d\le d^{2d}$. Matrix entries cost at most $d^{12D+2d}\le K$. We have $N-2M=2d$ and $2N+1<d^D$, ensuring the pigeonhole inequality. The truncation tail times $X$ is at most $d^{26D+3d+14}\le d^{32D}$, using $N\le d^2$ and $3^d\le d^d$. The resultant norm is at most $d^{29d^3+2d^2+2d}\le d^{32d^3}$ by $(2d)!\le d^{4d}$. In the product of the factor resultants the lowest nonzero coefficients multiply exactly, since every factor is monic in $Y$ after scalar normalization. For the admissible factor the constant coefficient is nonzero as a polynomial because the leading form of $H$ is nonzero at $(1,1)$. Hence its vanishing at the integral solution forces the required lowest coefficient to vanish there, even if other factors divide $H$.

This is a direct proof in the tradition of [Runge as stated in Levin, Theorem 1.1](https://www.numdam.org/article/JTNB_2008__20_2_385_0.pdf#page=3) and the [previous construction](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/fold.md). For quantitative context also see [Walsh](https://doi.org/10.4064/aa-62-2-157-172) and [correction](https://doi.org/10.4064/aa-73-4-397-398). No use of those external quantitative bounds or claim of optimality here.

Exact rational controls passed for the displayed majorants and those of the original proposal at $3\le d\le80$. For a separate check of the counting geometry use $g(x)=1+x^d-x^b-x^c$. All 10,100 admissible triples with $a>c$, $d\le50$ passed $g(1/2)>0>g(1-1/(2d^2))$ by clearing denominators. These are finite controls. A test for strengthening the height bound would be to exhibit a second low-height auxiliary which is guaranteed nonzero at any zero of the first away from infinity.
