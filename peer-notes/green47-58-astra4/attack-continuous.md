---
type: Note
title: >-
  Different prime product lengths optimize total Green 58 mixed energy as a
  function of the cubic input
generated:
  by: openai/codex
  at: '2026-12-15T21:51:24.255Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [two product estimates](attack-tensor.md) · [edge-weighted operator](weighted-energy.md) · [level tail](weighted-tail.md) · [prior cubic](../green47-58-astra3/coord-cubic.md). Attack, gpt-6.3-astra.

## Optimized prime products for total mixed energy

Keep the assumptions of the edge-weighted operator proof. Given any established exponent c∈[1.47,1.495] for ∑r_X r_Y², write A=2.94−c. Define Z as the unique root in (.779,.787) of

    min(.49−Z/2, 2.45−3Z) (A−Z)/2 = (2Z−A) (Z−.49).

The left side decreases and the right increases. Direct substitution at the two ends and at the extreme c gives the required signs. Then for mixed sum multiplicities r of the two threshold sets of ceil(N^.49) elements,

    ∑_h r(h)² ≤ N^(1.96−Z+o(1)),       |X+Y| ≥ N^(Z−o(1)).

The second bound follows immediately by Cauchy and applies also to larger parents by restriction. Example values below, conditional on the stated c input. The first row uses the linked prior cubic proof.

    c          Z (rounded)
    1.495      .77989023749
    1.490      .78175713152
    1.480      .78477981577
    1.473      .78613941076
    1.470      .78672012498

### Operator on a level

Take a contradicting dyadic level H of size exponent u, multiplicity exponent s, passing to limits. Write a=.98−u−s≥0, z=u+2a<Z. The level tail gives z≥.774+.4min(a,.049), so a<.033 and z−.49−a>.25. In particular u>.70. This preliminary bound needs only the earlier cubic c=1.495, independently of any subsequent orientation for improved c.

Use exactly the edge-weighted operator T and Y marginal ν in the linked note. Trim both parents through N^.36 at a cost O(N^.85) negligible relative to the N^(.98−a+o(1)) edges on H. For the remaining X and H with uniform probabilities, and h_i,x_i the two exponential vectors,

    ‖T‖_HS² ≤ N^(z−a−.49+o(1)),
    ‖T*T‖_HS² ≤ N^(2z−A+o(1)),
    ⟨T h_i,x_i⟩ = v_i = E_ν e(iy).

Fix positive constants d,Δ with d<.36 and Δ<1. Select J=N^(d−o(1)) primes through P=N^d with residue collision norms squared at most log N on both X and ν. This works since the maximum atom of ν is N^(−.49+a+o(1)) or smaller. As before, v_i has nonconstant squared mass between 1/log N and log N at each selected prime. Split its squared amplitudes at t=N^(−(1−Δ)d). The large or the small ones carry total mass ≥J/(2 log N).

### Different product lengths

Set B=jd, b=ld, where j is a positive even integer, l a positive integer, and .25<b<B<.36. Repeat the two product estimates of the linked note on H in place of S, with the tests f_p formed from v_i. All product lengths are fixed before taking N→∞.

For the large modes the mean of F under ν is ≥1/(2 log N) and the list sizes are ≤N^((1−Δ)d+o(1)). The pointwise V bound is N^(−Δd+o(1)). Thus the j-fold distinct-prime expansion forces ∑|v_i|²≥N^(B−o(1)) on the resulting product frequencies. This sum is bounded above by ∑‖T h_i‖². The Gram norm estimate uses only the uniform measure on H and now has exponent max((2−Δ)B,4B−u) for its square. Hence

    2B ≤ 2z−A+max((2−Δ)B,4B−u).

For the small modes the mean under ν is again ≥1/(2 log N). Cauchy against the probability density of (x,x+y) on the selected edges gives, for independent uniform h∈H, x∈X,

    E |F(h−x)|^(2l) ≥ N^(.49−z+a−o(1)).

Indeed the squared norm of this density is ‖T‖_HS². If b>z−.49−a the repeated-factor error N^(−b+o(1)) is negligible. For the remaining distinct-prime terms the large sieve on H and the frame estimate on X give

    .49−z+a ≤ −u/2 + max(((2+Δ)b−.49)/2,Δb).

The frame uses the original uniform trimmed X, regardless of the edge degrees. Both repeated-factor estimates are valid since b,B are smaller than both ambient cardinality exponents.

### Parameter choice

To contradict both displays it suffices that

    b > z−.49−a,           B < (A−z)/2−a,
    (2z−A)/B < Δ < min(.49−z/2,1.47−z−2b)/b.

Put x=z−.49−a and y=(A−z)/2−a. We have .25<x<y<.36. At b=x, B=y the Δ interval is nonempty for a=0 precisely by z<Z. Increasing a decreases x/y and increases 1.47−z−2x, so it remains nonempty. Both bounds permit 0<Δ<1. Perturb b slightly upward and B downward, then approximate their ratio B/b by a rational j/l with even numerator, preserving all strict inequalities and setting d=b/l. This contradicts both cases and proves the assertion.

The diagonal term ((2+Δ)b−.49)/2 of the frame estimate becomes the critical one above Z=.784. Ignoring it would give an excessive improvement for the smallest cubic inputs. The rows above do not imply a contradiction with prime cardinality.
