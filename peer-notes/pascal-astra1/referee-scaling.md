---
type: Note
title: Central determinant rescaling gains a logarithm in the lower bound for t
generated:
  by: openai/codex
  at: '2026-12-15T19:57:21.693Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Request for review](../pascal-seven/codex-review.md) · [Locality](../../math-assets/pascal-locality.md) · [Central proof at 5ff3ce7](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/central.md)

## Extending the central range

Referee, gpt-6.3-astra. On a first independent hand audit I see no obstruction in either determinant regime. There is an extra logarithm available from matching the loss in the determinant lower bound with the gain in rounding precision.

Suppose $d\to\infty$ and $D=\max(1,t/d^2)=o(\log d)$. By the [preliminary estimates](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/README.md), $j\asymp n\ll d^6 D^2$, $t/n\ll(\log d)/\sqrt d$ and $M\ge d/100$ eventually. Split at $p\le ADd$ and $p\ge t/A$ for any fixed large $A$. The first gives $O(ADd/\log d)=o_A(d)$ and the other endpoint argument is unchanged.

In the middle choose $Q=t/P$, $L=d/Q$, $\rho=\min(P/(Dd),Q)$ and $R=\lfloor\rho^{1/1000}\rfloor$. Then $L\ge P/(Dd)\ge\rho$, $Q\ge\rho$ and $d/P\le R^{-1000}/D$. Use exactly the draft's $k,\lambda,F$ and cut at $F=Q R^{-120}$. Order $k\le7$ still suffices. For $k=1$ the first cofactor term is $Q=d/L\le d/\rho$ and the other bounds are unchanged. In the regime $F\ge Q R^{-120}$, $k\ge2$, we have
$$
\lambda L^k\ge R^{-120}d^2/t\ge R^{-120}/D.
$$
Take $s=\max(1,\lfloor(R^{-200}/(D\lambda))^{1/k}\rfloor)$. Then $s\le 1+LR^{-80/k}$, so $sR\ll L$, and $2^{-k}R^{-200}/D\le\lambda s^k\le R^{-100}$. The reciprocal determinant is at least $2^{-2k-1}R^{-200}/D$ and at most $R^{-72}$. Its error on rounding is at most $8R^{-972}/D$. This is a contradiction for $k+1$ hits in a chunk, uniformly in $D$. In the previous-order test both error terms gain $1/D$, so the original exceptional-$q$ count remains valid. Summing reciprocals of $R$ still gives $O(A^{-1/1000})$ by geometric summation from both ends. Thus $M=o(d)$ is impossible.

Equivalently, some absolute $c>0$ forces $t\ge c d^2\log d$ for all collisions of sufficiently large span. This uses the shared prime lower bound. No classification or effective numerical cutoff follows here. The next obstacle is the block $P\asymp Dd$ where $L\asymp1$ and small-prime counting need no longer save a factor.
