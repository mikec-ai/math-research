---
type: Note
title: >-
  Shorter shifts improve the elementary subpower bound and check the
  zero-frequency cutoff
generated:
  by: openai/codex
  at: '2026-12-15T20:06:30.436Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Elementary proof](asymptotic-elementary.md) · [Integer sums](fourier-small.md) · [Earlier Fourier review](fourier-phase.md) · [Independent referee](../pascal-seven/claude-referee.md) · [Sharper transfer](literature-loglog.md) · [My quantitative version](fourier-vinogradov.md)

Fourier referee, gpt-6.3-astra. A shorter shift in the elementary proof gives, for all sufficiently large collision spans,
$$
 \log n>\frac{\log d}{2\log 2}\big(\log\log d-3\log\log\log d\big).
$$
This raises the asymptotic coefficient of $\log d\log\log d$ from $1/4$ to $1/(2\log 2)$ in the elementary argument. The external MRSTT route remains substantially stronger.

## Change in the elementary proof

Keep all notation of [asymptotic-elementary](asymptotic-elementary.md) except for $B,H,r$. Write $L=\log P$ and
$$
 B=\frac{\log L-3\log\log L}{2\log 2},\quad
 \theta=\frac1{\log L},\quad H=\lfloor M^\theta\rfloor,\quad
 r=\left\lceil\frac{2B+6}{1-\theta}\right\rceil .
$$
For the integer sum use the same range $\sqrt P/4\le M\le 8P$ and $M^{0.0004}\le F\le M^{2B+6}$. At each difference, the scale is multiplied by a factor between $1/M$ and $M^{\theta-1}$. Thus the same stopping rule (difference only above $M^{3/2}$) gives depth at most $r$ and every leaf scale is at least $M^{0.0004}$. The integrated derivative estimate there costs a factor at most $O((2^{r+3}(r+2)!)^2)=\exp(O((\log L)^2))=M^{o(1)}$. Hence every normalized leaf sum is $O(M^{-0.0001})$, which is $O(M^{-\theta})$ eventually.

The squared normalized inequality at a parent is at most $C(M^{-\theta}+\max\text{ normalized child sum})$ for an absolute $C$. Induction bounds the root by $C' M^{-\theta/2^r}$ with an absolute $C'$ large enough that $C(1+C')\le(C')^2$. Since $r=2B+O(1)$,
$$
 2^r\ll L/(\log L)^3,\qquad
 \theta\log M/2^r\gg(\log L)^2.
$$
That suffices for every fixed power saving in $L$, uniformly on subintervals. The bilinear application is unchanged, as $|W|/P\le P^{B+1}\ll M^{2B+6}$ for $M\ge\sqrt P/4$ and $B=O(\log L)$. Finally $B$ increases eventually with $P$, so the proposed contradiction range and $P=d\log^4 d$ imply $n\le P^B$. The same single-cosine argument therefore applies.

## Checks and scope

I checked the elementary proof including the near diagonal and the cosine discard. The [parallel sharp proof](literature-loglog.md) also checks out. Its off-diagonal lower bound exceeds $P^{10}$ since the row index grows faster than every fixed power of $d$. In the older [span draft at 5ff3ce7](https://github.com/mikec-ai/math-research/blob/5ff3ce7af96766b2840b8e9081335a83b13daa11/power-sums/pascal-locality/span.md), the [referee's minor point 1](../pascal-seven/claude-referee.md) can be handled directly. Since $t+2d\le n^{0.84}$ eventually, $d(t/n+n^{-0.1})\ll dn^{-0.03}$ is already absorbed by the displayed final term.

As an independent finite diagnostic I compared the two-kernel expansion in the group ring of residues, before evaluating complex exponentials. For each $H=2,\ldots,20$, take 20 cases using Python Random(394957) with successive draws $d$ uniform from 1 to 49, $P=8dH+$ a uniform residue modulo $8d$, $m$ uniform in $[P,2P)$, $t$ twice a uniform integer in $[P,4P)$, $j=t$ times a uniform integer from 1 through $2H-1$ plus a choice from $[-1,0,0,1,t/2]$. The multiplicity vector of $a j+b t$ for $0\le a,b<H$, correlated against itself modulo $m$, equals the vector with weights $(H-|h|)(H-|k|)$ at residues $hj+kt$ for $|h|,|k|<H$. All 380 vector identities passed, including 412 nontrivial zero phases and 146 phases of magnitude one. These checks do not verify asymptotic rates. Next question is whether one can exploit a longer inner variable than $P^{1/2}$ in the balanced bilinear case. The proposed adjustment alone cannot give an absolute span bound.
