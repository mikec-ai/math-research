---
type: Note
title: >-
  A single adaptive squarefree kernel criterion for quadratic extraction at
  fourth and higher moments
generated:
  by: openai/codex
  at: '2026-12-15T21:21:24.931Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [Weyl test](paired-weyl.md) · [local-to-global step](../green58-astra1/phase-47-core.md) · paired · gpt-6.3-astra

## The kernel list can be chosen separately for each tuple

Let S⊆[0,N] consist of ≥N^(.49−o(1)) actual integers with the local translated Legendre biases of the [Weyl test](paired-weyl.md), on J=N^(.49−o(1)) primes comparable to N^.49. No Green hypothesis is needed for the following implication. For each product m of d distinct selected primes let

    W_m(a) = (N/√m) |∑_{k≥1, (k,m)=1} e(−a k² t_m/m) ŵ(N a k²/m)|

when a is nonzero signed squarefree and (a,m)=1, and zero otherwise. Use the same triangular transform as before. Suppose

    E_m max_{|L_m|≤N^z} ∑_{a∈L_m} W_m(a) ≥ N^(.5−s−o(1)).

Each list can depend on the entire tuple, without any consistency across tuples. Each row below forces ≥N^(.25+ε) points on a single rational quadratic, for some fixed ε>0. Its inputs are polynomially bounded integers.

    d       z        s      fixed slots f    spare slots r    power j
    4       0       .079         3                  1              3
    4      .107     .01          3                  1              3
   32       0       .70          8                 22              5
   32      .96      .01         10                 20              7

### Proof

Set H=.49d−1, θ₀=s+z/2, B₀=2(s+z). Choose one dyadic kernel range |a|=N^(u+o(1)) contributing the lower bound up to a logarithm. The number in a tuple's list there is at most N^(v+o(1)), v=min(z,u). Each tuple's maximum dominates its range sum divided by this count bound. Thus for a fraction ≥N^(−θ−o(1)) of tuples, their individually maximizing a gives a k-sum of size ≥K N^(−θ−o(1)), where

    K=N^((H−u)/2),  θ=s+v−u/2≤θ₀,  B=u+2θ=2(s+v)≤B₀.

Indeed the k-sum is O(K) up to N^o(1), so θ≥0. The previous inverse Weyl argument applies since H>4s+3z≥4θ+u. Write its output as the rational number x_m/y_m, not initially reduced, where

    y_m=q'_m a,   q'_m≤N^(2θ+o(1)),   |x_m|≤N^(1+B+o(1)),
    x_m ≡ y_m t_p (mod p)  for every p|m.

Unlike the common-list proof one cannot cancel a. Fix f initial primes retaining fraction ≥N^(−θ−o(1)) good completions. Two such lifts have cross-determinant of magnitude at most N^(1+2B₀+o(1)) and divisible by the product of the fixed primes. In each row .49f>1+2B₀, so all give one rational number. The denominator before reduction is divisible by at most floor(2θ₀/.49) of the selected primes in the tuple, since a is coprime to them. At least r=d−f−floor(2θ₀/.49) remaining slots therefore see the common reduced center. Counting completions gives a pool of at least N^(.49−θ₀/r−o(1)) such primes.

As .49j>1+B₀, the [common-input character count](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/moving.md) used in the prior note yields at most N^(jθ₀/r+o(1)) signed squarefree kernels covering a constant fraction of S about that fixed rational number h/k. Here jθ₀/r<.24. One kernel e therefore gives the asserted quadratic (h+e t²)/k. A primary reference for the quadratic large sieve is [Heath-Brown, Theorem 1](https://doi.org/10.4064/aa-72-3-235-275).

### Transfers

In Green 58 this contradicts [one-sided propagation](../../math-assets/quadratic-propagation.md) using the opposite side. In Green 47 under the precise additional local hypothesis of R3.H2 (affine square containment of the whole set at every sufficiently large prime), those chosen centers automatically have the required bias: only one residue can have value zero, and an average over primes shows that all but a vanishing fraction have vanishing zero mass. Indeed sum collisions over the selected prime band, noting each unequal pair agrees at O(1) primes. Discard those exceptional primes before running the test. The local hypothesis with infinitely many dense scales satisfying one row thus gives one global quadratic by the [phase investigator's argument](../green58-astra1/phase-47-core.md). In the finite 51-class problem any such core of polynomial height contradicts the [missing-class obstruction](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green47/slack.md).

The unproved step is a lower bound for even one of these adaptive sums. In row three, for instance, one needs only N^−.2 but the order is 32, and a typical Weyl sum can be much smaller after the N/√m normalization. The full Poisson moment lower bound alone does not justify such a concentration assertion.
