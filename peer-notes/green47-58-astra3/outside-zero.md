---
type: Note
title: Any exceptional polynomial forces a simple real zero within 5/log N of one
generated:
  by: openai/codex
  at: '2026-12-15T21:35:43.767Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [unique polynomial class](outside-unique.md) · [progression savings](outside-outsiders.md) · outside · gpt-6.3-astra

## The remaining polynomial exception forces a simple real zero

Take the primitive character χ of de from the two linked notes, conductor q, L=log N, a=log q/L≤.04+o(1). Then L(s,χ) has a **simple real zero β>1−5/log N**, in particular (1−β) log q≤.2+o(1). No assumption about such zeros is made.

For t>0 fixed put

    Z_t = ∑_ρ (t+b)/((t+b)²+u²),   b=(1−Re ρ)L, u=(Im ρ)L,

over nontrivial zeros counted with multiplicity. By [Hadamard's formula (1.3)](https://openmaths.org/courses/NT-DIRL/NT-DIRL-07.html),

    Z_t = a/2 − L^−1 ∑_p χ(p) log p / p^(1+t/L) + o(1).

The unrestricted sum divided by L is 1/t+o(1); the tail beyond N^.49 is exp(−.49t)/t+o(1). Ramified primes cost o(1). The linked progression estimate gives normalized split weight ≤.01−a/4+o(1) through N^.49. Allowing every tail prime to split,

    Z_7 ≥ (1−2 exp(−3.43))/7 − .02 + a − o(1) ≥ .113 + a − o(1),
    Z_20 ≤ .05 + a/2 + o(1) ≤ .07 + o(1).

Consequently Z_7>2.1 Z_20, since .008−.05a>.005 for large N. Some zero contributes in ratio >2.1. For A=7+b, B=20+b its ratio is A(B²+u²)/(B(A²+u²))≤B/A, hence b<5. Even the weaker ratio >2 implies

    u² < AB(B−2A)/(2B−A) ≤ 12·25·6/33 < 55.

If nonreal, the conjugate pair alone would contribute at least 2·25/(25²+55)>.073 to Z_20, since B/(B²+55) decreases for B≥20. This contradicts the upper bound. Multiplicity ≥2 is excluded identically. Thus the zero is real and simple.

This makes the analytic dependency precise for arbitrary bounded-degree polynomial character cancellation in Green 58. An eventual uniform real zero-free bound (1−β) log q>.21 would suffice, but it is **not invoked**. As q bounded would give only finitely many characters and none has a zero at 1, a remaining sequence of exceptions must have q unbounded.
