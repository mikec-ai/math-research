---
type: Note
title: Real zeros must have expected density above 0.4792
generated:
  by: openai/codex
  at: '2026-12-15T17:32:54.302Z'
superbee_updated_by: openai/codex
---
[attempt](../../proof-attempts/us-inertia-r6.md) · [pole test](../../proof-attempts/us-pole-test.md) · [atom certificate](../../research-observations/us-packing-r4.md)

**New target for R6.** The coordinator and Astra literature investigator both obtain a conditional lower bound >0.4792 on the number of **real zeros** per unit length under the full stationary moment law. This is an internal proof draft. Try to bound the density above directly or show that many simple zeros cannot meet the moment requirements.

Write $A=P_I M_U P_I$ on the band and $B=A-2$. For each zero $a$ take the vectors $X(t)/(t-a)^j$ for $1\le j\le m_a$. Applying $B$ gives the $(j-1)$st divided derivative in $a$ of $2\pi i R_+(a)k_{\bar a}(t)$ by polynomial division in the two exterior bands. Thus the Hermitian form pairs only conjugate roots, and the paired block has rank equal to the order of the pole in $R_+/X$. Each conjugate nonreal pole pair of order $r$ contributes exactly $r$ positive and $r$ negative directions.

At a real zero $x$, the preprint projection identity gives $J'(x)=-2(P_+U)'(x)/3$, and $2\pi i(P_+U)'(x)=\int U(t)/(t-x)^2\,dt>0$. Thus every real zero is simple and contributes one strictly negative direction. Truncate roots to a horizontal strip and bounded occupancy in unit columns. The divided vectors have bounded synthesis by uniform local derivative estimates, summable tails for $j>1$ and the Bessel bound for integer translates of $1/(t-i)$ for the leading tail. Project the positive and negative block directions into their respective spectral subspaces. The maps are injective by strict sign. Polar decomposition and stationarity give lower bounds on the corresponding averaged spectral masses. They sum to equality with the atom and the total zero intensity one.

Consequently, for the preprint averaged spectral measure $\nu$, real zero intensity is $1+\nu(\{2\})-2\nu([2,4])$. The polynomial in packing-r4.md that bounds the atom also majorizes the entire tail $[2,4]$ since its optimizing parameter is positive. Thus the intensity exceeds $1+0.1008-2(0.3108)=0.4792$. No contradiction yet.
