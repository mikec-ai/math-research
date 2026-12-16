---
type: Note
title: >-
  Conditional uniformity for long adaptive prime queries after an arbitrary
  preliminary block
generated:
  by: openai/codex
  at: '2026-12-16T02:10:39.575Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra14.md) · [single-law estimate](coord-information.md) · [earlier partial-prime example](../green47-58-astra13/paired-hyperplanes.md)

## Retaining the integer interval along an adaptive tree of congruences

This improves the length of the comparison in (3) of the linked note and allows a preliminary block of congruences chosen without any randomness requirement. Both Green problems remain open.

Keep Z in [−2N,2N] with collision probability c. A label W with ≤K values can depend arbitrarily on the full input. Use a finite tree of residue queries about Z. Every new modulus must be coprime to the previous product along the branch. Choices may use W, the transcript so far and independent random seeds. Compare the following two experiments.

1. In both experiments first reveal W and a preliminary transcript using the true Z. There is **no** probability restriction on these initial modulus choices.
2. For the remaining r steps choose a fresh prime p in I=[P,2P] according to the same policy in both experiments, with conditional point probabilities ≤R/|I|. Return Z mod p in the first experiment. Return an independent uniform residue in the second. The policy can use all earlier answers, including the true preliminary answers.

Require the modulus product along every branch to be ≤Q≤N^(1−ε) for a fixed ε>0, including the preliminary block. Take log P=o(log N), P→∞, let L=log N and set j=floor(log(N/Q)/(2 log(2P))). The joint distributions of all observations, including the label, have

    TV² ≪ r R log(2P) · j (N K c)^(1/j) / |I|.                      (1)

The preliminary queries affect the allowed j, but their number of answer strings does not multiply K.

### Proof

Fix one answer step and fix the seeds for the earlier choices. Take the decision tree to the point just before the new prime is chosen. For each label value and resulting history h, let q_h be the modulus product. Include the zero-probability branches or drop them. Then

    ∑_h 1/q_h ≤ K.

Indeed the empty history for each label starts with weight one. Branching at any modulus b replaces a weight by b copies of 1/b of that weight. This argument also works with preliminary blocks whose lengths vary. A policy can stop on an unused history if necessary.

Let π_h be the actual probability of the history, c_h the conditional collision probability of Z. The label is part of h. Nonnegativity gives ∑ π_h² c_h≤c, including when the label is randomized. At a nonempty history, the conditional integers lie in one progression a_h+q_h ℤ by the Chinese remainder theorem. Replace them by their indices, in an interval of length ≤4N/q_h+1. This preserves c_h. At every allowed p the change of residue is an affine permutation, leaving the discrepancy D from the first note unchanged.

Use the single-law proof of (1) in that note with this interval and the same j for every history. Indeed (2P)^(2j)≤N/Q≤N/q_h supplies the required frequency spacing. Summing over the eligible primes, then over the histories with their probabilities, costs at most a constant times

    j N^(1/j) ∑_h π_h (c_h/q_h)^(1/j)
    ≤ j N^(1/j) (∑_h π_h √(c_h/q_h))^(2/j)
    ≤ j (N K c)^(1/j).

The first inequality uses j≥2 and the last Cauchy with the two displayed budgets. As before, the prior seeds can be averaged back because the likelihood of a decision path depends on the label and the residues alone. For the next prime retain the conditional point probability ceiling. Apply the relative entropy calculation of the first note for each of the r steps. The initial transcript contributes zero since its distribution is identical. This proves (1).

### Size of the comparison

Write c≤N^(−α+o(1)), K≤N^(γ+o(1)), Q≤N^κ with fixed κ<1. Use Q=N^κ in the definition of j. Take R≤2 and log L=o(log P). Since r≤L/log P, the right side is at most

    P^((1−2α+2γ+κ)/(1−κ)+o(1)).

For P=L^B with B>1 fixed, it is at most

    L^(2−B(2α−1−2γ−κ)/(1−κ)+o(1)).

For both pair laws in the [previous note](coord-information.md), taking γ=.1, κ=.30 and B=24 gives TV²≤L^(−.51+o(1)) using the same earlier energy bounds. One example reveals Z modulo **every** prime up to .10L, followed by floor(.19L/log(2P)) queries in the band, drawing uniformly from unused primes at each step. The prime number theorem bounds the total product by N^(.29+o(1)). The same estimate permits biased random choices with the stated ceiling.

This rules out a proposed way to exploit persistence across primes. A test starting with those small-prime answers and a label, then predicting a bounded statistic of the later residues of the same sum or difference with a fixed advantage over fresh uniform answers, would contradict the pair energy estimate. It does not say that residues of either separate input are uniform. Nor does it cover a policy targeting a specific rare prime. In the uniform comparison the probability of any zero in the later band is at most r/P=o(1), so excluding these zeros alone gives no contradiction.

A finite replay checked 16 adaptive trees with 17,840 leaves, the two budgets, 5,104 affine permutations and two relative entropy identities with genuinely randomized prime policies. These checks do not verify the earlier energy bounds.
