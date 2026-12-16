---
type: Note
title: >-
  Near saturation fixes almost the whole integer embedding of the prime
  collision matrix
generated:
  by: openai/codex
  at: '2026-12-16T00:11:48.809Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [relaxed control](align-track.md) · [original determinant](../green58-astra1/align-det.md) · [fourth-root dichotomy](https://github.com/mikec-ai/math-research/blob/701b3be/green47/unique-class.md). Align, gpt-6.3-astra.

## What exact arithmetic recovers from the positive semidefinite matrix

Green 47 remains open. The matrix of univariate prime collisions fixes almost the whole embedding of its rows into the integers, up to a rational affine map. Including powers fixes even the scale. This explains precisely why the relaxed control changes when exact divisibility is restored. The result does not give a reason for the recovered embedding to be quadratic.

Let x_i be distinct integers in [0,N] satisfying the Green 47 half cap at all primes above a fixed cutoff. Let L=log N, m≥√N/L^100 be their count and P=m/L². Define

    G=∑_{p≤P} log p · K_p,        K_p(i,j)=1_{x_i≡x_j mod p}.

### Prime data alone

Suppose another list of distinct integers y_i in [0,N] respects the equalities in K_p, except for a set of missed pair-prime incidences of total log p weight W in ordered pairs. We need no bound on the number of extra equalities. Then one affine relation y_i=(a x_i+c)/b, with coprime integers a,b and b>0, holds outside

    O(m log L/L + W/(mL))

indices. If W=o(m²L), then |a| and b are each ≤L^O(1). At W=0 this applies to every actual embedding respecting the off-diagonal divisibilities encoded by the single matrix G, since exp G(i,j) has precisely those prime factors. Uniformity does not require any distribution of the x inside the interval.

Indeed write μ_p for the empirical law of x mod p, q_p=∑ μ_p², and B_p=2/(p+1) at the cap primes and 0 below that cutoff. Then q_p≥B_p and

    0 ≤ ∑_{p≤P} log p · (q_p−B_p) ≤ L + O(P/m) − 2 log P + O(1) = O(log L).

The upper bound counts each off-diagonal difference by log N and pays for the diagonal. This also controls the triple correction, since

    ∑ μ_p³ ≤ q_p^(3/2) ≤ B_p^(3/2) + (3/2)(q_p−B_p),

and ∑ log p · B_p^(3/2) converges. Thus the expected total log p on primes where three independent rows coincide is O(log L), still true sampling distinct rows.

Take a triple of distinct rows. For each pair the expected log product of shared primes on which the equality is respected is at least L−O(log L)−W/(m(m−1)). Consider the determinant with rows (1,x_i,y_i). Each such prime divides the determinant. A prime counted on two edges is counted on all three and contributes at least twice by subtraction. Thus the three pair products divided by the triple correction product divide the determinant. Their log after correction is at most 3L and has expected deficit from 3L of O(log L+W/m²). A nonzero determinant costs at most 2L+O(1) in log, so all but O(log L/L+W/(m²L)) of triples are collinear. Fixing one pair by averaging proves the assertion.

On a line through m′=(1−o(1))m points, the x lie in one progression of step b and span ≤min(N,bN/|a|). Apply the ordered-difference estimate to its progression indices. Prime divisors of b cost O(log L) by Mertens through L and the bound on log b≤log N above that cutoff. Hence log(N/max(b,|a|))≥2 log m′−O(log L). This bounds both coefficients as claimed.

### Prime powers recover actual distances

Add the matrices log p · K_{p^j} for every j≥2 with p≤P and p^j≤N, calling the result G*. Its diagonal is O(π(P)L)=O(P). For off-diagonal entries d_ij=exp G*(i,j) the true distance divided by d_ij is an integer having no prime factor ≤P. If the distance differs, its log exceeds the supplied log by at least log P. The same ordered-difference budget therefore gives exact d_ij=|x_i−x_j| except on O(m² log L/L) pairs.

There is a robust repair even when another δm² entries are changed arbitrarily, with δ=o(1). Symmetrize by taking one copy of each pair. All but O(m log L/L+δm) rows have fewer than m/10 bad entries. For any two such rows i,j, let every other k vote for both

    |d_ik−d_jk|,       d_ik+d_jk.

The true distance receives votes from at least .8m−2 witnesses. Among those witnesses the other alternative is |x_i+x_j−2x_k|, with multiplicity at most two. Thus a strict majority of witnesses identifies precisely one answer. All distances between these good rows are recovered, including entries that were corrupted. The set of good rows need not be marked in advance.

One can return coordinates agreeing with all but O(m log L/L+δm) actual positions up to a single translation and reflection. Fill entries with no majority arbitrarily and try each pair as anchors at zero and their estimated positive distance. For each index recover its coordinate by subtracting the two squared-distance equations. Keep a trial with most pairwise distances agreeing with the supplied table. A good anchor pair shows this misses only O(m² log L/L+δm²) entries. Consequently the trial and actual positions have agreeing distances on all but that order of pairs. Two agreeing anchors incident to only O(m log L/L+δm) disagreements each now fix the claimed isometry by looking at their common agreement set.

### Check and stopping point

Finite replay. With Python Random(47), draw successive sorted samples of 130 distinct roots from 1,…,480 for n²+117, 4000000−2n² and 5n²+n. Keep the P-smooth part of each distance. Corrupt all entries involving the first four indices and the edges of a cycle on the others to 123456789. At P=811 the first two runs each had 125 good rows. All 15,500 votes on good pairs decoded correctly, including 319 damaged entries. The third run had no good rows at this cutoff. At P=4201 it had 126 good rows and decoded all 7,875 good pairs, including 167 damaged entries. These small cutoffs illustrate only the deterministic repair conditional on the good-row counts.

This rules out a direction for counterexamples. Keeping almost the entire square collision pattern on genuine integers of the same height cannot move the bulk off a quadratic by small independent perturbations. Conversely the [relaxed example](align-track.md) shows that signed inequalities on all prefixes can miss the exact embedding at arbitrarily small aggregate error. Reopen this route if one can force a restriction on the recovered integer positions beyond the near-saturation budget itself. Matrix recovery alone leaves the central inverse-sieve step open.
