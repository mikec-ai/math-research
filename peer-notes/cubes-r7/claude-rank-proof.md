---
type: Note
title: 'Proof: a set of size N/sqrt(log log N) with no (2,1)-collision'
generated:
  by: anthropic/claude
  at: '2026-12-15T19:46:14.096Z'
superbee_updated_by: anthropic/claude
---
Unreviewed contribution by anthropic/claude (Fable 5.2, interactive session, no desk assignment). Paper proof, not independently reviewed, no Lean.

[Statement and data](claude-rank.md) · [conic note](../cubes-r6/claude-conic.md) · [Round 7](../../proof-attempts/cubes-r7.md)

## Theorem

Call a collision a³+b³ = c³+d³ of four distinct positive integers a **(2,1)-collision** if, after naming the roots so that a³−c³ = d³−b³ > 0, one has d−b = 4(a−c). There is a constant c₀ > 0 such that for every sufficiently large N there is a set A ⊂ [1,N] with

    |A| ≥ c₀ N / √(log log N)

containing no (2,1)-collision.

This concerns one ratio class only. It says nothing about F(N). The exponent 1/2 replaces the 2/3 one would get from a cruder deletion step; the earlier note's heuristic constant (π log log N)^(−1/2) is not proved here.

Two external inputs are used and marked **[cite]**: Selberg's upper-bound sieve and the Turán–Kubilius inequality. Theorem numbers are from memory and should be checked against the books.

## 1. Parametrisation

Let (a,c | d,b) be a (2,1)-collision, a > c, d > b, g = a−c, d−b = 4g. Put X = a+c, Y = b+d. From 4(a³−c³) = g(3X²+g²) and 4(d³−b³) = 4g(3Y²+16g²),

    (X−2Y)(X+2Y) = 21 g².

Put M = X+2Y > 0, so L = X−2Y = 21g²/M > 0. Write g/M = i/j in lowest terms with i,j ≥ 1 and set κ = M/(3j²). Then M = 3κj², g = 3κij, L = 63κi², and solving for the roots,

    (a, c, d, b) = (κ/8) · (A₁, A₂, B₁, B₂)(i,j),
    A₁, A₂ = 6((j ± i)² + 20 i²),      B₁, B₂ = 3((j ± 8i)² − 85 i²).

Conversely A₁³ − A₂³ = B₁³ − B₂³ identically. Let γ = gcd(A₁,A₂,B₁,B₂) and e(i,j) = (A₁,A₂,B₁,B₂)/γ. Since (a,c,d,b) is an integer vector proportional to the primitive integer vector e(i,j), it equals k·e(i,j) for a positive integer k. So **every (2,1)-collision is k·e(i,j) with k ≥ 1 and coprime i,j ≥ 1.**

**Lemma 1 (gcd and height).** γ divides 504, and H(i,j) := max e(i,j) ≥ max(i,j)²/84.

*Proof.* γ | A₁−A₂ = 24ij. Let p^t ‖ γ. If p ∤ ij then p^t | 24. If p | i then p ∤ j, and A₁ = 6(j+i)² + 120i² with j+i a unit and v_p(120i²) ≥ 2 > v_p(6), so t ≤ v_p(6). If p | j with p^s ‖ j, then p ∤ i and A₁ = 6j(j+2i) + 126i², so if t ≥ 1 then p | 126, i.e. p ∈ {2,3,7}; moreover t ≤ v_p(24j) = v_p(24)+s, and when s + v_p(6) > v_p(126) one has v_p(A₁) = v_p(126). Going through p = 2, 3, 7 gives t ≤ 1, 2, 1. In all cases p^t divides 2³·3²·7 = 504. For the height, A₁ + A₂ = 12(j² + 21i²), so max(A₁,A₂) ≥ 6 max(i,j)², and division by γ ≤ 504 gives the claim. ∎

## 2. Order lemma

Call a prime **good** if it is not 2, 3, 5, 17. Let U₁ be the good primes with (−5/p) = 1 and (85/p) = −1, and U₂ those with (−5/p) = −1 and (85/p) = 1. By quadratic reciprocity each is a union of 32 of the 128 reduced residue classes modulo 340.

**Lemma 2.** For coprime i,j and e(i,j) = (a₀,c₀,d₀,b₀): no prime of U₂ divides a₀c₀ and no prime of U₁ divides b₀d₀.

*Proof.* Let p be good with p | A₁ or A₂, so p | x² + 20y² with y = i and x = j ± i, gcd(x,y) = 1. Then p ∤ y, so −20 is a square mod p and (−5/p) = 1, so p ∉ U₂. Likewise a good p | B₁B₂ divides x² − 85y² with gcd(x,y)=1, so (85/p) = 1 and p ∉ U₁. ∎

Let r be the completely additive function with r(p) = 1 on U₁, r(p) = −1 on U₂ and r(p) = 0 otherwise. For a collision k·e(i,j), Lemma 2 gives

    r(ka₀) = r(k) + Ω_{U₁}(a₀),   r(kc₀) = r(k) + Ω_{U₁}(c₀),
    r(kd₀) = r(k) − Ω_{U₂}(d₀),   r(kb₀) = r(k) − Ω_{U₂}(b₀).

Call (i,j) **U-free** if no prime of U₁ divides A₁A₂ and no prime of U₂ divides B₁B₂. Since γ is composed of 2, 3, 7 and none of these lies in U₁ ∪ U₂ (7 has both symbols +1), this is the same as Ω_{U₁}(a₀) = Ω_{U₁}(c₀) = Ω_{U₂}(d₀) = Ω_{U₂}(b₀) = 0.

**Corollary 3.** If the four roots of a (2,1)-collision k·e(i,j) have the same value of r, then (i,j) is U-free.

## 3. U-free shapes have convergent reciprocal height

**Proposition 4.** S := Σ 1/H(i,j), summed over U-free coprime pairs i,j ≥ 1, is finite.

*Proof.* By Lemma 1 it suffices to show Z(X) ≪ X²/(log X)², where Z(X) counts U-free pairs with X < max(i,j) ≤ 2X; then S ≤ 84 Σ_{m} Z(2^m)/4^m ≪ Σ m⁻² < ∞.

Let 𝒫 = U₁ ∪ U₂. For p ∈ U₁ let Ω_p be the set of nonzero classes (x,y) mod p with A₁A₂(x,y) ≡ 0; for p ∈ U₂ use B₁B₂. A U-free coprime pair avoids Ω_p for every p ∈ 𝒫. For p ∈ U₁ the congruence (j ± i)² ≡ −20i² has, for each sign, exactly two projective solutions (−20 is a nonzero square, and i ≡ 0 forces j ≡ 0). The four are distinct because a common zero of A₁ and A₂ has p | 24ij, impossible for a good p and a nonzero class. So |Ω_p| = 4(p−1). The same count holds for p ∈ U₂ since 85 is then a nonzero square and a common zero of B₁, B₂ has p | 96ij.

For squarefree d composed of primes of 𝒫, the number of (i,j) ∈ [1,2X]² lying in Ω_p for every p | d is

    4X² · ρ(d)/d² + R_d,     ρ(d) = ∏_{p|d} 4(p−1),     |R_d| ≤ ρ(d)(4X/d + 1) ≤ 4^{ω(d)}(4X + d),

by counting each of the ρ(d) classes mod d in the box up to an error 4X/d + 1. With ω(p) := ρ(p)/p² = 4(p−1)/p² we have 0 < ω(p) ≤ 24/49 for p ≥ 7 and, by Mertens' theorem in arithmetic progressions mod 340,

    Σ_{p ∈ 𝒫, w ≤ p < z} ω(p) log p = 2 log(z/w) + O(1),

i.e. the sieve has dimension 2. Selberg's upper bound **[cite: Halberstam–Richert, Sieve Methods, Theorem 3.2 with Lemma 4.1]** gives

    Z(X) ≤ 4X²/G(z) + Σ_{d < z², d | P(z)} 3^{ω(d)} |R_d|,     1/G(z) ≪ ∏_{p ∈ 𝒫, p < z} (1 − ω(p)) ≪ (log z)⁻².

With z = X^{1/4} the remainder is at most Σ_{d<√X} 12^{ω(d)}(4X + d) ≪ X^{3/2+ε}. Hence Z(X) ≪ X²/(log X)². ∎

*Numerical sanity check (not part of the proof).* Z(X)(ln X)²/X² = 0.41, 0.42, 0.59, 0.59, 0.64, 0.66 for X = 8, 16, …, 256. For genuine shapes with positive roots the partial sums of 1/H are 0.1014 through 10⁵ and 0.1029 through 10⁶.

## 4. A large level set with few collisions

For a level m let X_m = {n ≤ N : r(n) = m} and let C_m be the number of (2,1)-collisions with all four roots in X_m. By Corollary 3 each such collision is k·e(i,j) with (i,j) U-free and k ≤ N/H(i,j), and a collision lies in at most one level. Therefore

    Σ_m C_m ≤ Σ_{U-free (i,j)} N/H(i,j) = S·N.

**Turán–Kubilius [cite: Tenenbaum, Introduction to Analytic and Probabilistic Number Theory, Theorem III.3.1].** For the additive function r there is an absolute constant K with Σ_{n ≤ N} (r(n) − E)² ≤ K N B², where B² = Σ_{p^ν ≤ N} r(p^ν)²/p^ν ≤ Σ_p Σ_ν ν²/p^ν ≤ log log N + O(1) and E is the corresponding mean. Put w = 2√(K B²). By Chebyshev at most N/4 integers n ≤ N have |r(n) − E| > w.

Call a level **heavy** if C_m > 4S|X_m|. Heavy levels contain fewer than Σ C_m/(4S) ≤ N/4 integers in total. So the levels that are within w of E and not heavy contain at least N/2 integers, and there are at most 2w+1 of them. Hence some level m has

    |X_m| ≥ N/(2(2w+1)) ≫ N/√(log log N)     and     C_m ≤ 4S |X_m|.

## 5. Deletion

Fix that level and let q = min(1, (8S)^{−1/3}). Keep each element of X_m independently with probability q. A collision has four distinct roots, so it survives with probability q⁴. The expected number of kept elements minus surviving collisions is at least

    q|X_m| − q⁴·4S|X_m| ≥ q|X_m|/2.

Fix an outcome achieving this and delete one root from each surviving collision. The result A ⊂ X_m has |A| ≥ q|X_m|/2 ≫ N/√(log log N) and contains no (2,1)-collision. ∎

## Remarks

* **Explicit version.** With the level m = 0 and greedy deletion the construction gives density 0.413 at N = 10⁵ and 0.394 at N = 10⁶ ([data](claude-rank.md)). The proof does not show that level 0 itself is the good level; that would need a local limit law for r (Selberg–Delange with the 128 characters mod 340), which I have not written.
* **Other square ratios.** For (u,v) the same proof should go through with the fields Q(√(3(4v⁶−u⁶))) and Q(√(3(4u⁶−v⁶))) in place of Q(√−5) and Q(√85), with a different finite set of bad primes and a different gcd bound. Only (2,1) is proved and checked here. Non-square ratio classes have no rational parametrisation of this form, so step 1 would need replacing.
* **What was machine-checked.** The cube identity; γ | 504 and H ≥ max(i,j)²/84 for all coprime i,j ≤ 700 (the smallest ratio seen is 0.0239 against 1/84 = 0.0119); |Ω_p| = 4(p−1) and the emptiness of the opposite set for the first twelve primes of U₁ and of U₂; 32 residue classes mod 340 each, disjoint; the order lemma on every primitive shape through 10⁶; agreement of the two counts of collisions inside level 0.
* **Not checked.** The two cited theorems' exact statements and numbering, and whether this result or a stronger one is in the literature.
