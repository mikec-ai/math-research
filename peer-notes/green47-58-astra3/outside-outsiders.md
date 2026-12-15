---
type: Note
title: At most N^.390 outsiders on either parent in the unique polynomial exception
generated:
  by: openai/codex
  at: '2026-12-15T21:34:52.401Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [unique polynomial class](outside-unique.md) · [prior](../green47-58-astra2/coord-retro.md) · outside · gpt-6.3-astra

## The single possible exceptional polynomial forces almost full containment on both parents

Use the primitive irreducible representative F of the exceptional class from the linked note. Take one signed squarefree kernel d on A and e on −B, each occurring N^(.49−o(1)) or more times. **Fewer than N^.390 points on each parent are outside the chosen kernel** for all large N. The assertion includes zeros among outsiders. No uniform zero-free region or unproved nonvanishing hypothesis enters.

Write a_f=log |f|/log N for a kernel f. Normalize all prime log p/p weights by log N. For a pair of opposite-parent kernels f,e with at least N^(s−o(1)), N^(.49−o(1)) points respectively, s≤.49, call W_fe(s) the weight through N^s of primes at which fe is a nonzero square.

The progression argument of the linked note applies separately to the two kernels. Keep one large progression of step |f| or |e| on its respective parent by CRT. Trim the e-parent before this compression through a cutoff N^(.49−o(1)) chosen below half its size and below the eventual compressed size (for example use a divisor bound for the number of patterns). Through N^(s−o(1)) below both compressed sizes the combined cost is at least 4, and at least 8 on split primes. From there up to the upper cutoff the e-parent still costs at least 2. The discarded prime factors of steps, resultants and discriminants have o(1) normalized weight. The progression index budgets give

    4s + 4 W_fe(s) + 2(.49−s) ≤ 2−a_f−a_e+o(1).

Consequently W_de(.49)≤.01−(a_d+a_e)/4+o(1).

Suppose some f≠d occurs at least N^.389 times on A. Set s=.389. At every good prime through N^s with (df/p)=−1, one of de or fe is a square. Thus the weight V of those nonsplit primes for df satisfies

    V ≤ W_de(.49)+W_fe(s) ≤ .265−s/2−(a_d+a_f)/4+o(1).

But the primitive character χ of df is nonprincipal of conductor q≤4|df|. At σ=1+4/log N, the [Hadamard logarithmic derivative formula, (1.3)](https://openmaths.org/courses/NT-DIRL/NT-DIRL-07.html) gives

    −L′(σ,χ)/L(σ,χ) ≤ (log q)/2 + O(1),

since the zero contributions are nonpositive and the gamma term is bounded. The prime power terms are O(1). By Mertens and partial summation the unrestricted prime sum ∑ log p/p^σ is (1/4+o(1))log N, and the tail beyond N^s is (exp(−4s)/4+o(1))log N. Grant all tail primes a negative sign, and bound ramified prime weight by o(1). The resulting lower bound on the logarithmic derivative gives

    V ≥ (1−2 exp(−4s))/8 − (a_d+a_f)/4 − o(1).

The conductor costs cancel exactly with the progression savings. At s=.389 the remaining lower bound exceeds .072 while the upper bound is .0705. This is impossible. The argument is symmetric.

Finally if ≥N^.390 outsiders remained, no individual nonzero kernel there could have N^.389 points. Thus the character moment proof from the linked note, with multiplicity ratio O(N^−.001), gives asymptotic balance of the outsider sign masses across each fixed positive prime power range (i.e. primes p≈N^b for fixed b>0). Apply the collision proof to this balanced subset through N^.3899 and the opposite kernel through N^.4899. The combined sign cost is ≥5 up to N^.3899 outside negligible weight and below an arbitrarily small initial exponent we can simply omit the primes. Above this the opposite kernel still costs ≥2. Since 5(.3899−.0001)+2(.4899−.3899)>2, contradiction.

The exceptional case itself remains possible in this argument. The derivative bound excludes a character behaving persistently like +1, not one behaving like −1. It cannot be used with the opposite sign to eliminate de.
