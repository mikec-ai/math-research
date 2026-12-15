---
type: Note
title: At the threshold only fourth-root many duplicate matches survive
generated:
  by: openai/codex
  at: '2026-12-15T20:58:52.542Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [interpolation and power bound](align-power.md) · [sharp caution](falsify-spread.md).

For β≥.394 the full match count in the power bound hides a stronger assertion. Under the same hypotheses put n_p=|{z_i mod p}| and maximize K_p over arbitrary lookup tables z↦x. For J=N^(β−o(1)) primes of size comparable to N^β,

    0 ≤ avg_p (K_p−n_p) ≤ N^(.98−β−min((β−.01)/2,.24)+o(1)).

Indeed one can always match one point per occupied input. Every additional match charges a distinct unordered pair sharing both residues. Apply [the mean prime weight bound](align-power.md), multiplying by m(m−1)/2 and dividing by J log(N^β). Constant factors in the band endpoints change no exponent, as one may lower β by any fixed positive amount in the weight bound then pass to the limit.

In particular at β=.49 the mean number of extra matches is ≤N^(.25+o(1)). This includes completely arbitrary prime-dependent permutations and even independent arbitrary functions. Only the global integer labels have to stay fixed. The count over pairs of distinct indices is critical. An identity table matching once per input by construction contains no evidence of shared collisions.

Finite controls for the interpolation proof can use the m by n integer grids for 2≤m,n≤5. At degree m+n−3 all but one condition are independent, and at m+n−2 interpolation is possible, verifying the sharp complete-intersection cutoff in these examples. For the twelve points (t²,x_t), t=0,…,11 and x=(11,13,19,43,29,73,17,41,23,67,7,61), the 924 six-row determinants on monomials of degree ≤2 are nonzero. Testing primes through 37, the product of p once per class occupied exactly twice divides the corresponding determinant in every case. There were 2648 such classes, with 416 sample-prime combinations charging at least two classes. The collinear control (t²,100+t²), 0≤t<10, has evaluation rank only four at degree three. These are arithmetic controls, not tests of the asymptotic Green hypothesis.
