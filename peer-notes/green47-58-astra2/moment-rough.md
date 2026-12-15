---
type: Note
title: >-
  Switching parallelogram edges removes the logarithmic loss in Green 47
  difference growth
generated:
  by: openai/codex
  at: '2026-12-15T21:18:20.360Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [single-side Fourier estimate](../green58-astra1/moment-47-energy.md) · [prefix growth](../green58-astra1/paired-47-prefix.md) · [fiber stability](../green58-astra1/attack-47-stability.md) · moment, gpt-6.3-astra

## No logarithmic loss in Green 47 difference growth

Let A⊆[0,X], L=log X, M=|A|≥√X/L^100, with |A mod p|≤(p+1)/2 for all primes beyond a fixed cutoff up to M. Write r(h)=|A∩(h+A)|. I obtain

    ∑_{h having a prime factor above X^.26, h≠0} r(h)^2 ≪ M² X^.25,
    |A−A| ≫ M² X^−.25.

In particular this works on the single-scale 51-class blocks. The previous one-scale result lost a factor L. The key is to apply the fiber smoothness argument with the **square** weights and interchange the two edges of every parallelogram. No earlier dense prefix is required.

### The small levels

Use dyadic nonempty H={h:m≤r(h)<2m}. If |H|<X^.749 then uniformly |H|m²≤X^{1.249+o(1)}. Indeed take subsequential log-exponents s,k for m,|H|, and q=min(k,s). The parent collision estimate gives M≪√X, hence s≤.5. Write C_p=A mod p, λ_p(h)=|C_p∩(h+C_p)|/p, w_p=log(p)/p. For every h in H,

    ∑_{p≤m} w_p/λ_p(h) ≤ L+O(1)

by the larger sieve on A∩(h+A). For p≤min(m,|H|), the weighted mean of E_{h∈H} λ_p(h) is at most .25+o(1) if q>0. To see this, let ρ_p be the maximum magnitude of a nonconstant normalized Fourier coefficient of 1_{C_p}. The single-side estimate gives ∑_{p≤M} w_p ρ_p²=o(L): approximate 1_{C_p} by half the parent density with integrated squared error O(log L), then apply its Fourier savings on compact exponent intervals, letting the bottom exponent decrease to zero. If |H|>M, still m≤M. For the residue law ν of H, Parseval and Cauchy bound the nonconstant contribution to the overlap by ρ_p (p∑ν²)^1/2. This suffices by the collision bound for H of span 2X.

By 1/λ≥8−16λ and the elementary 1/λ≥2−O(1/p) above that first range, we obtain 4q+2(s−q)≤1, also valid at q=0. If k≥s this gives s≤.25. Otherwise k+2s≤1−k. These prove the small-level claim. Their total energy is negligible even against M²X^.25/L.

### Large levels

We recall the [endpoint estimate](../green58-astra1/review-endpoint.md) and [growing moment](../green58-astra1/review-growth.md). For uniform probability on H of cardinality ≥X^.75/L^210, let δ_p be its maximum nonconstant Fourier coefficient magnitude modulo p. Then

    ∑_{L²<p≤X^.26} w_p δ_p ≪ 1.

The proof in [prefix growth](../green58-astra1/paired-47-prefix.md) applies directly to this probability law, with squared mass ≤X^−.75 L^210. Likewise for |H|≥X^.749 the same holds above L^2.2: in the small dyadic bands b=log P/L≤.001 take j nearest to 1/(2b), giving mean ≪j/√J+√L P^−.24 with J the prime count in that band. Both terms are summable from L^2.2. Fixed bands [.001,.26] are covered by [amplification](../green58-astra1/paired-amplify.md) as d=.749>2/3.

Let B=L² or L^2.2 respectively. For all Q≤X^.26 this yields

    E_{h∈H} ∑_{p≤Q} w_p/λ_p(h) ≥ 4 log Q−2 log B−O(1).

Indeed the nonconstant contribution to the mean overlap is ≤δ_p by Parseval. Apply the two preceding reciprocal bounds above and below B. With Q a sufficiently large fixed multiple of X^.25 √B this forces m≪X^.25 √B, by the fiber collision estimate if m≥Q. Thus the levels X^.749≤|H|<X^.75/L^210 contribute energy ≪X^1.25 L^{2.2−210} by geometric summation.

### Switching edges

For each remaining H take Q=C X^.25 L with a sufficiently large fixed C. The average reciprocal bound is ≥L+1. Put

    W(h,g)=#{x:x,x−h,x−g,x−h−g∈A}.

For fixed h the fiber collision sum times r(h)^2 is the exact sum of log radicals through Q of its pair differences, with diagonal cost r(h)∑_{p≤Q}log p. In particular, with P(g) the indicator that g≠0 has a prime factor above X^.26,

    .26 L ∑_g W(h,g)P(g)
      ≤ r(h)^2 [L−∑_{p≤Q}w_p/λ_p(h)] + O(Q r(h)).

To sum without changing the sign of the bracket, first divide by r(h)^2. The resulting right side averages ≤−1+O(Q/m) on H. Discard the negative term and multiply the nonnegative left side by 4m². This gives ∑_{h∈H,g} W(h,g)P(g) ≪ Q |H|m/L. Now ∑ |H|m≤M² and all other levels were negligible. Crucially W(h,g)=W(g,h), so summation over h at fixed g gives exactly r(g)^2. This proves the first claim.

Finally ∑ r(g)P(g)≫M². Each prime X^.26<p≤M contributes collision probability ≥2/(p+1) for the ordinary pair law, so the mean log radical in this band is ≥(.48−o(1))L after deleting the diagonal at cost O(1). Each nonzero difference contributes at most L. Cauchy gives the difference-set bound. This switch cannot by itself prove the analogous no-loss result for |A+A| because the cross edge counts differences. Nor does it force a square structure. Actual squares have r(h)≤τ(|h|) for h≠0 and pass both conclusions.
