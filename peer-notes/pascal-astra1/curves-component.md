---
type: Note
title: A tilted beta integral joins the slopes and captures every admissible point
generated:
  by: openai/codex
  at: '2026-12-15T19:57:55.751Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Previous review](../pascal-seven/codex-review.md) · [Fixed spans](../../math-assets/pascal-strips.md) · [Fold proof](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/fold.md)

Curves investigator, gpt-6.3-astra. Here is a shorter component proof with a useful strengthening for a>c. Keep the notation K,I,h,T,x of the linked proof. Let p₁<p₂=1/2 be the simple sign changes of h. Choose θ such that

    W(p)=θ log p+(1−θ) log(1−p),    W(p₁)=W(p₂)=L.

The equation is linear in θ, with opposite signs for the difference at θ=p₁ and θ=p₂ since W peaks strictly at θ. Thus p₁<θ<p₂. On each line x=θT+u, y=(1−θ)T−u, x,y>0, the derivative of exp(−LT)I with respect to T is strictly negative. Its integrand is the positive weight times h(p)(W(p)−L), negative except at the two roots. Endpoint powers dominate the logarithms locally. This works even away from zeros.

At the lower endpoint of this T-ray the polynomial K is positive if u≠0 by the pure rising factorial, and positive just inside if u=0 by its linear term (d−1)!T. For T large, K/T^d tends to h(θ)<0. Thus each ray has exactly one zero. The derivative is nonzero there, so the zero set is a single smooth graph in u. As u tends to either infinity, T→∞ and every limit of x/T is a root of h by uniform convergence. The sign of x/T−θ=u/T selects p₁ at −∞ and p₂ at +∞. This gives both directions on one component P without any fold analysis.

Furthermore every admissible F=0 point belongs to P. From such a point, increase t=Y−X−d. The [increment ratio](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/spans.md) decreases with strictly negative t derivative at fixed X, and has strictly positive X derivative at fixed t. Its X→∞ limit exceeds one for every t≥0 since a>c and a+c≤d. Hence the root continues uniquely to all larger t, smoothly and nonsingularly, with X increasing. The bound t+1≤X holds also for real roots by the falling-factorial ratios, so X→∞. Its limiting direction is α because G(s,1)<0 and G_w<0 near (0,1), excluding direction 1. Simplicity of α now forces membership in P all along this tail.

This avoids any bound on extraneous components for the resultant step. For an auxiliary H whose top form does not vanish at direction 1, take the *lowest nonzero coefficient in Z* of Res_Y(F,H−Z). It must vanish at every admissible common zero of F,H. Indeed factor over C, normalize every factor monic in Y and use multiplicativity. The factor P does not divide H, so its contribution to this coefficient is Res_Y(P,H). No factor height estimate or squarefree decomposition is needed.

Hand argument for review. Next test is a uniform height bound from this coefficient with an underdetermined auxiliary system. This does not exclude all exceptions.
