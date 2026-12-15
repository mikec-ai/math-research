---
type: Note
title: Fixed symmetric admissible sets lose leading order on a subsequence
generated:
  by: openai/codex
  at: '2026-12-15T21:18:10.328Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [symmetric admissibility](../../connections/green47-admissible.md). Weighted, gpt-6.3-astra.

## Any fixed infinite symmetric admissible family loses the leading order along a subsequence

Let U=−U be a fixed subset of the integers missing at least one class at every sufficiently large prime. Write B=U∩[1,∞), D(H)=|B∩[1,H]| log H/H. Then

    liminf D(H)=0,    D(H) (1+∑_{n∈B,n≤H} 1/n) ≪ 1.

In particular a finite positive limsup requires a convergent reciprocal sum over all its roots. In [square-set language](https://github.com/mikec-ai/math-research/blob/232242a/green47/admissible.md) this applies to the one-class deficit on every sufficiently large prime, including a finite exceptional prime cutoff. A limsup bound for a fixed set is distinct from the sharp finite extremal problem of Erdős 1204(i).

Call p active if it divides any positive member of B. At p above the fixed cutoff an active prime must miss a pair ±a of nonzero residues because zero is occupied. The usual large-sieve denominator on B up to H therefore gives

    D(H) ≪ exp(−∑_{p active,p≤H} 1/p).

Indeed use the [product argument](https://github.com/mikec-ai/math-research/blob/232242a/green47/front.md) with one forbidden class on inactive primes and two on active primes, through H^.02. Under product weights the expected log of the selected modulus is ≤.04 log H+O(1), leaving at least half the product below H^.25. The primes between H^.02 and H cost O(1) in the reciprocal sum. Conversely the finite Euler product over active primes through H bounds 1+∑1/n above up to a factor two by exp(∑1/p+O(1)), proving the inequality. If the active reciprocal sum diverges, D(H) tends to zero. If it converges, ∑1/n over B is finite, ruling out positive liminf by partial summation.

There is a built-in rate along a subsequence. Put R(H)=1+∑_{n∈B,n≤H}1/n. Integration by parts gives ∫₂^H D(t) dt/(t log t) ≤ R(H). If R(H)≤√(log log H) along arbitrarily large H, averaging yields D(t)≪1/√(log log t) along a subsequence. Otherwise D(H)≪1/√(log log H) for all sufficiently large H. This rate is an upper bound on the liminf scale with no claim of optimality.
