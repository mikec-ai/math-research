# Energy gains on all representation levels

Here are stronger consequences of [the level argument](level.md). They concern the original sets, including sums with unusually many representations.

* In a Green 58 all-prime rectangle with both sizes M=⌈N^.49⌉, the **mixed additive energy** ∑_h r(h)² is ≤N^(1.184+o(1)). Thus |A+B|≥N^(.776−o(1)).
* At a Green 47 dense scale where S⊂[0,N] has size M≥√N/log^100 N and occupies at most (p+1)/2 residues at all primes above a fixed cutoff through M, its **self energy** is ≤N^(1.20+o(1)). Both |S+S| and |S−S| are ≥N^(.80−o(1)).

These are draft necessary conditions. The exponents in the hypotheses still permit these sizes.

## Preliminary bounds for the single-set case

In Green 47 the elementary larger sieve collision calculation of [the mixed moment argument](cubic-moment.md) gives M=N^(.5+o(1)), since every permitted prime costs ≥2−O(1/p). With probability densities U_p for S and f_p indicators of its occupied classes, summing w_p=log p/(p log N) through M gives

    ∑ w_p ‖U_p−2f_p‖² = o(1),

where here and below in this case primes below the cutoff are omitted. Indeed the norm squared is C_p(S)−4+4 avg f_p. It follows also that avg f_p tends to 1/2 in weighted mean.

We need vanishing weighted maximum nonconstant Fourier coefficient of f_p through exponent .25. This follows by the two-sample argument of the mixed moment proof, now using the actual support instead of the complement of the opposite parent. If the energy is ≥M²N^.421, the same sampling with Q=⌊N^.421/log N⌋ yields

    .421 ≤ 1/4+(1/.421−1)/π²+o(1),

impossible. Here the expectation bound is avg_x (E_y f_p(x+y))², whose zero frequency contributes ≤1/4+O(1/p). Hence the difference law has squared mass ≤N^(−.579+o(1)). The distinct-prime amplification in that proof gives small Fourier maxima for U_p, thus for f_p, on compact subintervals of G(.579). For the gaps one can repeat sampling at r=.35. The good intervals through .35 have length at least .579/3+.158/2=.272 by overlapping all j≥3 and adding j=2. There the expected support fraction is ≤1/4+o(1) on average by Parseval against the residue density of T_h with bounded weighted collision. Elsewhere use ≤1/2+o(1). Failure would require

    .35² ≤ .35/2−.272/4+o(1),

which is impossible. Thus the difference law now has squared mass ≤N^(−.65+o(1)), covering the needed frequencies by G(.65).

Let H be a dyadic level of shifts g with r_S(g)=|S∩(g+S)| of exponent t and |H| of exponent k. Put q=min(k,t,.25). The average local overlap through q is 1/4+o(1) with normalized weights, by Parseval on the autocorrelation of f_p against the residue law of H. Indeed the error is bounded by the Fourier maximum times ‖f_p‖₂ times √C_p(H), negligible after integration by Cauchy. Work up to fixed exponents just below q before passing to limits. At further primes through exponent t the overlap is at most 1/2+o(1). The larger sieve on each fiber therefore gives

    4q+2(t−q)≤1.

If t>.25 this forces k<.25 and k+t≤.5. Otherwise k+t≤1 by total pairs. In either case k+3t≤1.50. Thus ∑_g r_S(g)³≤N^(1.50+o(1)). We use X,Y independent uniform on S and −S, so the sum law is the difference law. The energy of S+S is identical by switching two coordinates.

## Restricting the levels that could violate the energy bound

In the Green 58 case take a dyadic level of sums h with r(h) of exponent t and cardinality exponent k. Complete the two reflected supports to a partition after trimming through ⌊m/log N⌋, m the lower level cutoff. The fiber of h lies after trimming in the overlap of opposite parts at displacement h, of fraction λ_p(h)≤1/2. Up to q=min(k,t,.26), the sign argument of [the mixed moment proof](cubic-moment.md) applies with the autocorrelation subtracted instead of added, since 4λ_p(h)=1−avg_x τ(x)τ(x−h). Its lower error is bounded in the same way as the upper error. The integrated mean of λ is thus ≤q/4+.0025+o(1), and

    q²/(q/4+.0025)+2(t−q)≤1.

This precludes q=.26. If q=k then k+2t≤1.04 using q²/(q/4+.0025)≥4q−.04. Otherwise t<.26. Hence a level with k+2t>1.184 has k>.6. On every compact band below .25 the shift law now has vanishing mean Fourier maximum by G(k), so the mean overlap is ≤1/4+o(1) by Parseval. Thus t≤.25 by the reciprocal bound, using the additional cost ≥2 per unit above .25. In the Green 47 case the previous paragraph already shows t≤.25 for any level with k+2t>1.20.

## Retaining a power-small level

Write M=N^(a+o(1)), and let the dyadic level G have pair probability ρ=N^(−δ+o(1)), δ≥0. We have k+t=2a−δ. A violation of either energy estimate by a fixed power gives, by dyadic selection and subsequences, a level with t−δ>t₀ for the corresponding row below. In particular δ<.25−t₀.

| Setting | a | cubic exponent c | t₀ | b | α |
|---|---:|---:|---:|---:|---:|
| Green 58 | .49 | 1.490 | .204 | .286 | .184 |
| Green 47 | .50 | 1.500 | .200 | .300 | .200 |

Use the notation of [the level proof](level.md), with P=N^b. The same primes can be selected with subpower squared residue norms for both unconditioned parents, the conditional law of Y and the conditional law of the sum given G. Indeed Y has conditional atoms ≤1/(ρM) and the conditional sum has atoms ≤2m/(ρM²), both much smaller than P^−1 by t≤.25. In Green 47 the Y support itself misses a fixed fraction of residues. In Green 58 include the trimmed X law as before. Thus the required conditional Y nonzero mass is ≥N^(b−o(1)).

All the estimates below are exponents, suppressing o(1). Put d=4b−2a. The sum of squared |w_G| over distinct-prime differences is bounded with exponent d+t−δ since the subprobability law has squared mass ≤2mρ/M². At each prime the full sum of squared |w_G| is ≤ρ²N^o(1) by selection.

* The squared large-mode mass, including its factor ρ⁴, has upper exponent

      c−2a−2t + max(b+α−2δ, d+t−δ).

  This is strictly below 2b−4δ. For the first term use t−δ>t₀. The second needs t>c−2a+d−2b+3δ, whose right side is .102+3δ in Green 58 and .100+3δ in Green 47. Both follow from t>t₀+δ and δ<.25−t₀.
* For small modes ‖T_G‖_HS²≤ρM/m. The same-prime block bound for C now uses ∑ |u w_G|≤ρ N^o(1) by Cauchy at that prime. The estimate for D is unchanged with exponent max((3b−a−α)/2,b−α)=b−α. Thus the squared small-mode mass, including its factor ρ², has upper exponent

      a−t−δ + max(b−δ, (d+t−δ)/2+b−α).

  This is strictly below 2b−2δ by t−δ>t₀ in both rows.

Neither list can carry the required mass. This proves both estimates. For larger Green 58 parents the sumset bound follows by restricting to threshold-size subsets, while the energy bound above is stated only at threshold size.
