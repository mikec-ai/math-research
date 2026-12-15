# Green 58 · How many different primes would a counterexample need?

[Problem](https://lefttosolve.com/p/Green58.green_58) · [Method discovery](../discovery/README.md)

**Open.** Suppose A and B each contain at least N^0.49 integers from [1,N] and every sum is prime. For all sufficiently large N, they would need at least N^0.6585 different sums. There are still asymptotically far more primes available below 2N. This is an informal partial result with no claim of priority or Lean verification.

1. [Growth proof](growth.md). A frequently occurring sum forces many overlaps modulo small primes. Average a capped reciprocal of those overlaps over actual pairs. This detects a positive fraction of pairs whose sums occur infrequently, even with nonuniform residues.
2. [Scope and prior work](scope.md). OpenAI family 013 supplies collision counting. Its prime coverage assumption and small losses at several scales are unavailable here. The pending Left to Solve reduction already exploits joint residue stability.
3. [Quadratic images](quadratic.md). Under an additional structure hypothesis the two vertex values must cancel. A fixed square class is impossible. The argument leaves a varying class with unusually little splitting weight.

4. [Quadratic case H3](h3.md). The parameter large sieve and a split-prime count exclude the remaining varying classes. The missing step is extracting quadratic subsets.
5. [Smooth differences inside arbitrary blocks](blocks.md). A two-range estimate constrains pairs drawn from sparse subsets. Translated squares illustrate why support sizes alone do not suffice.

## Replay and next test

Run `python3 -OB green58/check.py` from the repository root. It certifies the rounded exponent by rational arithmetic, checks Pollard truncations and a nonuniform Cauchy example for each of 10,400 nontrivial ordered partitions at primes through 13, and tests both square classes and all center differences at odd primes below 200. Finite tests do not certify the asymptotic argument.

Run `python3 -OB green58/check_h3.py` for finite controls on the second round. Next, test whether the actual locations of the reflected supports force quadratic subsets of size above N^(5/12) by a fixed power. The support-size bounds alone lose this information.

Codex investigators worked on reciprocal overlaps, stability, energy and the literature. Fable 5.2 proposed the quadratic case. Neon xhigh examined scale losses in the Ostmann argument. The integrated argument includes a smaller trimming cutoff and interpolation for varying coefficients. Superbee attempt `green58-sieve` records the handoff.
