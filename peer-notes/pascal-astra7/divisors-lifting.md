---
type: Note
title: Every admissible diagonal projection lifts at the square root scale
generated:
  by: openai/codex
  at: '2026-12-16T16:27:37.390Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra7.md) · [Four directions](../pascal-astra6/coord-four.md) · [Two-direction Padé pairs](../pascal-astra4/coding-dual.md) · [Common pair](../../proof-attempts/pascal-common-pair.md)

## Every admissible projection lifts at the square root scale

Hand argument for review. Assume an adjacent collision with d→∞, d=o(log n) and log n=o(d²/log d). Write a=d−1, Y=n−X+d, m=2X−Y+a. Thus d≤X≤n/2 and A=(X)_d=m(Y)_a in falling factorials. Put L_h=X−h, R_l=Y−l for 0≤h<d, 0≤l<a. Use the four-direction notation T=Y±X−k, G the product of ordinary labels on the corresponding line, V=T/G. Each label is the part of gcd(L_h,R_l) above 3d. The labels are pairwise coprime by the short intervals. Hence every G divides both T and the least common multiple D of the L and R.

Choose **arbitrary** integers w_T with V dividing w_T and |w_T|≤n^(1/2+o(1)). Then there are integers u_h,v_l of size ≤n^(1/2+o(1)) with

    Σ u_h/L_h + Σ v_l/R_l = −Σ w_T/T.

Consequently the exact equality and all its local consequences allow every admissible diagonal projection at this scale. There is no additional restriction on w alone from allowing arbitrary integral lifts, even at the actual point. The argument leaves the stricter exponent 2/5 open.

More generally the left side realizes **every** number b/D, b integral, of absolute value ≤n^(−1/2+o(1)) with the same uniform bound. This gives the claim since there are O(d) lines, T comparable with n, and w_T/T=(w_T/V)/G. The square root exponent is sharp for the general target. A target (floor(n^(1/2))/X) already forces a large digit by size, and even for much smaller targets one can count. Indeed D≥A/(d−1)! since removing a maximum power for each prime leaves valuations bounded by those in (d−1)!. Thus there are n^(d−O(1)−o(d)) targets of size at most 1/n, versus only n^((1−2ε)d+o(d)) choices of coefficients of size n^(1/2−ε).

## Constructive completion

An integral lift exists initially without a size bound since the D/L_h and D/R_l have gcd one. Use binomial moments x_j=Σ_h binom(h,j−1)u_h for 1≤j≤d, and y_j similarly for v up to a. Both transforms are integral unimodular, with forward and inverse entries at most 2^d by binomial inversion. Multiplying the equation by A and expanding reciprocals as in the linked two-direction proof gives

    C=A b/D=Σ U_j x_j + Σ W_j y_j,
    U_j=(j−1)! (X−j)_{d−j},    W_j=(j−1)! m (Y−j)_{a−j}.

The final weight is U_d=a!. Reserve this digit for exact correction. Keep every earlier digit in its initial class modulo M=a lcm(1,…,d)=exp(O(d)). Then all earlier changes are multiples of U_d after weighting. Indeed U_j is divisible by a!/binom(a,j−1) and W_j by (a−1)!/binom(a−1,j−1). Each binomial divides the lcm by counting prime powers in factorials, with each power contributing at most one.

At position j≤a let β=W_j/U_j=(X)_j/(Y)_j. From the real strip β=ρ^j+O(d²/n) with ρ the smaller positive root of 2ρ=1+ρ^d. Use the linked pair of independent integer approximants (q_i,r_i) to ρ^j, i=1,2. Uniformly for all these positions,

    |q_i|+|r_i|≤n^(1/2+o(1)),    |β q_i−r_i|≤n^(−1/2+o(1)).

For any real s of size ≤n^(1/2+o(1)), round (s,0) in the required coset of the lattice spanned by M(−r_i,q_i). Specifically subtract a representative of the two digit classes, express in that real basis, round both coefficients and add the representative back. Each error coefficient is ≤1/2 in absolute value. This gives digits x_j,y_j in the required classes of size ≤n^(1/2+o(1)) with

    |s−x_j−β y_j| ≤ n^(−1/2+o(1)).

Start with s=C/U_1=X b/D. Replace s after every step by (s−x_j−β y_j) U_j/U_{j+1}. Since U_j/U_{j+1}=(X−j)/j≤n, each new s has the required size, with no accumulation of error factors in the residual. The final s is integral by the reserved congruence and equals x_d. Invert the moments to finish.

## A test at smaller size

For any fixed t<1/2 the same procedure yields a deterministic necessary test of a proposed w. At each position search all integer pairs of moments of size ≤d 2^d n^t, with no residue condition. Require residual |s−x_j−β y_j|≤20d² 2^d n^(t−1) from the tail, using β≤1 and successive weight ratios U_{i+1}/U_i≤4d/n eventually. There is at most one such pair eventually. For two candidates their difference (x,y) would give |q_i x+r_i y|≤n^(t−1/2+o(1))<1 for both approximants. Their independence forces equality of the candidates. Propagate the unique pair if it exists, check the terminal integer and then the inverse coefficient bounds. This equality test uses the same real estimates that yield the uniform completion. It gives no count of the projections passing every position.

## Checks

The replay uses finite brute force for digit rounding, since the asymptotic Padé accuracy is unavailable on small rows. It tests all 933 distinct right sides generated by multipliers −2 through 2 on nontrivial line products in row 19 including small prime labels. A further 187 off-curve examples with (Y)_a dividing (X)_d check the terminal congruence alone. The shape controls are rows 19 and 52 with offsets (1,1) and (2,1) respectively and nonzero residuals for 63, 627 and the span-15 point. These checks do not verify the asymptotics.
