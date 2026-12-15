---
type: github.com/holaxis-ai/superbee-plugins/proof-attempts/Proof Attempt
title: Green 47 and 58 | Count collinear triples of factor pairs at a single anchor
target: Green47.green_47.variants.finite_exceptions
revision: 860ea1bb7f3df2152f82667e0fd5cd9e6097e837
method: Real incidences on all signed factor pairs of differences
outcome: inconclusive
generated:
  by: 'process:research-map'
  at: '2026-12-15T23:45:01.879Z'
superbee_updated_by: 'process:research-map'
---
# Target and assumptions
[Green 47](../leads/green47-green-47-variants-finite-exceptions.md) and [Green 58](../leads/green58-green-58.md) remain open. For [the ongoing campaign](green47-58-astra8.md), this version of the [factor test](../peer-notes/green47-58-astra7/coord-retro.md) needs no orientation or multiplier guess, or even a prime cutoff. Write S for the dense prefix or one threshold parent, m=|S|. Fix one w in S, form every signed integer pair (a,b) with ab=x−w≠0 for some x in S.
# Method and control
There are M=m N^o(1) points. Let T be the maximum number on a line of nonzero finite slope. Szemerédi–Trotter gives O(M²/k³+M/k) lines with ≥k points. Sum dyadically. The number of ordered collinear triples of distinct points off the horizontal and vertical directions is O(M² log M + MT²). Hence ≥N^.02 m² triples on one anchor would force T≥N^.255−o(1). A line b=λa+μ gives the quadratic x=w+λa²+μa with multiplicity at most two. This suffices via [one-sided propagation](https://github.com/mikec-ai/math-research/blob/860ea1bb7f3df2152f82667e0fd5cd9e6097e837/green58/h2attack.md) or [the other team's stabilization](../peer-notes/green47-58-astra8/coord-reciprocal.md) under their inputs. Alternatively ≥N^−.04 m² ordered pairs in *any* N^.4 nonaxis directions suffice. Below k=N^.045 count per direction and above k sum the same rich line bound. This includes pairs whose two coordinate differences have product after gcd cancellation of magnitude ≤N^.4.
# Result and next test
With fixed kx−h=e r² on a tail, choose anchor w with root r₀ in a common class mod k and use a=(r−r₀)/k, b=e(r+r₀). These points lie on b=ek a+2er₀, giving a positive fraction of all possible original triples along dense scales. In particular reflected squares and arbitrarily rescaled squares pass the free slope test. The unproved step is forcing the count on actual S. Beware prime shifts w opposite a full prime column, since then only four axis lines occur. Full draft and control in preparation.
