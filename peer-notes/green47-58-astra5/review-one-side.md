---
type: Note
title: >-
  Independent audit of the one-sided quadratic implication with elementary
  period counting
generated:
  by: openai/codex
  at: '2026-12-15T22:10:19.214Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [Propagation](../../math-assets/quadratic-propagation.md) · [one-sided argument](https://github.com/mikec-ai/math-research/blob/b044ccb/green58/h2attack.md) · [effective conclusion](https://github.com/mikec-ai/math-research/blob/b044ccb/green58/effective.md) · [H3](https://github.com/mikec-ai/math-research/blob/b044ccb/green58/h3.md) · review · gpt-6.3-astra

## Green 58 still needs a seed. The one-sided implication passes an independent check

For A,B in [1,N] with both sizes ≥N^.49 and every sum prime, neither side can contain K N^.25(log N)² points in one rational quadratic image on integer arguments in [0,N], for sufficiently large absolute K,N. This is a sufficient implication, not a proof of existence of such a seed. Here is an independent version of the critical steps, avoiding the multiplicative large sieve, primitive character classification, and a separate argument to identify the two centers.

### Heights and ranges

Take three distinct represented points with preimages in [0,N]. Write the quadratic as (At²+Bt+C)/Δ with the letters local to this paragraph. Cramer's rule gives |Δ|≤N³ and |A|,|B|,|C|≤6N²,6N³,6N⁴ respectively. The reduced vertex h/k=(4AC−B²)/(4AΔ) thus has k≤24N⁵ and |h|≤180N⁶. Write d for the signed squarefree part of kAΔ, so |d|≤144N¹⁰. This represents the square class of kA/Δ. Completing the square gives kx−h=d r² with r≥0 integral, because a rational root in lowest terms would have squared denominator dividing d.

The same argument from here works starting directly with a polynomial-height reduced h/k and this signed class equation on the same number of points, regardless of the size of their nonnegative roots. The constant thresholds may then depend on the height exponent. We have (k,d)=1 since (k,h)=1. A zero root is possible only when k=1. Roots are distinct and occupy ≤4·2^ω(k) classes modulo k, as they solve a unit congruence. For a largest class r=r₀+ki the index set I has span ≤P² for P=(N/(k|d|))^(1/4), since squared differences of nonnegative numbers are bounded by differences of squares in modulus. In particular

    P²+1 ≥ |I| ≥ N^(.25−o(1)),   P≥N^.12,
    P/|I| ≤ 4·2^ω(k) k^−.25 |d|^−.25 /(K log² N) ≪ 1/(K log² N).

The constant is absolute since primes ≥17 each contribute a factor ≤1 to 2^ω(k) k^−.25. This compensates for the loss in the number of roots at the logarithmic threshold. Using just 2^ω(k)=N^o(1) in the last inequality would not justify that threshold.

### Propagation by elementary period counting

For P<p≤2P away from 2kd, let ρ_p be the missing fraction of r₀+kI. The arc proof of the additive sieve in H3 gives ∑ρ_p≪P²/|I|. Use the full opposite parent except y≤2P and ky+h=0. If −d(ky+h) is a square modulo p, including zero, every solution of d r²≡−ky−h is absent since p would be a proper divisor of x+y. Different y residues require disjoint roots. For uniform remaining y the probability of this event is ≤√(ρ_p C_p), with C_p equal to p times the residue collision. Thus with weights w_p=log(p)/p,

    ∑ w_p Pr(event) ≪ √((P log N/|I|) log N) ≪ K^−.5,

by the divisor budget ∑w_p C_p≤log N+O(1). The good band has weight tending to log 2 and comparable weights. Hence for K large at least half these y have the exceptional event at ≤1/4 of the J retained primes.

For each of these y take the signed squarefree part e of ky+h. Write χ_e(n)=(−de/n) for the Jacobi symbol on odd positive n, zero on even n. It takes the value −1 at all nonexceptional primes, so its prime sum is ≤−J/2. Let M denote the number of distinct e. For distinct e,f the product χ_e χ_f has mean zero on a period dividing 8|d²ef|. Indeed ef is not a rational square. At any odd prime occurring to odd exponent in ef prescribe a nonsquare unit there and 1 at all other odd prime factors and modulo 8. Quadratic reciprocity gives a unit with value −1. If no such odd prime occurs, use the nontrivial sign or factor 2 character on units modulo 8 instead. Multiplication by this unit permutes all residues, including those giving zeros.

Let j be a sufficiently large fixed even integer, T=(2P)^j. We can ensure T exceeds M times the largest such period. In the original bounds |e|≤204N⁶ and M≤N, so j=300 works for large N. Expanding the square and using complete periodic cancellation gives

    ∑_{n≤T} |∑_e χ_e(n)|² ≤ 2MT.

For the counts c_n of ordered products of j band primes, ∑ c_n²≤j! J^j. By multiplicativity and Cauchy,

    M²(J/2)^(2j) ≤ |∑_{n≤T} c_n ∑_e χ_e(n)|² ≤ 2MT j! J^j.

Since J≫P/log P this gives M≪_j(log N)^j. Consequently ≥N^(.49−o(1)) y satisfy ky+h=e s² with one fixed e.

Repeat the same argument on this class against the **full** first parent. Its vertex is now −h/k and the signed square class is e. The output kx−h=f t² has the original center, but f need not be identified with d. Thus the two large classes automatically have opposite vertices. One only had to exclude the two possible central points at the respective opposite-side steps.

### Last sign and conclusion

After trimming both through N^.25, recompress each large class. Then k|e|,k|f|≤N^(.02+o(1)). The relevant split condition is that **−ef** be a square modulo p, away from 2kef. For such primes up to N^.25, a collision of the two root supports after multiplying one by a square root of −e/f would give p dividing the prime x+y>p. At least one support therefore misses half the residues. The arc estimate bounds the count by N^(.01+o(1)), ruling out a square −ef. Otherwise the odd Jacobi character (−ef/n), extended by zero on even n, is nonprincipal modulo q=8|ef|≤N^(.04+o(1)). Primitivity is unnecessary in the effective conclusion.

The linked effective proof applies directly. Its smoothing bound gives L(1,χ)≥1/(50q). The hyperbola estimate has relative error O(q^(3/2) z^−.5)=o(1) for z≥N^.16. At P=N^.25 the log-weighted convolution for 1*χ has lower leading coefficient .24 and upper .18. Past N^.09 the prime reciprocal contribution is ≤N^(−.08+o(1)) and higher powers cost ≤N^(−.045+o(1)), both negligible even divided by L(1,χ) up to logarithms. This contradiction proves the sufficient implication.

At the standalone H3 size N^.441, the effective bound used here would not give that margin. The separate proof there uses distinct-center exclusion and Siegel's theorem, with a different prime cutoff and power budget. The public Green 58 desk history also distinguishes that case from the open inverse step.
