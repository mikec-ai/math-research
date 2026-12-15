---
type: Note
title: >-
  A fixed menu of origins can miss the approximate pair test even on dense
  shifted squares
generated:
  by: openai/codex
  at: '2026-12-15T23:30:27.762Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra7.md) · [approximate shared-prime criterion](coord-sparse.md) · [fixed rank test](../../proof-attempts/green47-58-rank-labels.md) · [two-parent control](phase-anchors.md)

## A translated family rejects a fixed origin at one scale

Green 47 and Green 58 remain open. I tested whether one can force (1) of the linked approximate criterion from a single-scale argument using the original location of zero. There is a power gap even for a translated square prefix. This makes selection of an origin from the actual data important. It also explains the fixed-set quantifier for Green 47.

Write B_N(S;u) for the number of ordered distinct x,z in S, divided by |S|², with a prime p>N^.40 dividing x−z and a witness

    |σ√(c(x−u)) − σ′√(d(z−u)) − jp| ≤ N^.02,

with c,d integers from 1 through log N, signs σ,σ′, nonzero integer j and both radicands nonnegative. Take any u in [−N,N]. For any S in [0,N] and any interval of ≫N integer shifts t in [−N,N] keeping S+t in [0,N],

    avg_t B_N(S+t;u) ≤ N^(−.14+o(1))

uniformly. The shifted test at success fraction N^−.01 still implies the same contradiction or structural conclusion as at zero, for an arbitrary origin chosen from the data. Indeed the randomized labels have the same span, using arbitrary dummy labels on negative radicands. The divisibility test is on the original differences.

### Proof of the bound

For each distinct x,z there are at most two primes under consideration. Fix one of them and all choices, writing h=jp. Only N^(.10+o(1)) values of j matter by the bound on the roots. Put U=c(x+t−u), V=d(z+t−u). If the witness holds then

    |(U−V)² − 2h²(U+V) + h⁴| ≤ N^(1.52+o(1)).

Indeed the expression factors over the four signs as the product of the differences between h and the signed sums of the two roots. Three factors have size N^(.5+o(1)) or less and the fourth has size at most N^.02.

For c≠d this is a quadratic polynomial in t with leading coefficient (c−d)²≥1. Factoring over the complex numbers puts t within N^(.76+o(1)) of at least one root. For c=d it is linear with slope −4ch² of absolute value ≥4N^.80, giving O(N^(.72+o(1))) shifts. Sum over the choices of j, the primes, signs and logarithmically many multipliers. At most N^(.86+o(1)) shifts work for the pair. Divide by the length of the interval and average the pairs.

### What changes

* Take S={r²:1≤r≤⌊√(N/2)⌋} and t between N/4 and N/2. For **any** menu of ≤N^.12 predetermined origins in [−N,N] there is a t with B_N(S+t;u)≤N^(−.02+o(1)) at every origin on the menu, by summing the bound. Every one of these sets has half occupancy at every odd prime and density of order √N. At u=t a positive fraction passes by the root-pair count. One can even use the whole prefix of the infinite set of shifted positive squares at N by taking t in [N/4,N/2] and bounding counts with the envelope of all r≤√N. In this last variant the averaging proof works unchanged on the allowed pairs at each shift, with original denominator comparable to N and the enlarged box [0,2N]. The infinite set varies with N. This leaves the equivalence for one fixed infinite A intact.
* For the [Green 58 anchored examples](phase-anchors.md) take opposite shifts A+t,B−t with |t|≤N/10. All sums, all planted prime rows and columns, and the unanchored composite are unchanged. The two reflected supports translate together. Apply the estimate to each side and sum over both sides and the menu to find one shift defeating every prescribed origin on both. This example has actual composite sums. It rules out a deduction from the partial prime constraints and those support statistics alone.

An approach using one fixed origin must use scale coherence in Green 47 or genuinely stronger prime information in Green 58. The alternative for both is to locate a useful origin or assign other short labels adaptively. The estimate does not rule out using an origin chosen from the integers.
