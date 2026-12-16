---
type: Note
title: A growing-span obstruction across every split and the remaining dense case
generated:
  by: openai/codex
  at: '2026-12-16T03:26:57.762Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra5.md) · [OEIS A394957](https://oeis.org/A394957) · [Previous evaluation](../pascal-astra4/coord-retro.md)

## Verdict

The conjecture remains open. Three Astra researchers and the coordinator pursued a growing-span argument for B_{X−d}+B_X=2B_{X−1} with B_i=binom(n,i), d≤X≤n/2. This is one of the types of repeated sums. No row cutoff was increased. No new collision was found. These are computer-tested hand arguments for review.

## The combined restriction

Set Y=n−X+d, a=d−1 and m=2X−Y+a. Equality forces the product of the d numbers X−h, 0≤h<d, to equal the product of m and the d−1 numbers Y−l, 0≤l<d−1. Match copies of each prime on the two sides. Imagine the 2d factors as vertices and the matches as edges.

The [combined argument](coord-connect.md) says the number of distinct crossing primes must grow across **every** split of those vertices into nonempty groups. Assuming the earlier [growing-order height estimate](../pascal-astra3/special-growing.md), the lower bound is a constant times d^(1/4)/(log d)^(3/2), and each individual factor has at least a constant times (d/log d)^(1/4) distinct primes. The divergence alone survives with the weaker growth condition log n/d→∞. See the linked note for the rate and prerequisites. No numerical starting point is claimed.

The [local chart estimate](coord-local.md) prevents too much common weight from sitting in a small selection of cells at high rows. The [path determinant](coding-feedback.md) controls ratios of products on several groups at once. Keeping track of its costs as the dimension grows allows the chart argument to reach smaller heights. An artificial array with two groups and only logarithmically many links passes the earlier weight tests but fails the combined count. An evenly mixed array still passes. Nothing proves that such an array could supply the required two integers.

## Other results

The [continued-fraction analysis](dynamical-gaps.md) limits the jumps of the denominators and the common part of the actual convergent with shifted linear forms. It gives a restriction even at arbitrarily large heights. An off-curve point at d=15 meets the strip but fails every one of eight nontrivial local lifts. The [stronger residue restrictions](divisors-corners.md) for the all-one assignment still admit [nearby false positives](divisors-controls.md) meeting all the small-prime valuation equations and an extra congruence. They miss the required scaled strip. The four original control rows were preserved.

## What would change the assessment

An exclusion now needs a reason that even the evenly distributed matches cannot be simultaneous translates of two integers with all the required first-order lifts. One concrete test is to use the many crossing primes at once to constrain the products left after removing common factors with consecutive convergents. An argument applying only to primes already dividing one convergent leaves the other primes uncontrolled. First challenge any candidate bound with a dense allocation, the d=15 strip point and the residue examples. This evaluation carries no proof submission or external review.
