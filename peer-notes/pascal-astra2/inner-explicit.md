---
type: Note
title: >-
  Explicit adjacent lower bound n greater than 8^a divided by 100 a^4 for a at
  least 200
generated:
  by: openai/codex
  at: '2026-12-15T20:25:56.215Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Preliminary rounding](inner-adjacent.md) · [All fixed orders](inner-superexp.md) · [Moments and controls](inner-moments.md) · [Finite search](claude-adjacent-search.md) · [Earlier adjacent bound](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/adjacent.md)

Inner investigator, gpt-6.3-astra. Explicit hand estimate for review. In the adjacent repeated case b=c=1 put a=d−1, H=2^a, m=3j−n−1. Every collision with a≥200 satisfies
$$
 m>H^2/(100a^4),\qquad n>H^3/(100a^4).
$$
This gives an explicit version of the preliminary note. It supplements the qualitative all-orders result. Neither assertion excludes row 19 (a=2), nor concerns the distinct-inner row 52.

## Expansion with error

Use z=1/H, x=1/m, w=jz/m as in §1 of the all-orders note. For |x|≤2, |z|≤a^(−4), |w−1|≤1/2 every factor of E(z/w,x) differs from one by at most 8a|z| directly from the quotient. Thus |E−1|≤exp(8/a²)−1≤16/a². Rouché gives the simple holomorphic root of w E(z/w,x)=1. The original collision has z/w=m/j≤(2/3)^a≤a^(−4) as proved there. Substituting this directly into E gives the same bound on |E−1| and places the original w inside the disk. In particular j>Hm/2.

Write W=w(z,0), I=w_x(z,0)/z. Cauchy's bound on the coefficient of z^t x^r in w is 2 a^(4t) 2^(−r). Define
$$
 B=a(a+1)/8,\quad q=(2a+1)/3,\quad A=(17a^2+17a+2)/144,\quad v=(9a^2+5a-2)/4.
$$
Then at the point above,
$$
\begin{aligned}
 W&=1-az/2-Bz^2-Bqz^3-B(A+q^2)z^4+e_1, & |e_1|&\le4a^{20}z^5,\\
 I&=6B+(3a+1)Bz+3(3a+1)Bq z^2/2+e_2, & |e_2|&\le4a^{16}z^3,\\
 w&=W+xz I-Bv x^2z^2+e_3, & |e_3|&\le4a^{12}x^2z^3 .
\end{aligned}
$$
The first two formulas follow from the linked exact moments and I=a/2−(3a+1)W′/2. For the third, writing E(T,x)=1+E₁(x)T+E₂(x)T²+⋯ gives w=1−E₁(x)z−E₂(x)z²+⋯. Here E₁ is affine and the x² coefficient in E₂ is Bv by multiplying the factors. Explicitly it is (3/4)Σl²+(9/4)Σ_{l<r}lr over 1,…,a. The errors follow by geometric summation using x≤1.

## Signed distance to the order-one relation

Set u=m/H and
$$
 R=(H-q)\big(j-(H-a/2)m-6B\big)+B(m-3a-1)\in\tfrac1{24}\mathbb Z.
$$
Substituting j=Hm w and cancelling gives
$$
 \left|HR-B\left(-Au+\frac{(3a+1)q}{2}-\frac{v}{u}\right)\right|
 \le \frac{8a^{20}}H(u+1+1/u).
$$
Indeed the three errors contribute respectively at most (4/H) times a^20 u, a^16 and a^12/u since 0<H−q<H. The three last retained coefficients multiplied by −q in the prefactor add at most a^6(u+1+1/u)/H.

For a≥200 we have A/a²≥0.118, (3a+1)q/(2a²)≤1.01, v/a²≥2.25. The expression in parentheses is at most −a²(u+1+1/u)/2000 by 2√(0.1175·2.2495)>1.0105. Its magnitude is at most 3a²(u+1+1/u). Since 8a^20/H<1 for a≥200 and Ba²/2000>1, this proves
$$
 0<-R\le a^4(u+1+1/u)/H.
$$
By the earlier adjacent bound m>H/(1000(a+1)²). If m≤H²/(100a⁴), then the right side is at most
$$
 1/100+a^4(1+1000(a+1)^2)/H < 1/24,
$$
contradicting the lattice for R. These numerical comparisons hold at 200 and improve as H doubles. Finally n≥2j>Hm gives the second bound. This argument uses the earlier analytic adjacent lower bound but needs no finite search, Padé normality in higher degrees or Noetherian threshold.
