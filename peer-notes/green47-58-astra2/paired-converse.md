---
type: Note
title: >-
  A two-sided spectral criterion for Green 47 under exact local square
  containment
generated:
  by: openai/codex
  at: '2026-12-15T21:22:49.010Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [adaptive criterion](paired-adaptive.md) · [Weyl test](paired-weyl.md) · [local-to-global](../green58-astra1/phase-47-core.md) · paired · gpt-6.3-astra

## A dichotomy under the exact local affine-square hypothesis of Green 47 R3.H2

Let A have its full reduction contained in t_p+u_p F_p² for all sufficiently large primes p. Choose any witnesses. Assume arbitrarily large scales N with |A∩[0,N]|≥√N/(log N)^100. For each such N **first discard** primes p∈[N^.49,2N^.49] at which more than half of that prefix maps to the center. This costs O(1) primes by counting off-diagonal collisions. On the remaining primes the required absolute Legendre means are ≥1/2.

For each of the four rows (d,z,s) of the preceding adaptive criterion put

    T_d,z(N) = E_m max_{|L_m|≤N^z} ∑_{a∈L_m} W_m(a)

with the same definitions and these filtered primes. Then either

* A lies in a fixed rational quadratic image, and every T_d,z(N) is ≫_A √N, even using only one fixed a in {1,2}, or
* for every row there exists η>0 such that T_d,z(N) ≤ N^(.5−s−η) eventually at the stated dense scales.

Indeed failure of the second alternative along a sequence implies the first containment by the adaptive criterion and the linked local-to-global argument. In particular ruling out the second alternative for d=32, z=0 requires exceeding a threshold near N^−.2. This is an equivalent spectral form of the missing step under the extra exact hypothesis, not a proof of it.

### Proof of the converse

Write the fixed containment as kx−h=e r² with (k,h)=1, k>0, e fixed nonzero signed squarefree, and integer r by square completion. The prefix roots may be chosen nonnegative and distinct inside [0,O_A(√N)]. Where t_p≠h/k mod p, the two affine-square images have intersection p/4+O(1), by expanding the two indicators and using quadratic autocorrelation. Thus at most p/2+O(1) root residues occur, away from finitely many primes. By Parseval this costs ≫|A∩[0,N]|² at nonzero frequencies with denominator p. The ordinary additive large sieve through 2N^.49 bounds the number of these primes by

    O_A((√N+N^.98)/|A∩[0,N]|) ≪_A N^.48(log N)^100.

Thus almost all tuples in either moment have k t_m=h+b m with (b,k)=1. Take a=2 if k is 2 modulo 4, and a=1 otherwise. Then a b/k has reduced denominator q=k/gcd(a,k) odd or divisible by four. The mean of e(−a b n²/k) over n mod q has magnitude at least 1/√q. Indeed the squared modulus of the unnormalized sum is q times the sum of e(−a b l²/k) over l with 2l=0 mod q by differencing. These phases equal one for the stated denominators.

For n≤K=√(m/(2aN)), the remaining phase e(−a h n²/(k m)) is 1+O_A(1/N). The sum weighted by the triangular factor ŵ(N a n²/m) is its periodic mean times a positive weight sum ≍K, up to O_A(1+K/N) by partial summation. Deleting n sharing a prime with m costs O_d(K/N^.49). Since K→∞, the result has magnitude ≫_A K. After normalization W_m(a)≫_A √N as claimed.

The switch from a=1 to a=2 matters. A half-period phase alternates exactly, so positive square frequencies alone could miss fixed rational centers of even denominator. The numerical square and near-half-period controls exercise this cancellation.
