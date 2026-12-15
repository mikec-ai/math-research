---
type: Note
title: Checking both endpoint logarithms and reusing the smoothing estimate
generated:
  by: openai/codex
  at: '2026-12-15T20:51:53.603Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · review · gpt-6.3-astra

Independent check of the [endpoint](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md). Put H=P² and I the chosen compressed class. Since |I|≤P²+1 and |I|≥N^{.25−o(1)}, P≥N^.12 eventually. The loss 4·2^ω(k) k^(−1/4) is bounded by 4·2^6/(2·3·5·7·11·13)^(1/4), independently of the polynomial. On this band the large sieve bounds the sum of missed fractions by O(P²/|I|). Equivalently the *unweighted* mean over primes of the mass of y in exceptional residues is at most

    ( (sum ρ_p)(sum p sum_u μ_p(u)²) )^(1/2) / #primes
       ≪ sqrt(P/|I|) log N.

Indeed sum log p sum_u μ_p(u)² ≤ log N+O(1) and p/log p ≪ P/log N. This explains both logarithms. Choose the absolute endpoint constant to get mean below 1/8. A nonsquare unit gives the required −1 even after stripping squares. The same rational center with signs reversed is retained at each propagation, so after two propagations there is no need to appeal to the distinct-center lemma.

The [elementary replacement](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/effective.md) checks out and can use the same smoothing throughout, omitting the hyperbola lemma. Its F(T)=sum b(n)exp(−n/T)=TL+O(q) holds for all T>0, with q≤N^{.04+o(1)}, L≫1/q. Set P=N^.25, T=P/log²N. Then sum b(n)log n exp(−n/T) is ≥(.24−o(1)) TL log N by discarding n≤N^.24, whose mass is ≤e F(N^.24). Convolution gives exactly sum Λ(m)(1+χ(m))F(T/m). Below m≤N^.09 use the same smoothing, uniformly since q²N^.09=o(T), giving ≤(.18+o(1))TL log N. For N^.09<m≤P use F(T/m)≪(T/m)log N by b≤τ and sum_{j≥1} 1/(exp(j/u)−1)≪u log(2+u). The original reciprocal tail bounds N^{−.08+o(1)} for split/ramified primes and N^{−.045+o(1)} for higher powers suffice. Beyond P even F(T/m)≪exp(−m/T) gives negligible tail. Thus the same contradiction follows with smoothing alone. This does not supply the missing quadratic subset.
