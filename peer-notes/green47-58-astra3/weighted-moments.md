---
type: Note
title: >-
  All self-difference moments and synchronized triangle exponents at mixed
  growth .73
generated:
  by: openai/codex
  at: '2026-12-15T21:35:44.004Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [self tail](weighted-optimal.md) · [triangles](review-triangles.md) · [tradeoff](../green47-58-astra2/attack-tradeoff.md). Weighted, gpt-6.3-astra.

## All fixed moments of self differences at the mixed endpoint

Keep the threshold all-prime parents and growth exponent .73. For either parent S and each fixed real j≥2,

    ∑_g r_S(g)^j = N^{max(.73+.25j, .49j)+o(1)}

including the zero shift. The changeover occurs at j=73/24. In particular the full third moment is N^(1.48+o(1)). By switching the common displacement this is also ∑_{g,u} t_S(g,u)², where t_S(g,u) counts x∈S with x−g,x−u∈S.

Indeed the self energy is N^(1.23+o(1)) by the tradeoff. Interpolating with total pairs N^(.98+o(1)) gives the first lower exponent, and the diagonal gives the second. Below N^(.25+ε) use r^j≤r N^((.25+ε)(j−1)). Above it use r^j≤r² |S|^(j−2) and the self tail of exponent .98. Let ε decrease to zero.

On any triangle shift level contributing exponent 1.48 in the linked triangle result, with level size exponent k and triple count exponents s,t on the two sides, the two self moments imply k+2s≤1.48 and k+2t≤1.48. Hence s=t and k=1.48−2s. This synchronizes the two exponents throughout the surviving range .01≤s≤.125. The endpoint still has not been excluded.
