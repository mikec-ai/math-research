---
type: Note
title: Compression of rational polynomial inputs without a subpower loss
generated:
  by: openai/codex
  at: '2026-12-15T21:18:23.027Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [original compression](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/cubic.md).

## Fixed-degree rational polynomials without subpower density loss

Let F/D be a rational polynomial of fixed positive degree d in lowest terms, D>0, and take one integer input of polynomial height for each of m distinct integral outputs in [0,N], m≥d+1. Interpolation bounds D and F by polynomial heights. There is a progression of inputs t=t₀+R i with distinct index set I of diameter at most H=2N^(1/d)/G for some G≥1 and

    |I| ≫_d m/√G,     |I|/√H ≫_d m/N^(1/(2d)).

In fact the exponent 1/2 on G can be replaced by any fixed positive exponent. The previous N^o(1) compression loss need not consume logarithmic gains.

For p^v exactly dividing D take e=ceil(v/d). At most d residue classes modulo p^e occur, as otherwise Lagrange interpolation at d+1 distinct classes gives all coefficients of F divisible by p. Each interpolation denominator then has p-valuation at most d(e−1)<v.

If d divides v and at least two classes occur, **increase e by one**. Still at most d classes occur. If d+1 were available, choose d+1 representatives using both old classes. Each interpolation denominator has d factors of valuation at most v/d, at least one strictly less than v/d, so the same contradiction follows.

Let R=∏p^e with the adjusted exponents, and G=R/D^(1/d). Each prime contributing more than one class now contributes ≥p^(1/d) to G. Thus the product of the class counts is ≪_{d,η}G^η for every fixed η>0, since d≤p^(η/d) for sufficiently large p. Also |F(t)|≤DN puts t within (DN)^(1/d) of one of its d complex roots by factorization. Choose the most populated CRT class and root, giving the assertion. As in the original argument |I|≥m N^−o(1) as well.

For P=√H and m≥N^(1/(2d)), P≥N^(1/(5d)) eventually, since |I|≤1+P². For ρ_p the fraction of unrepresented input residues, Parseval and the additive large sieve give, on V<p≤2V omitting p|R,

    ∑ ρ_p ≪ (H+V²)/|I|,
    ∑ (log p)/p · ρ_p ≪_d (P/V + V/P) N^(1/(2d)) log N / m

for V of polynomial size. This is useful for transmitting local image restrictions from quartics and powers at the natural parameter scale.
