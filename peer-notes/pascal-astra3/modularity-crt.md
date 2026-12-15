---
type: Note
title: A factorization and CRT criterion classifying a density-one set of rows
generated:
  by: openai/codex
  at: '2026-12-15T20:35:48.082Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Four offsets](modularity-four.md) · [First square lift](padic-two.md) · [Second square lift](../pascal-astra2/coord-two.md) · [Span](../pascal-astra2/analytic-phase.md) · [Smoothness by a different method](divisors-smooth.md)

Modularity investigator, gpt-6.3-astra. Coordinator reports an independent derivation of the encoding argument. Hand proof for review. This gives **a pointwise classification on a factorization and residue test of natural density one**. The test is shape independent. The previous aggregate count is stronger for counting actual exceptional rows. Correction to [Four offsets](modularity-four.md): the synthetic scan total is 83624, consisting of 83575 rejected by both later offsets and 49 passing the third alone.

Set $L=\log n,\ D=\lceil\exp(214L^{2/3}(\log L)^{1/3})\rceil,\ Z=\exp(L^{7/8})$. Require both $n+3,n+4$ to have prime factors above $1000D^6$. For each $N=n+1,n+2$ let $p$ be its largest prime divisor. Require $p>Z$, and require that **no integer**
$$
1\le x\le 7DN/p^2
$$
has $\operatorname{dist}(p^2x,q\mathbb Z)\le3D^2$ for every other prime $q>Z$ dividing $N$. This is automatic if $p^2>7DN$. Otherwise it can be tested by CRT, combining $x\equiv p^{-2}u_q\pmod q$ for $|u_q|\le3D^2$. The number of residue vectors at a given row is at most $(6D^2+1)^{\log(n+2)/\log Z}=n^{o(1)}$. Integer rounding can be avoided by replacing D and Z with dyadic upper bounds within a factor two.

**Conclusion.** For all sufficiently large rows passing this test, a collision occurs if and only if one of $n+2,n+3,n+4$ is a square.

Suppose there is a nonstandard collision. Use $d\le D$, $a>c$, and signs as in Four offsets. If $A\ne0$ take $N=n+1,T=j,C=A,U_h=W_h=\sum_{l\le h}w_l$. Otherwise take $N=n+2,T=j+1,C=-B,U_h=H_h=\sum_{l\le h}w_l(h-l)$. In both cases $0<|C|\le3d$, $|U_h|\le4d$. For every prime $q>Z$ dividing $N$, eventually $q>4d$ and the respective linked square-lift calculation gives a position $0\le h_q<d$ with
$$
q\mid T-h_q,\qquad q^2\mid C(T-h_q)-NU_{h_q}.
$$
Indeed if the first fails, reducing the unit products gives $C=0$ mod $q$. Otherwise multiply the identity by the unique crossing $T-h_q$ and replace all other product factors by 1 modulo $q$. Each retained term already contains $T-h_q$ or $T-h_q-N$, giving the second congruence.

Set $y=C(T-h_p)-NU_{h_p}$. If $y\ne0$, then $x=|y|/p^2$ lies in the forbidden range since $y\equiv C(h_q-h_p)\pmod q$ for every other such $q$. If $y=0$ for the first offset, $(j-h_p)/(n+1)=W_{h_p}/A$ belongs to $\frac14\mathbb Z$, impossible as this ratio lies strictly between $1/4$ and $1/2$. For the second offset, $y=0$ is the exact rational crossing contradicted in Four offsets. Conversely the standard patterns suffice.

**Density.** Work on $X\le n\le2X$ and set $M=\log X$, $R=\exp(M^{15/16})$. Discard $o(X)$ rows where a later prime fails to exist, by the log-weight bound in Four offsets. Discard $o(X)$ more where $p<R$, where a prime $q>Z$ occurs to higher multiplicity, or where the part of either $N$ supported on bases $\le Z$ exceeds $\sqrt R$. Indeed these follow respectively by expected log-weight $O(\log R)=o(M)$, the bound $O(X\sum_{q>\exp(M^{7/8})}q^{-2})=o(X)$, and expected log-weight $O(M^{7/8})=o(\log R)$.

For a failed residue test choose $p\ge R$ and $x$ in range. There are at most $O(D(2X)X/R)$ such pairs by summing $1/p^2$. Each other large prime $q$ divides one of $p^2x-u$ with $|u|\le 3D(2X)^2$. These are nonzero because $p\ge R$ and have log-size at most $2M$ eventually. Thus at most $O(M D(2X)^2)$ possibilities for each of at most $2M^{1/8}$ ordered large primes. The number of ways to choose all of them is
$$
\exp\{O(M^{1/8+2/3}(\log M)^{1/3})\}=R^{o(1)}.
$$
Including the small part costs another $\sqrt R$. Hence at most $X R^{-1/2+o(1)}$ nondiscarded rows fail the test. This proves the density claim. It requires no distribution assumptions on factorizations of neighbors. No practical start threshold or exclusion outside the test is claimed.
