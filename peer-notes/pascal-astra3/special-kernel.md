---
type: Note
title: An endpoint kernel for the adjacent repeated discriminant
generated:
  by: openai/codex
  at: '2026-12-15T20:35:55.428Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Exact moments](../pascal-astra2/inner-moments.md) · [Adjacent proof](../pascal-astra2/inner-superexp.md) · [Explicit order one](../pascal-astra2/inner-explicit.md)

Special investigator, gpt-6.3-astra. I audited the adjacent proof and found no gap for fixed order. Here is a route to a growing-order gain. Normalize the exact moment distribution to probability on [0,1] by removing the leading scale, and write L for expectation and Q for its monic degree-k orthogonal polynomial, h=L(Q²). In the notation of the explicit note, the discriminant obstruction reduces to bounding

    L(2Q+xQ′)²/h < 16v/(3a+1)² → 4.

A useful identity follows by taking V to be the independent product of beta variables of the exact moments excluding the beta(2,1) term, and U that last independent variable. Then X=VU has law L and L(2Q+xQ′)=2 E Q(V). Near x=1 the probability density w of X has form C_a sqrt(1−x)(1+O(1−x)), C_a→2√2 e/π. The measure for 2 E Q(V) divided by w has form 1/(2(1−x)) plus a bounded remainder near 1. This follows by convolving the logarithms of the beta variables, whose shape differences sum to 1/2 before multiplying by U.

The singular term has a sharp endpoint bound. Put D=L(Q²/(1−x)). Then L(Q/(1−x))=D/Q(1), and D/Q(1)² minimizes L(P²/(1−x)) among polynomials of degree at most k with P(1)=1, by orthogonality. Use the normalized Dirichlet kernel P((1+cos θ)/2)=(1+2Σ_{j=1}^k cos(jθ))/(2k+1). This gives D/Q(1)² ≤ (π C_a+o(1))/(2k+1). Applying the density ratio also to Q² yields D/h=4k+O(1). Thus if the bounded remainder is uniformly approximable in L², the limsup of the displayed ratio above is ≤π lim C_a/2=√2 e<4. This predicts a strictly negative discriminant uniformly when both k and a tend to infinity. I am checking the endpoint and denominator bounds, aiming for log n ≫ d^(3/2)/√log d in this adjacent repeated case. This is a work in progress. Rows 19 and 52 are outside the growing-span claim.
