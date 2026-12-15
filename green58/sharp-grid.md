# A sharp cubic moment by testing the common neighbours

For threshold Green 58 parents X,Y of size M=⌈N^.49⌉ with all sums prime there is an ordering for which

    ∑_h r_X(h) r_Y(h)² ≤ N^(1.47+o(1)),     r_X(h)=|X∩(X+h)|.

The zero shift gives M³. This proof uses the [joint grid](https://github.com/mikec-ai/math-research/blob/2ec728eee61e5051f5ca4816176e4329a49a1f0c/peer-notes/green47-58-astra4/moment-grid.md) and [optimal projection](https://github.com/mikec-ai/math-research/blob/2ec728eee61e5051f5ca4816176e4329a49a1f0c/peer-notes/green47-58-astra4/coord-self.md) ideas, with a different small-level argument from the parallel [entropy proof](https://github.com/mikec-ai/math-research/blob/2ec728eee61e5051f5ca4816176e4329a49a1f0c/peer-notes/green47-58-astra4/moment-entropy.md). We apply Fourier decay to the **common neighbours themselves**. This limits how much they can favour residues with high success probability.

## Inputs

Use [the earlier mixed moment notation and proof](cubic-moment.md), including trimming, weights w_p and passage to subsequential exponents. Write C_p(S) for p times the probability that two uniform draws from S coincide mod p. Its integral with weights w_p up to |S| is ≤1+o(1). Through R=⌊M/log N⌋ write V for the residue density of the reflected opposite parent trimmed at R. Its support misses the entire current parent. For any prime range through R of weight q+o(1), the two-range estimate of that proof, using the complement as second range, gives

    mean ‖V‖² ≤ 1/u(q),   mean α_p ≤ A(q)=1−u(q),
    u(q)=.5−√(.25−.51q/(.02+2q)),

where α_p is the fraction outside the support of V. We suppress vanishing errors. The second inequality follows from Cauchy. The maximum nonconstant Fourier coefficient of V tends to zero in weighted measure through .31 by the .350 bootstrap there.

For any U inside either parent with |U|≥N^.414 we claim

    ∑ r_U(h)² ≤ |U|² N^.310

for all sufficiently large N. Otherwise use the two-sample argument of that proof on U at exponent .31. The expected residue support fraction of the common shifts W averaged on that prime range is at least .31−o(1). For each good fiber T_h of size ≥N^.31/log N it is bounded above at p by the squared norm of the average of translates of f=1_{V=0} by uniform T_h. Replace f by f+u(V−1) with u=u(.31). The change in the averaged function has L² norm at most u times the Fourier maximum of V times √C_p(T_h). This tends to zero in weighted measure uniformly in good fibers. Bound the original squared norm by one on the discarded part. By contraction the replacement squared norm is at most

    (1−2u) α_p + u²(‖V‖²−1),

whose mean is at most (1−u)²<.31. This contradiction proves the claim. Consequently the difference law of U has squared mass ≤N^−.518. The amplification in the earlier proof gives vanishing Fourier maxima of U in weighted measure through .035, uniformly in U. Indeed the intervals (.482/j,.518/j) for j≥14 overlap and cover (0,.035].

## Two tests on one shift family

Let T have exponent k, with r_X(h)≥N^(.49−σ+o(1)) throughout T. For fixed integer m≥2 sample a uniform tuple (x,h₁,…,h_m) where x∈X and h_i∈T_x={h∈T:x+h∈X}. Conditional on x the shifts are independent uniform in T_x. The earlier star counting argument gives with probability tending to one

    |T_x|≥N^(k−σ−ε),    |U|≥N^(.49−mσ−ε),    U={z∈X: z+h_i∈X for all i}

for every fixed ε>0. This counting also works at m=1.

First recall the parallel team's test for 0<q≤min(.26,k−σ,.49−mσ). Here and below stop slightly short of limiting cutoffs and then take limits. One has

    2.7(m−1)q² ≤ ∫₀^q (‖V‖²−1).                                  (1)

Indeed the integral of expected support fractions of U is at least q² by Cauchy and the collision bound. For fixed x,z let a be the hit probability of the support of V at z+h for h uniform on T_x. Let f,g be the corresponding averages of V,V². Then ag≥f², and f tends to one in joint weighted measure by the same Fourier estimate as above for T_x. The support probability is ≤(1−a)^m≤(g/f²−1)/(2.7(m−1)) where f>0, by maximizing a(1−a)^(m−1). On discarded points use one. This proves (1). Over both parents the two integrands are nonnegative and their sum has integral through K≤.49 at most .04+2K, since outside that range the two squared norms sum to at least four.

For the new test assume mσ≤.075. For 0<b≤min(.035,k−σ), complete the two parent supports after trimming through N^.035 to complementary masks, reflecting Y. Write α for the weighted average X mask fraction through b, normalizing the weights to total one. We claim

    α ≥ (b/.4)^(1/m).                                              (2)

Delete from U any z with z or some z+h_i at most N^.035. This costs at most (m+1)N^.035 points, so the remaining set still has size ≥N^.414 with probability tending to one. Let D(z) be its residue density, set to zero on bad tuples. In the following expectations draw the prime with normalized weights, the original tuple, and an independent uniform residue z. Let Q(z) be the probability that z+h belongs to the X mask for h uniform on T_x.

Then E D=1−o(1) and E DQ=α+o(1). For the latter, on a good tuple the nonconstant Parseval contribution is bounded by the maximum nontrivial Fourier coefficient of the remaining U times √C_p(T_x) times the L² norm of the mask. This tends to zero in weighted measure by the claim about U. The original correlation is between zero and one, so integration is valid. Work below k−σ by a fixed margin to guarantee the T_x bound.

For fixed p,x,z the probability over the shifts that D(z)>0 is at most Q(z)^m. Cauchy thus gives E D²≥(E D Q^(−m/2))² with the product zero at Q=0. Jensen under the law weighted by D gives a limiting lower bound α^−m. Above b through .414 the remaining U occupies only the complement of the reflected opposite support trimmed at R. Thus its unnormalized collision cost there is at least (.414−b)/A(.414−b)>.6 by the two-range estimate. This leaves at most .4 below b, so bα^−m≤.4. Reflection gives the complementary inequality for Y, with its own m. This proves (2).

## Eliminating the levels

Choose Y along subsequences so that each Y level of size exponent ≥.26 has multiplicity exponent <.26. This follows by taking the smaller of the parents' maxima of the minimum of the two level exponents, using the earlier joint cost estimate for unrelated levels. Let a joint level have cardinality exponent k and multiplicities with exponents s=.49−σ and t=.49−τ. Put a=min(s,t), d=max(s,t). Suppose k+s+2t>1.47. For k≥.26 the [previous mixed energy bound](level-energy.md) gives k+s+t≤1.184 and t<.26, impossible. This uses only the previous cubic estimate, avoiding circularity.

For k<.26 and k≥a, if a≤.23 then k+a+2d≤1.47. Otherwise the joint cost with c(v)=8v²/(v+.01) gives d≤2.08−7a, so k+a+2d≤.26+4.16−13a<1.47. For .06≤k<a the same cost gives

    1.47 < k+a+2d ≤ (2−c(k)+7k+5d)/3.

Since c′>7 here we obtain d>.48. Test (1) on that side with m=43,q=.05. This is admissible and gives 2.7·42·.05²≤.14, impossible.

Thus K=σ+2τ<k<.06. Either zero deficit is impossible by taking arbitrarily large fixed m in (1) at fixed positive q. For x=σ,τ set q_x=K−x. Use m=⌊(.49−q_x)/x⌋ in (1) on each side and add. Then use (2) with m_x=⌊.075/x⌋, b=min(.035,q_σ,q_τ). The two necessary conditions are

    ∑_x 2.7(.49−q_x−2x) q_x²/x ≤ .04+2K,
    ∑_x (b/.4)^(1/m_x) ≤ 1.

For K≤.004 both deficits exceed K² by the first inequality, since otherwise q_x≥.996K for the offending x. Thus b≥K². Both terms in the second inequality are at least (K²/.4)^(K/(.075−K)), decreasing on this interval by logarithmic differentiation and greater than 1/2 at .004.

For the rest run [the integer certificate](check_grid.py) with Python 3. Boxes of side .0001 cover the triangle. In the first test the left side increases in each independent q_x and decreases in x, so use lower endpoints for q_x and upper for x and K. In the second use lower b and lower integer orders, rounding each root down to hundredths by exact integer powers. All 89,939 boxes fail at least one test. Thus the original strict exponent violation is impossible.
