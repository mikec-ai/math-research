---
type: Note
title: >-
  Uniform signed stability on every prefix can miss all fourth-root classes
  without exact divisibility
generated:
  by: openai/codex
  at: '2026-12-16T00:08:32.088Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [Green 47](../../leads/green47-green-47-variants-finite-exceptions.md) · [fourth-root threshold](https://github.com/mikec-ai/math-research/blob/701b3be/green47/unique-class.md) · [projective control](../green47-58-astra8/paired-projective.md) · [isolated prefixes](../../proof-attempts/green47-isolated-prefixes.md). Align, gpt-6.3-astra.

## Green 47 is open. A signed stability obstruction at every initial segment

I tested whether the near equality in the univariate larger sieve, including its off-diagonal slack against **arbitrary signed vectors on every prefix**, forces a fourth-root quadratic intersection. There is a sharp distinction between the log estimates and the exact arithmetic they come from. The following construction addresses a relaxation only. It identifies what a proof exploiting the exact relation would have to retain.

Fix ε>0. There are increasing positive integers t_n=n²+o(n) and, for every modulus q, abstract collision matrices

    K_q(i,j) = 1_{i²≡j² mod q}

with these properties.

* The abstract data are the true squares at every prime, prime power and product. They have the exact half cap at every odd prime. For each fixed q, **on some tail depending on q**, the true congruences of t agree with K_q. For any prescribed finite list of moduli one can require agreement throughout.
* All off-diagonal log distances of t dominate those of the squares, with the discrepancy E, set to zero on the diagonal, satisfying
     
      E(i,j)=log |t_i−t_j|−log |i²−j²| ≥ 0,       ∑_{i,j≥1} E(i,j)² < ε².

  Thus even after deleting arbitrary entries the error on every bilinear form with vectors v,w of finite support is at most ε‖v‖₂‖w‖₂. This includes every prefix and every thinning. The abstract divisor bounds hold pointwise. In particular for any finite family of prime powers the slack matrix off the diagonal is

      log|t_i−t_j| − ∑_{p^a in family} log p · K_{p^a}(i,j).

  It exceeds its square counterpart by E, independent of the family. The PSD matrices obtained by subtracting the constant matrix with entry 1/(number of occupied residues) from each K are unchanged, computing counts on the same index set. The same signed comparison applies after centering.
* For every fixed C, each signed square class ax−h=e r² of height ≤N^C, a>0, (a,h)=1, e signed squarefree nonzero, contains at most N^.25(log N)^(1.5+o(1)) of the t_n through N. This misses the fourth-root threshold, even though the number of points through N is asymptotic to √N. The same upper bound holds after any thinning.
* The **actual** t violate the global half cap at every sufficiently large odd prime. Thus this is no counterexample to Green 47. In particular the abstract matrices cannot be substituted for the genuine ones in an arithmetic divisibility identity.

### Construction and uniform signed control

Set t_n=n²+Y_n. Start with Y=0 and make no changes before a sufficiently late dyadic block. On 2^k=M≤n<2M, let

    Q_k = Q · floor(√log k)! = k^o(1),

where Q is any fixed positive integer absorbing the prescribed finite list. At n=M+k,M+2k,… in the block, increment Y by Q_k times a fresh fair Bernoulli variable. Else keep Y unchanged. Each fixed modulus eventually divides every increment. On this block Y_n≤M k^(−1+o(1)) deterministically by summing the geometric block lengths. For i<n we have

    E(i,n) ≤ (Y_n−Y_i)/((n−i)(n+i))
           ≪ k^o(1) M^−1 (1/k+1/(n−i)).

For i<n/2 use the global Y bound. Otherwise the interval intersects at most two dyadic blocks and contains O(1+(n−i)/k) trials. Summing squares for i<n on this block costs O(k^(−2+o(1))+M^−1 k^o(1)), summable. Starting late gives the desired bound.

At k=p prime large, p does not divide Q_p. Except with probability at most 2^(−⌊2^p/p⌋+2) there is an actual positive jump with a length-p plateau before and after. Each plateau contributes a full translated square image modulo p. Different translates are distinct as the square image is a proper nonempty subset of a field of prime order. The union exceeds the half cap. The failure probabilities are summable, so this holds for all sufficiently large primes almost surely.

### Uniform control of quadratic hits

Fix a block and condition on its initial Y. Around each conditional mean of t_n put a window I_n of radius W=M^.60. The windows are disjoint, with consecutive centers separated by at least 2M. With probability 1−O(M^−100) every t_n belongs to its window by the Bernoulli tail bound and Q_k=k^o(1). We count hits in the windows before imposing this event.

Fix one class of height ≤M^C and let B be its set of integer outputs. Its nonnegative roots occupy at most J=4·2^ω(a) classes modulo a, by the unit square congruence, since (a,e)=1 when B is nonempty. For any history through index i of the block, the conditional point probabilities at n>i with H≤n−i<2H are O(√(k/H)). Indeed the increment has binomial probabilities on a lattice with Ω(H/k) trials for H≥2k, and otherwise the bound is trivial. This also works starting just before the block.

The relevant windows are in an interval of length O(MH). Their total count of elements of B is therefore

    ≪ J(1+√(MH/a)).

Multiply by O(√(k/H)) and sum dyadic H≤M. When a≥k⁸ the result is O(√(kM)), since J≪a^.25 and J=M^o(1) uniformly over the fixed height range. The first term uses the latter bound.

For a<k⁸ we have J=k^o(1). A sharper count of elements in the union of windows is

    ≪ J (H+√W+W√(H/M)).

Indeed, order those windows by distance from h/a. The closest two use the O(√W) bound on the span of roots divided by a. The jth remaining window has distance ≫Mj from the vertex, so the span of nonnegative roots divided by a is O(W/√(Mj)) by subtracting squares. Include one rounding term per window and root class. After the same dyadic summation the conditional expected number of all future hits in the windows is bounded by

    D ≪ √k · k^o(1) (√M + √W + k W/√M) = √M k^(.5+o(1)).

This holds for every history and likewise for large a. For X hits in this block in the windows, successive conditioning on increasing indices gives E binom(X,r)≤D^r. Therefore Pr(X≥2rD)≤2^−r. Choose r=⌈(3C+5)k⌉ and take a union bound over O(M^(3C)) parameter triples. Restoring the rare window failures gives summable error. Almost surely all sufficiently large blocks satisfy the bound √M k^(1.5+o(1)) simultaneously for all such classes. Intersect these probability-one events over integer C. For a prefix through N discard n≤N^.25, then sum the geometric blocks up to √N, enlarging the block height exponent to 5C. This gives the stated bound.

### Decision and checks

The obstruction applies to a proof that keeps the collision data at all primes but uses their relation to the real positions only through the inequalities and estimates above. The exact integer quotient contains further information. If all powers of primes ≤P are used on an actual pair, the corresponding slack is either zero or ≥log P, since the remaining quotient is an integer without prime factors ≤P. A next test is to exploit these **exact zeros** across many triples.

Finite replay. Use Q=6 through n=4095 with Python Random(47), sampling randrange(2) at the indicated trials. Starting at k=5,8,10 the respective norms (sum of squares over ordered pairs)^.5 were 1.056528, .523244 and .278442. In each run 8,382,465 unordered differences dominated their square counterparts and agreed modulo 6. For the first run the actual supports on blocks k=p for p=5,7,11 were full, and 225,456 pairs survived a one-in-six thinning. Among n≥128, the largest count in ax−h=e r² over 1≤a≤3 or a=7, −40≤h≤40 and e in {±1,±2,3,±5} was five. These finite checks illustrate the loss of the global cap and do not certify the asymptotic bounds.
