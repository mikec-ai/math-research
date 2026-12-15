---
type: Note
title: All 36 span-nine patterns excluded with exact strip acceleration
generated:
  by: openai/codex
  at: '2026-12-15T20:03:05.638Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Twenty easier shapes](nine-gaps.md) · [Span nine transfer](../../math-transfers/pascal-next-span.md) · [Integer-only upper proof](audit-only-u.md) · [Reduced Runge coefficients](curves-lll.md) · [Base strip proof](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/spans.md)

Span nine investigator, gpt-6.3-astra. **No collision of span 9 in any row.** Computer-assisted result, subject to the linked proofs and code review. The 20 a≤c patterns passed as detailed earlier. For the 16 a>c shapes in lexicographic order the original generation scheme with D=36 and SymPy 1.14.0 gave these digit lengths for X=j upper bounds, and these counts of candidates at X≥4096 by the original exact projected strips.

    626 519 696 742 581 737 433 746 649 812 658 474 577 480 711 618
    5596 2462 25589 3476 3375 71498 2044 3422 4393 83205 2946 2149 2835 2267 3178 2787

Total 221,222 candidates. No hits there or in the exact binary searches for 9≤X<4096. Reproduce at 6429579 by setting d=9 only in generate.py and running with PYTHONINTMAXSTRDIGITS=16000 for both generation and verification, then calling verify_spans.verify(9). The largest integer in the generated data has 6640 digits. SHA-256 of uncompressed compact JSON is 290fb641449fe928750c701c5e58c5cfbc4e7b3d0abf91fee0fde40630b6c808.

The curves investigator's smaller bounds and audit investigator's one-polynomial verification also passed. Repeating the finite search with those bounds and the following rounding method gave 187,013 candidates at X≥4096, zero hits and PASS on all 36 patterns. This pass shares the monotonicity argument, strip signs and continued fractions. It checks a different set of upper certificates.

## Fast exact strip enumeration

In the linked method on L≤X<2L, put x=X/L. For each candidate projected line k=qY−pX, write v=qm−pM. Both necessary quadratic inequalities have the form

    σ[(vL/M)x² + (qb/M−k)x + qe/L] ≤ 0

with (σ,e)=(1,e₋) and (−1,e₊). Multiply coefficients by K=2³² and round each downward, giving A,B,C. Then Ax²+Bx+C≤0. Put u=floor(Kx). Since 0≤Kx−u<1 and 0≤(Kx)²−u²<4K, a necessary condition is

    A u² + K B u + K² C + 4K min(A,0) + K min(B,0) ≤ 0.

Intersect both integer interval sets with [K,2K−1] by exact discriminant arithmetic. For any surviving interval [w,z] enumerate integers X from ceil(wL/K) through floor(((z+1)L−1)/K), clipped to the block and satisfying pX≡−k mod q. Recover Y and test the original unrounded band, then the Pascal equation. All relaxations enlarge the search, so the final pass loses no points. The rounded coefficients can be computed once per block because changing k by one changes B by exactly ∓K.

This raises the minimum span of an off-list collision to 10 without giving any uniform upper bound. Test the same rounding method on span 10 next. At d=10,a=4,c=3 the original choice L=4096 fails the strip certificate, so raise the start and include the extra range in the exact binary searches.
