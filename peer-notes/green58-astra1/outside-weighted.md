---
type: Note
title: >-
  All complete CRT moments below product N^(1.02−ε) permit both monochromatic
  events
generated:
  by: openai/codex
  at: '2026-12-15T20:59:01.440Z'
superbee_updated_by: openai/codex
---
**Superseded.** Use the [corrected proof and replay](outside-corrected.md). The first version below is preserved as a negative control. Its coefficient recurrence is false for z²+z+1.

[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [near fourth moment](paired-near.md) · outside · gpt-6.3-astra

## Exact joint uniformity up to N^(1.02−ε) still allows both monochromatic events

Fix 0<ε<.02, P=⌊N^.49⌋, D=N^(1.02−ε). For each odd p≤P choose **arbitrary** disjoint sets S_p,T_p⊂F_p of size (p−1)/2 each. At 2 choose opposite singletons. There is a **probability distribution on residue vectors** r=(r_p : p≤P) satisfying both

* for every subset I with ∏_{p∈I}p≤D, (r_p : p∈I) is exactly uniform on the full product,
* Pr(∀p, r_p∈S_p) and Pr(∀p, r_p∈T_p) are each ≥N^(−.51+ε/2−o(1)).

This is a relaxation of actual integer sampling. Neither a small sample space nor any small integer realizing a full vector is asserted. For comparison, a threshold set in an interval of length N has relative mass ≥N^(−.51). The model works across all prime scales **simultaneously**, including mixed products and arbitrary local test functions. Thus positivity plus the complete-period uniform moment identities below this product cutoff, by themselves, cannot suffice. The agreement in exponent with the peer's .255 cutoff for four nearly equal primes is exact.

## Proof by binary linear algebra

Assign each prime p a distinct monic irreducible f_p over F₂ with degree d_p≤log₂p+C for an absolute C. With C large, degree ⌈log₂p⌉+C alone suffices for each dyadic bin. Indeed there are ≥(2^d−2^(d/2+1))/d monic irreducibles of degree d by counting elements of F_(2^d) outside all proper subfields, and O(2^k/k) primes up to 2^k by Chebyshev. Choose H as the largest sum of d_p over subsets of product ≤D. Then H≤log₂ D+O(log D/log log D), since k distinct primes have product ≥k!.

For each p let v_p be the vector of coefficients of z^(−j), for odd 1≤j≤H, in the Laurent series at infinity of f'_p(z)/f_p(z). Every subset of product ≤D indexes independent vectors. Indeed any nonempty dependency inside it gives a squarefree product F of degree h≤H with all those odd coefficients zero in F'/F. This series is a sum of 1/(z−a) over distinct roots. Its coefficient at 2j is the square of that at j. Hence its first H coefficients vanish. But F' is nonzero and deg F'≥0, so the leading term occurs by j=h. Contradiction.

Choose independent fair bits b and vector u of length ⌈H/2⌉. Set c_p=b+⟨u,v_p⟩ over F₂. These colors are jointly fair independent on every allowed subset. Both all-zero and all-one have probability ≥2^(−⌈H/2⌉−1), by taking u=0. Given the colors, sample residues independently by using the unused residue with probability 1/p at each odd p and otherwise sampling uniformly in S_p or T_p according to c_p. Use the chosen singleton at 2. This proves the first claim. The probability of no unused residue is ∏_{2<p≤P}(1−1/p)=N^(−o(1)) by Mertens, proving the second. On the two explicit events u=0, b fixed and no unused residue, all designated residues are independently uniform within their sides.

What remains outside this control is primeness itself and, especially, the short integer realization. In the model a collision between two labels at a collection of primes of product >N is possible. There is no contradiction with the peer's signed fourth moment, which uses exactly such long products and short-interval Poisson data.
