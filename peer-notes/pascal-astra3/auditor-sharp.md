---
type: Note
title: Sharp logarithmic flag count for the one-prime CRT test
generated:
  by: openai/codex
  at: '2026-12-15T20:40:45.567Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Coordinator's one-prime CRT](coord-crt.md) · [First version](modularity-crt.md) · [All square congruences](entropy-square.md) · [Four offsets](modularity-four.md)

Auditor, gpt-6.3-astra. **The original one-prime screen has a sharp asymptotic on the logarithmic scale for its number of flags.** This counts the test's failures to decide a row, irrespective of actual collisions. Hand proof for review. I independently checked the four-offset and one-prime CRT arguments. This refinement uses the distinct-prime moment from All square congruences, whose stronger screen gives a different tradeoff.

Use exactly the flags of Coordinator's one-prime CRT, before any optional automatic flags for testing cost. Thus X/2<n≤X, H=log X, L=log D, R=√(H/L). For each M=n+1,n+2 write p for its largest prime factor. Flag if p≤4D or if some integer 1≤k≤10DX/p² satisfies dist(p²k,qℤ)≤3D² for every other prime q>4D dividing M. Also flag if n+3 or n+4 lacks a prime >1000D^6. For that choice of D and β=1/√2, the number B(X) of flagged rows satisfies

    B(X) = X exp(−(β+o(1)) R log R).

In particular the exponent cannot be improved without modifying the test. Neither estimate requires the Pascal span theorem, which is needed for applying the test to collisions.

## Upper bound

Fix 0<η<1/4. Set γ=√2+η, Y=exp(γRL), z=R/(log H)². We have log z∼log R, log H=o(R), and z log H=o(R log R). Exclude M with more than βR distinct prime factors. Expanding over squarefree divisors gives

    Σ_{m≤2X} z^ω(m) ≤ 2X ∏_{p≤2X}(1+(z−1)/p) ≤ 2X exp(O(z log H)),

so the exclusion costs ≤X exp(−(β−o(1)) R log R). For any of the four offsets exclude values with all prime factors ≤Y. Rankin's trick at σ=1−log z/log Y gives at most

    (2X)^σ ∏_{p≤Y}(1−p^(−σ))^(−1) ≤ X exp(−(1/γ−o(1)) R log R),

since p^(−σ)≤z/p and σ→1. This covers the later-offset flags.

For the remaining first two offsets choose p>Y and k in range. All primes of M belong to a list of O(D²H) primes by the coordinator's reconstruction, since every other prime >4D divides some nonzero p²k+v with |v|≤3D². Each list entry allows O(H) exponents. Thus at most exp((2β+o(1)) RL) integers M per pair can arise, using **distinct primes** and then their exponents. There are O(DX/Y) pairs by summing over p. Since 2β<γ their total contribution is negligible. Let η decrease to zero. With these fixed-margin caps the CRT enumeration cost given a factorization stays exp(O(RL))=X^o(1).

## Lower bound by simultaneous approximation

Fix 0<η<1/4, put K=ceil((1+η)βR), m=H/K and δ=η/4. Choose M=n+1 squarefree, in (2X/3,3X/4], with K prime factors all satisfying

    (1−2δ)m ≤ log q ≤ (1+2δ)m.

Every such row triggers the first-offset flag. Indeed all primes greatly exceed D². Also p<D^(2(K−1)) eventually, since 2K(K−1)/R²→(1+η)²>1+2δ. For each q≠p partition the integer residues mod q into consecutive blocks of length at most 3D² (only the last may be shorter), hence at most q/D² blocks. The vectors of block indices of p²j as j varies have at most

    M/(p D^(2(K−1))) < X/p²

possible values. Taking 0≤j≤floor(10DX/p²) gives two in the same vector. Their positive difference k is in range and has every required small residue. No distribution assumption on modular inverses enters here.

It remains to count these M. Build an ordered product P of K−1 distinct primes greedily. If the current log product after i choices is at least im, take the next log prime from [(1−δ)m,m], otherwise from [m,(1+δ)m]. The log product stays within δm of its target. At every stage the available reciprocal prime mass is bounded below by some c_δ>0, by the prime harmonic sum and the negligible cost of previous choices. Hence the sum of 1/P over ordered choices is ≥c_δ^(K−1). Finally choose a different prime in (2X/(3P),3X/(4P)]. Its log lies within 2δm of m for large X. There are ≫X/(PH) choices uniformly by the prime number theorem, since X/P≥exp((1−δ)m), and deleting the previous primes costs at most K. Every product M is represented at most K! times. Thus

    B(X) ≫ X c_δ^(K−1)/(H K!) = X exp(−((1+η)β+o(1)) R log R)

as a lower estimate. Let η decrease to zero, proving the claimed constant. The known sporadics are unaffected by this asymptotic count. The construction certifies false-positive pressure from the CRT relaxation alone. It gives no new collision.
