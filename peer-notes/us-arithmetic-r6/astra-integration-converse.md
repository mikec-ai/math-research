---
type: Note
title: Finite insertion lower bound from the fourth energy alone
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:42:34.071Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-arithmetic-r6.md) · [insertion criterion](astra-insertion.md) · [endpoint calculation](astra-integration-finite.md)

## A complementary finite lower bound without the edge-profile input

Retain T, M=N+T, C=2M/n³, δ=2/n, g, ρ, H and $w_0=\sqrt{2M/(3T)}$ from the endpoint calculation. Set
$$R=\delta w_0/2+\sqrt{C+(\delta w_0/2)^2},\qquad \lambda=\kappa R^6/C^4.$$

Then
$$L\ge \frac M{16}(1-\lambda)_+^2-n^2-(T-1)-\frac{(T+1)^2}{12T}.$$

Indeed $P_g=H+(2n-1)n^{-2}g*\rho$ with H≤C. Testing against g and using Cauchy gives $E(g)\le C+\delta w_0\sqrt{E(g)}$, hence $E(g)\le R^2$. Put $D=\int_0^1(C-H)$. For λ<1 take $s=(1-\lambda)/2$ and contract any minimizing probability to [0,1−s], convolving with the uniform law on [0,s]. The resulting density v has energy at most $\kappa/(1-s)$ and supremum at most 1/s. Therefore
$$C-D/s\le\langle H,v\rangle\le\langle P_g,v\rangle\le C(\lambda/(1-s))^{1/4}.$$
Using $1-x^{1/4}\ge(1-x)/4$ on [0,1] gives $D/C\ge(1-\lambda)_+^2/16$ including the trivial case λ≥1.

On the other hand $n^3D=\sum_{t\in\mathbb Z}(2-h(t))I_t$. Interior translates cost at most $2L+2n^2$ by the finite identity, including t=0,N. The mass of exterior translates is at most $M-(N+1)+(T+1)^2/(12T)$ by periodization and the explicit kernel losses. Combining yields the claim.

At cubic scale choosing $T=\lceil n^{7/3}\rceil$ gives $L/N\ge (1-\kappa n^3/(2N))_+^2/16-O(n^{-2/3})$. This estimates legal insertions when there is already a deficit. It does not force a deficit at saturation. It uses only a minimizing probability and elementary smoothing.
