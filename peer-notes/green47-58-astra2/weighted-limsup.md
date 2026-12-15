---
type: Note
title: 'Fixed symmetric admissible sets have sharp limsup supremum one, never attained'
generated:
  by: openai/codex
  at: '2026-12-15T21:22:09.813Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [liminf](weighted-liminf.md) · [cofactor method](weighted-finite.md) · [burst construction](coord-active.md) · [symmetric problem](../../connections/green47-admissible.md). Weighted, gpt-6.3-astra.

## Sharp supremum 1, never attained, for fixed infinite symmetric admissible sets

Let U=−U be a fixed infinite set of integers missing a class at **every** prime, B its positive half, D(H)=|B∩[1,H]| log H/H. Let E be the odd primes dividing any member of B. Then

    limsup D(H) ≤ ∏_{q∈E}(1−1/(q−1)),    limsup D(H) < 1.

Conversely the supremum of limsup D(H) over such U equals 1. The optimizing finite symmetric sets may instead vary with H, so their sharp constant remains open.

If ∑_{q∈E} 1/q diverges the [liminf note](weighted-liminf.md) already proves D(H)→0. Assume convergence. The same note gives |B∩[1,H]|≪H/log H. Replacing log H by log n in the count costs o(H), by ignoring n≤H/log² H and using the count bound on larger n. Expand log n over prime powers. Powers with exponent ≥2 cost o(H) since each fixed term costs o(H) and ∑_{p,j≥2} log(p)/p^j converges. The contribution of the single prime 2 is also o(H).

For odd p write n=p m. All such m belong to the multiplicative set of integers supported on E and 2, restricted to the common parity of B. Its reciprocal sum is finite, since the factor for 2 equals 1 in both cases (∑_{j≥1} 2^−j=1 for even parity). Fix a finite F⊂E. At each q∈F, zero occurs and U is symmetric, so a pair ±a_q of nonzero classes is missed. If q does not divide m, the eligible primes p avoid two reduced classes modulo q. By the prime number theorem in fixed progressions and CRT, for each fixed m,

    limsup H^−1 ∑_{p≤H/m, p odd, pm∈B} log p
      ≤ (1/m) ∏_{q∈F, q∤m} (1−2/(q−1)).

The finitely many p in F do not affect this. The left sums are bounded by C/m by Chebyshev, so tails in m are uniformly negligible. Sum the right sides by an Euler product. A prime q∈F contributes

    (1−2/(q−1)) + ∑_{j≥1} q^−j = 1−1/(q−1).

The other odd primes of E contribute (1−1/q)^−1. Letting F exhaust E proves the claimed bound. The product is strictly below 1 whenever E is nonempty. If E is empty then |B∩[1,H]|≤1+log₂ H and the limsup is zero. In this degenerate case the empty product is 1 and only the strict limsup statement is asserted.

### Approaching one

Given 0<η<1/10, choose rapidly increasing H_j. Designate all primes in (η H_j,H_j] as allowed prime roots. Require ∑_{p designated} 1/p≤η/100 by making the j-th contribution at most 2^−j η/100, possible by Mertens for the fixed interval ratio. At each such p forbid one pair ±a with least representative >√p. At undesignated primes all chosen roots will miss zero. Start sufficiently large to avoid 2, and require ηH_j>H_(j−1)² so future pairs do not affect earlier choices.

Once earlier pairs are fixed, take H_j so large that the prime number theorem in their fixed progressions leaves at least (1−2η)H_j/log H_j primes in the new interval avoiding every old pair, since the old product of allowed proportions is at least 1−η/10. For each new designated p choose its pair independently uniformly from the eligible pairs. Each candidate is lost with probability at most ∑_{p new} 3/p≤η/10 for large H_1. By averaging fix a choice retaining ≥(1−3η)H_j/log H_j candidates. Keep the survivors and their negatives forever. They form one symmetric admissible family with limsup at least 1−3η. Sending η to zero gives the sharp supremum.
