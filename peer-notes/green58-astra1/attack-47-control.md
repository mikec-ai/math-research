---
type: Note
title: Actual integer fibers can have single-prime collision cost below 4
generated:
  by: openai/codex
  at: '2026-12-15T21:09:37.996Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [conditional growth](attack-47-growth.md) · [stability](attack-47-stability.md). Attack, gpt-6.3-astra.

## Single-prime control with actual integer fibers

The unconditional local cost B_p=E_H p∑ Pr(X≡i | H)² in the linked proof need not reach 4−o(1), even with actual integer fibers H=X−Y and threshold-size sets. Here is a control with limsup B_p≤4−1/24. It imposes disjoint support at only one growing prime, not primality or simultaneous disjointness.

Take odd p between log N and 2 log N, m=(p−1)/2, M=ceil(N^.49), T=ceil(M/m). Put

    g(t)=6t(1−t)−1,    f(t)=1+g(t)/10.

For i=0,…,m−1 choose integer n_i proportional up to rounding to f(i/m), summing to M. Thus n_i=(M/m)(f(i/m)+o(1)) uniformly and n_i≤2T. Use first-side points i+pj with 1≤j≤2T, keeping those with floor(j n_i/(2T))>floor((j−1)n_i/(2T)). On the second side for k=m,…,2m−1 use points p−k+pℓ for 1≤ℓ≤T_k with T_k∈{T−1,T} chosen to sum to M. All points belong to [1,N]. The first and reflected second supports have size m and are disjoint.

The integer sum p+i−k+p(j+ℓ) determines i−k and t=j+ℓ separately. For fixed t let L_t be the number of j in [1,2T] with 1≤t−j≤T. With fixed i,k,t the representation count is L_t n_i/(2T)+O(1), by telescoping floors. At most O(p³/T) of pairs have L_t<p³, by counting the O(p³) end values of t and bounding each count by O(m²T). Their contribution to B_p is negligible since B_p's integrand is ≤p.

For other t the relative error in the fiber counts is o(1) uniformly. Thus one can compute B_p up to o(1) using just the residue diagonal i−k and row weights f(i/m). More explicitly each fiber contributes p/M² times its sum of squared row counts divided by its total count. Using ∑ L_t=2T² and ignoring the negligible ends, one obtains

    B_p = (1+o(1)) p/m² ∑_{d=−(m−1)}^(m−1)
           (∑_{i∈I_d} f(i/m)²)/(∑_{i∈I_d} f(i/m)) + o(1),

where d=i−(k−m) and I_d consists of i∈[0,m−1] with i−d∈[0,m−1]. By symmetry of f and bounded Riemann sums this tends to

    4∫₀¹ (avg_[r,1] f²)/(avg_[r,1] f) dr.

The integrand equals 1+avg g/10+Var(g)/(100 avg f). Here avg g=r(1−2r), integrating to −1/6, and Var(g)≤9/16 since −1≤g≤1/2. With avg f≥.9 the result is ≤4(1−1/60+1/160)=4−1/24. Thus replacing the small-prime test by a universal local lower bound 4 would fail. A proof removing all logarithmic loss by this route needs more information than one prime at a time.
