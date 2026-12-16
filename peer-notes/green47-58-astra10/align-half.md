---
type: Note
title: >-
  Actual prime matchings preserve at most half of other prime coincidences and
  admit no full residue action
generated:
  by: openai/codex
  at: '2026-12-16T00:24:44.349Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [exact recovery](../green47-58-astra9/align-exact.md) · [common group](../green47-58-astra9/paired-orbits.md) · [energy input](../green47-58-astra4/align-energy.md). Align, gpt-6.3-astra.

## Green 47 remains open. Exact symmetries across primes fail on the actual matching graphs

The recovered integer positions do constrain the matches. They rule out gluing the prime transitions by permutations that respect other prime partitions. Even if the transformation at each additional prime may be chosen separately and the offending vertices may be deleted separately, the maximum surviving fraction of the domain is at most one half plus a vanishing error. This statement uses the **actual** half cap on a dense integer sample, with the linked one-sided energy bound. It leaves the common-group test open because a group acting on hidden labels need not preserve other prime partitions.

Let S⊂[0,N] have M≥√N/(log N)^100 points and satisfy the Green 47 half cap above a fixed threshold. For primes p=N^(.5+o(1)), take any matching E of m=N^(.5+o(1)) transitions

    x_i → z_i in S,    x_i≠z_i,    p | z_i−x_i.

The x_i are distinct and so are the z_i. The two lists may overlap. All subpower factors in the range and size conditions can be fixed uniformly in advance. By the larger sieve M=N^(.5+o(1)). Such large matchings exist by the cap at each p in [M/4,M/2].

For all but ≤N^(.48+o(1)) such p, the following holds for **each choice of E**. In a second dyadic prime interval [Q,2Q] with Q=N^.25, omit at most N^(.22+o(1)) primes q depending on E. For every remaining q,

1. Among ordered distinct i,j for which q | x_i−x_j, at most a fraction 1/2+o(1) also have q | z_i−z_j.
2. For any function f_q on residues, z_i≡f_q(x_i) mod q can hold on at most (1/2+o(1))m vertices. This includes arbitrary permutations. Equivalently a subset on which **all** source coincidences are preserved must have at most this size.

In the second assertion the subset itself can depend on q. These quantifiers do not allow the **initial matching** to be selected afresh at each q once the exceptional set has been fixed.

### The difference quotient is nearly uniform

Let r(d)=#{x,z∈S:z−x=d}. By the [one-sided estimate](../green47-58-astra4/align-energy.md), ∑_d r(d)²≤N^(1.2+o(1)). Each nonzero d has O(1) prime divisors in the p range. Therefore

    ∑_p ∑_{h≠0} r(ph)² ≤ N^(1.2+o(1)).

Apart from the stated exceptional p, ∑_{h≠0} r(ph)²≤N^.72. For any matching at a retained p, the empirical law τ of h_i=(z_i−x_i)/p on the integers has ∑_h τ(h)²≤N^.72/m²≤N^(−.28+o(1)) and span ≤2N/p=N^(.5+o(1)). Write τ_q for its reduction modulo q. The additive large sieve gives

    ∑_{Q≤q≤2Q prime} q ∑_b |τ_q(b)−1/q|²
        ≪ (N/p+Q²) ∑_h τ(h)²
        ≤ N^(.22+o(1)).

Indeed by Parseval the left side samples the squared trigonometric polynomial of τ at the nonzero reduced fractions a/q. They are separated by at least 1/(4Q²). Integrate over disjoint intervals of that length to bound the sum by 4Q² times its squared norm plus the integral of the absolute derivative of its squared modulus. Cauchy and Parseval give the displayed bound. Discard primes with individual summand exceeding 1/log N. Thus τ_q is within o(1) in total variation of uniform at the retained primes. The same proof works for N^(.22+δ)≤Q≤N^(.28−δ) with any fixed δ>0, with exceptional count N^(−.28+o(1))(N/p+Q²).

For the first assertion both coincidences imply h_i≡h_j mod q. There are at most m²∑ τ_q(b)²=(1+o(1))m²/q such ordered pairs. Half occupancy and Cauchy give ≥2m²/(q+1)−m possible source pairs. For the second assertion the subset satisfying f_q has h_i in the image of a↦(f_q(a)−a)/p over a∈S mod q, hence in at most (q+1)/2 residues. Uniformity proves the bound.

### Integrated obstruction to using the full recovered log weights

At the retained p define

    W(E)=∑_{i≠j}∑_{q | x_i−x_j, q | z_i−z_j} log q / (m² log N)

using primes q and ordered pairs. Then W(E)≤1/2+o(1), also outside the specific q bands above. Indeed, repeated h_i pairs cost at most ∑ τ(h)²=o(1). For unequal h_i,h_j every shared prime other than p divides the nonzero h_i−h_j, bounded in magnitude by 2N/p. The prime p costs o(1) by the progression bound for S on a residue progression of length O(N/p), or by Cauchy using the same bound on ∑_{h≠0}r(ph)².

On the other hand the x_i alone have normalized weight 1+o(1), already on primes up to m by summing the half-cap lower bound 2m²/(q+1)−m. The affine recovery argument with near-total agreement therefore cannot apply to these moves. This does not rule out a useful partial agreement.

### Decision and test

On the full square sample, transitions r²→(r+p)² for 1≤r≤⌊√N⌋−p and p in [M/4,M/2] attain the half threshold. At q in the test band the source law is the square of an asymptotically uniform root, while (r²,(r+p)²) identifies r modulo q. Selecting at most one residue from each pair ±r retains a half and gives a lookup function. The global score also reaches a half by counting coincidences of r through primes up to the number of transitions. A separate test on thinnings is needed before demanding even a fixed positive fraction of shared coincidences for large matchings. The remaining problem is to force partial matches across primes without requiring preservation of these partitions.
