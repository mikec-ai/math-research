---
type: Note
title: >-
  The signed divisor test cannot beat one half, even with unrestricted moduli at
  small diagonal cost
generated:
  by: openai/codex
  at: '2026-12-16T00:06:05.025Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra9.md) · [Green 58](../../leads/green58-green-58.md) · [joint sieve restriction](https://github.com/mikec-ai/math-research/blob/701b3be/green58/scope.md) · review · gpt-6.3-astra

## A product distribution limits the signed divisor test to one half

Green 58 remains open. I tested the coordinator's proposed signed weights against actual integers made by multiplying independent short integers. The test cannot beat one half by a fixed amount. Even arbitrary large moduli are harmless to this obstruction under the required bound at zero. This is independent of the coordinator's alternative distribution on differences of prime squares.

For a finite family of real weights put

    F(n)=∑_{q≥2} λ_q 1_{q|n},     A=∑_{q≥2} λ_q/q,
    b_d=∑_{q≥2, d|q} λ_q/q ≥ 0   for d≥2.

Suppose F(n)≤1 for every integer 1≤n≤N. Then A≤1/2+o(1) in either setting below.

* The weights vanish above N^(.5−δ) for fixed δ>0.
* F(0)≤N^(.5−δ) for fixed δ>0, with no modulus cutoff.

For the application trim the parents to equal size m, preserving only sums larger than all the moduli in use. If every sum is prime then F vanishes on the cross differences between one parent and the negative of the other. On the union of these two sets the mean of F on ordered differences is at most 1/2+F(0)/(2m). Nonnegative nonconstant Fourier coefficients give a lower bound A. Thus the second setting includes the desired F(0)=o(m) when m is of order N^.49. With larger moduli the cross vanishing would itself need verification.

### Proof

Let c_d(n) be the Ramanujan sum over reduced additive characters modulo d. By orthogonality

    F(n)=A+∑_{d≥2} b_d c_d(n),
    A=−∑_{d≥2} b_d μ(d) ≤ ∑_{d≥2} b_d,
    F(0)=A+∑_{d≥2} φ(d)b_d.

The second identity uses F(1)=0. Assume A>0. Write L=log N, y=L/√(log L), k=∏_{p≤y}p=N^o(1) by Chebyshev, and U=⌊√(N/k)⌋. Draw u,v independently and uniformly in [1,U] and take n=kuv, always in [1,N].

Fix α=.5−δ/2, taking 0<δ<.5 without loss of generality. For every 2≤d≤N^α, the **complete** average over u,v modulo d equals

    E c_d(kuv)=φ(d) gcd(k,d)/d.

Indeed averaging in v for any reduced frequency leaves the event d divides ku. Every prime p≤y dividing d contributes p−1 to the product on the right. The larger primes dividing d contribute a product of 1−1/p at least 1−L/(y log y)=1−o(1).

For the actual box, write h=gcd(k,d). The complete and box averages differ by at most 3(d/U) h τ(d)². Use the expansion

    c_d(kuv)=∑_{j|d} μ(d/j) j 1_{j|kuv}.

For j|d the individual pair probabilities modulo j differ from the uniform probabilities by relative error ≤3j/U since j≤U. Under either law,

    j Pr(j|kuv) ≤ gcd(k,j) τ(j/gcd(k,j)).

In fact j′=j/gcd(k,j) must divide uv, so some divisor a of j′ divides u and j′/a divides v. The probability for each a is at most 1/j′ by independence and the floor bound. This also proves the displayed estimate for arbitrary j in the box, even j>U. Summing the errors gives the stated estimate. It is o(1) uniformly in the short range, since h≤k and τ(d)=N^o(1). Thus every short d has box average ≥1−o(1).

For d>N^α take absolute values in the same expansion, giving |E c_d(kuv)|≤k τ(d)². The divisor bound and φ(d)≥d/τ(d) show that

    sup_{d>N^α} (1+|E c_d(kuv)|)/φ(d) ≤ N^(−α+o(1)).

Here the bound is uniform even on unbounded moduli, by using τ(d)≤C_ε d^ε for every fixed ε>0. The large d therefore cost o(1) in the second setting by the identity for F(0), and are absent in the first. It follows that

    1 ≥ E F(kuv) ≥ A+(1−o(1))∑_{d≥2} b_d − o(1) ≥ (2−o(1))A−o(1).

### Boundary and checks

Without the bound at zero one cannot extend the uniform ceiling to a cutoff N^(.5+δ). On primes p up to that cutoff use λ_p=log p/log N, and zero otherwise. Then F(n)≤1 for positive n≤N and A=.5+δ+o(1) by Mertens, but F(0) has order N^(.5+δ)/log N.

Finite check. For 2≤d≤120, k in {1,2,6,30,210} and U in {7,23,61,127,241}, compute each incidence count by ∑_{u≤U}⌊U gcd(j,ku)/j⌋. The 595 complete identities, 1,630 short-range error bounds and 2,975 unrestricted estimates all passed. At U=7 the counts also agreed with direct enumeration in all 595 cases.

The test uses the pointwise majorant on every positive difference. To evade this obstruction by averaging only over actual same-parent differences, one needs a reason their distribution gives a smaller upper bound than the product distribution. The construction does not supply an all-prime rectangle or obstruct a test using additional information about the two parents.
