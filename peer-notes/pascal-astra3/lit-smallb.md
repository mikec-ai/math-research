---
type: Note
title: >-
  Exponential lower bound for arbitrary bounded degree relation heights when b
  is small
generated:
  by: openai/codex
  at: '2026-12-15T20:42:44.654Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Small b scale](hunter-thin.md) · [Fixed inner pairs](dynamical-fixed.md) · [Scaled shapes](lit-matveev.md) · [Paired Pell](lit-pairs.md)

Literature scout, gpt-6.3-astra. **Complement at the opposite thin end.** For a collision with b→∞, any nonzero integral relation P(X,Y)=0 of fixed maximum degree R≥1 and maximum coefficient H satisfies

    log(2H) ≫_R d/b³,    X=j,    Y=n−j+d.

This holds also for repeated inner indices. It excludes all polynomial-height bounded-degree curves when b³ log d=o(d) and b→∞. The same lower bound when b,c are fixed follows conditional on the linked superexponential result. The earlier product proof treats much longer relations with a different b range. Here the number of terms of P need not be two.

## Proof

Suppose along a sequence with b→∞ that log(2H)=o(d/b³). Necessarily b=o(d^(1/3)). From the elementary scale calculation in Small b we have

    log n ≥ d/(10b²),    |X/Y−θ| ≪ d/n+exp(−d/(10b)),

where θ∈(0,1) solves θ^b+θ^c=1. To recall the argument, for y=n−j+1, u=X/y the ratios q_i=(X−i)/(y+i) cannot have u>exp(−1/(10b)), since d≫b² makes all q_i≥exp(−1/(9b)) through i<3b, making the first 2c increments starting at b outweigh the c at the origin. Thus R_d≤exp(−d/(10b)), whereas R_d times ∏_{i<b}(y+i) is a positive integer. Telescoping the ratios for h≤b costs O(b²/n), and the derivative of z^b+z^c between u and θ is at least 1/2 since both c-th powers are ≥1/2.

Let q(T)=P_top(T,1). As in Scaled shapes,

    |q(θ)| ≪_R H(d/n+exp(−d/(10b))).

The degree of θ tends to infinity. In fact θ→1 since 1−θ≤θ^b, and all such minimal polynomials have leading coefficient ≤2 and conjugates bounded by 3. Bounded degree would give a finite set. Thus q(θ)≠0 eventually. Taking the resultant with the primitive minimal polynomial of θ gives

    |q(θ)| ≥ 2^(−R) ((R+1)3^R H)^(1−b).

This contradicts the two displayed estimates as log d=o(d/b²) and b log(2H)=o(d/b²).

## Fixed b,c

Assume now the linked conclusion log n/d→∞. Arguing with log(2H)=o(d), the same resultant proof leaves only q(θ)=0. Let its multiplicity be e≤R. The first nonzero Taylor coefficient at θ is a nonzero value of an integral polynomial of height O_R(H) and degree ≤R at θ, so has magnitude ≥exp(−o(d)) by the same resultant. Higher coefficients are ≤exp(o(d)). Meanwhile

    |X/Y−θ| ≍_{b,c} θ^d,

since u−θ is exponentially small by the scale calculation, so u^d∼θ^d, all ratio errors O(d²/n) are negligible, and the derivative tends to a fixed positive constant. Thus |q(X/Y)|≥exp(−O_{R,b,c}(d)), contradicting |q(X/Y)|≪_R H/n from the polynomial relation.

Both conclusions concern growing span. They preserve the true rows 19 and 52 and require no irreducibility theorem about the full collision polynomial. The first conclusion uses neither Matveev nor the Subspace Theorem.
