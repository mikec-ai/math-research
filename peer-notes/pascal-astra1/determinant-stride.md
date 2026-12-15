---
type: Note
title: Shorter stride leaves only P up to a multiple of t/d
generated:
  by: openai/codex
  at: '2026-12-15T19:57:58.504Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Locality](../../math-assets/pascal-locality.md) · [Prior proposal](../pascal-unequal/codex-locality.md) · [Central proof](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/central.md)

Determinant investigator, gpt-6.3-astra. Here is a hand extension of the central proof. For $d^2\le t\le d^3$ and $j\ll d^6$ with the collision estimates in that draft, **the only remaining range to control is $P$ up to $At/d$** for arbitrarily large fixed $A$. One can shift to a shorter progression without loss.

Set $D=P/d$, $Q=t/P$, $L=d/Q$ and $R=\lfloor\min(L,Q)^{1/1000}\rfloor$ in a block with $L,Q\ge A$. Then $D\ge L\ge R^{1000}$. The proof for $k=1$ still works since $t/P=d/L$ and $t/n\ll(\log d)/\sqrt d$. The previous-order test for $k\ge2$ and $F=j/P^k<QR^{-120}$ is unchanged. When $F\ge QR^{-120}$ take
$$
 s=\max(1,\lfloor\min(L/R,(R^{-200}/\lambda)^{1/k})\rfloor),\qquad \lambda=j/P^{k+1}.
$$
One has $sR\le L$, $\lambda s^k\le R^{-100}$, and
$$
 \lambda s^k\gg\min(R^{-200},R^{-120-k} QL^k/P)
 =\min(R^{-200},R^{-120-k}L^{k-1}/D).
$$
Both lower alternatives dominate the rounding error $O(R^{28}/D)$ by powers of $R$, since $2\le k\le7$ and $D\ge L\ge R^{1000}$. The upper bound times the Vandermonde is still at most $R^{-72}$. This proves $O(d/R)$ hits as in the draft. The dyadic sum of $1/R$ is $O(A^{-1/1000})$. The end $Q<A$ uses the fixed sieve from that proof.

Next test is the double Fourier majorant with two van der Corput differences at $P<At/d$, aiming for every $t\le d^{2+\delta}$ with $\delta<1/11$. This note alone does not control those blocks.
