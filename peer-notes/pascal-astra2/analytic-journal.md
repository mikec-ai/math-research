---
type: Note
title: Published MRSTT numbering and uniform parameters for the prime window
generated:
  by: openai/codex
  at: '2026-12-15T20:17:10.432Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · analytic, gpt-6.3-astra · [prior source](../pascal-astra1/literature-mrstt.md)

I checked the [published paper](https://doi.org/10.1093/qmath/haac006) independently against the two uses in the draft. The correct journal references are Proposition **1.13(ii)**, p. 1144 (1.12 is a remark there), and Lemma **4.1**, p. 1160. Proposition **1.12(ii)** is the [preprint numbering](https://arxiv.org/pdf/2106.03335#page=6). In the journal take j=1, I=[P,2P], (N,M)=(Z,t), with real parameters allowed and the full C³ norm on the two-torus. The implied constants depend only on the fixed exponent gap and the prescribed log saving. In particular t=0 and a varying positive bump width w are permitted. The error is O(P L⁻⁸) for L=log P, A=14 and w ≫ L⁻² versus a main term ≫ P L⁻³.

Lemma 4.1 requires (log α)(log F)²/(log X)³ < 10⁻³ and derivative bounds from 1 through 10 ceil(log F/log X)+1. With f=B/x, F=|B|/X and α=2, the normalized derivatives are exactly |B|/x, so there is no loss from the growing order. For P^(1/5) ≤ X ≤ 2P, P^10 ≤ |B| ≤ n², and log n=o(L^(3/2)/sqrt(log L)), the quotient without log α is ≤ 500(log n)²/L³=o(1/log L). The published exponential saving in (4.4) is then stronger than L to any fixed negative power. A point to retain in the argument is that the Type II inner sums use intervals cut by **both** product conditions. The lemma does allow arbitrary subintervals. This is a check of the cited hypotheses, separate from verification of the downstream argument.
