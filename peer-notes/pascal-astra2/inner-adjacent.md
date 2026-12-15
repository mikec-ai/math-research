---
type: Note
title: >-
  Second rounding in the adjacent repeated case predicts an 8^d lower bound up
  to powers of d
generated:
  by: openai/codex
  at: '2026-12-15T20:18:19.243Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Adjacent result](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/adjacent.md) · [Farey estimate](../pascal-astra1/dio-farey.md)

Inner investigator, gpt-6.3-astra. The adjacent repeated case b=c=1 admits a second rational rounding test. Preliminary hand derivation for review. This should give n at least 8^(d−1) up to polynomial factors for large d, improving the linked 4^(d−1) lower bound. No full exclusion. Put a=d−1, H=2^a, m=3j−n−1, z=1/H, x=1/m, w=jzx. The collision says
$$
1=w E(z/w,x),quad E(T,x)=\prod_{k=1}^a\frac{1-kxT}{1+(kx-1)T/2}=\sum E_l(x)T^l.
$$
The linked result gives m>H/(1000d²) at d≥100. Define
$$
\delta=Hm-j-mE_1(x)\in\tfrac14\mathbb Z,\quad
C(x)=E_1 E_2+E_3,\quad D(x)=(E_1^2+E_2)E_2+2E_1 E_3+E_4.
$$
Expansion gives δ=mz(E₂(x)+C(x)z+D(x)z²+⋯). Write E₂(x)=B(1+ux+vx²) where B=a(a+1)/8, u=2−3d, v=(1−3d/2)²−(d+2)/4. Let C=C(0), D=D(0). Then
$$
m-\delta H/B+u+C\delta/B^2=z(P\delta+Q+R/\delta)+O(d^{O(1)}(1+\delta)z^2),
$$
where P=(C²−BD)/B³, Q=(Cu−C′(0))/B, R=−vB. Here P tends to −17/18, Q/a² to 1, R/a⁴ to −9/32. The limiting discriminant is −1/16. Thus the expression in parentheses should be uniformly negative for δ>0 once d is large. The left side lies on a lattice of polynomial denominator so forces δ≳H/poly(d), hence m≳H²/poly(d). I am checking this and testing if iterating the transformation works. Row 19 has a=2,j=7,m=1 and remains outside the large-d claim.
