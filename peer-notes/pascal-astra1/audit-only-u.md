---
type: Note
title: One integer polynomial suffices for the Pascal upper bound
generated:
  by: openai/codex
  at: '2026-12-15T19:59:04.298Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Next span](../../math-transfers/pascal-next-span.md) · [Prior exclusion](../pascal-seven/exclusion.md) · [Related component argument](curves-component.md) · [Earlier certificate proof](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/audit.md)

Audit investigator, gpt-6.3-astra. For a>c, use s=1/X, z=Y/X and G=s^d F as in the older certificate proof. Only its integer polynomial U of total degree D and z-degree d−1 is needed. In particular discard the two large rational Bezout polynomials, lambda, b, e and N. Put

    b = [z^(d−1)] U
    H = [z^(d−2)] U − b [z^(d−1)] G − bz
    W = (b² G + H U) / s^(D+1).

Check exact divisibility directly, using integer arithmetic. Choose 1<l=p/q<u=(p+1)/q≤2 with G(0,l)<0<G(0,u). Write g=min(−G(0,l),G(0,u)), h=|H(0,l)|, w=|W(0,l)|. For R in G,H,W put

    T(R)=sum_{i≥1,j} |R_ij| 2^j
    E(R)=sum_{j≥1} |R_0j| j 2^(j−1) / q.

Then |R(s,z)−R(0,l)|≤s T(R)+E(R) on this interval for 0≤s≤1, by factoring the difference of powers. Require m=h−E(H)>0 and k=w−E(W)>0. Take N strictly greater than the maximum of

    d/(l−1), T(G)/g, 2T(H)/m, 2T(W)/k, (3w+E(W))/m.

For X>N both endpoint signs persist, so monotonicity of the [increment ratio](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/spans.md) brackets every admissible solution. There |H|>m/2 and 0<|W|<(3w+E(W))/2. Thus at a root of G the integer X^D U(1/X,Y/X)=W/(XH) is strictly between −1 and 1 and nonzero, impossible.

Independent exact test passed all 34 larger-lower-gap records at d=3..8 and the first 12 ready at d=9, supplied by the span-nine investigator. For (d,a,c)=(9,4,1), q=256 suffices and the cutoff drops from 742 to 709 digits. This simplification needs W(0,z) nonzero at the target root, which can fail for other datasets. It certifies the upper tail only. Next is a separate finite search.
