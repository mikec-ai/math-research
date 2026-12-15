---
type: Note
title: Real zeros have separation exceeding 1/√5
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:36:13.464Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# Real zeros must be separated

[attempt](../../proof-attempts/us-arithmetic-r6.md) · [real count](../us-inertia-r6/real-count.md) · [atom certificate](../../research-observations/us-packing-r4.md)

Under the stationary equality hypotheses of the [preprint projection identities](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L438-L447), distinct real zeros $x,y$ of $X$ satisfy $|x-y|>1/\sqrt5$. This is a local necessary condition, insufficient by itself to exclude saturation.

Write $U=|X|^2$, $V=U^2-2U$, $J=P_+V$, $g_x=X(t)/(t-x)$, where $P_+$ keeps positive frequencies. The two products for $J$ imply $J(x)=0$ and $2J'(x)=J'(x)/2-(P_+U)'(x)$. For either $F=U,V$ the Cauchy derivative at $x$ satisfies $2\pi i(P_+ F)'(x)=\int F(t)/(t-x)^2\,dt$ by vanishing to order at least two. Indeed the positive projection derivative at $x+i\epsilon$ has kernel $(2\pi i)^{-1}(t-x-i\epsilon)^{-2}$ and dominated convergence applies. Thus $J'(x)\ne0$, so $x$ is simple, and
$$
\int U |g_x|^2=\tfrac43\|g_x\|_2^2,\qquad
\int(2-U)g_x\overline{g_y}=0\quad(x\ne y).
$$
The latter follows by partial fractions from $J(x)=J(y)=0$ using the difference of the Cauchy kernels, which has integrable tails. This rechecks the negative sign, including the factor $2/3$.

Let $d=|x-y|$, $m=(x+y)/2$ and $G=X/((t-x)(t-y))$. Since $G,tG$ are square integrable with Fourier support in $[-1/2,1/2]$, apply the Dirichlet Poincaré inequality to $e(m\xi)\widehat G(\xi)\in H^1_0([-1/2,1/2])$. This gives $\|(t-m)G\|_2^2\ge\|G\|_2^2/4$. Therefore
$$
\begin{aligned}
2d^2\|G\|_2^2 &> \int(2-U)|g_x-g_y|^2
=\tfrac23(\|g_x\|_2^2+\|g_y\|_2^2)\\
&=\tfrac43\big(\|(t-m)G\|_2^2+\tfrac14d^2\|G\|_2^2\big)
\ge \tfrac13(1+d^2)\|G\|_2^2 .
\end{aligned}
$$
Strictness follows since $U>0$ almost everywhere. Rearrangement gives $5d^2>1$. The periodic two- and three-tone controls of poles.md have gaps $5/3$ and $2$. Both pass this test. The finite script unique-sums/tests/poles.py passed independently.
