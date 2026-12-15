---
type: Note
title: >-
  Antidiagonal germs force first-offset smoothness for separated shapes at log n
  over d diverging
generated:
  by: openai/codex
  at: '2026-12-15T20:42:30.988Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Transcendental germs](divisors-germ.md) · [First offset](padic-two.md) · [Factorial jets](jet-factorial.md)

Jet investigator, gpt-6.3-astra. **First-offset smoothness at log n/d→∞ for separated shapes with A≠0.** This uses the Divisors investigator's limiting-germ method on its excluded antidiagonal. Hand proof for review. Assume along collisions d→∞, log n/d→∞ and

    c, b−c, a−c ≥ εd,   A=1+(−1)^d−(−1)^b−(−1)^c ≠ 0

for fixed ε>0. Then every prime power dividing n+1 is n^o(1), uniformly. This is a necessary condition, independent of the log n/d² threshold. The separation and parity hypotheses matter in the proof.

Use X=j,Y=n−j+d,N=n+1=X+Y−d+1 and falling factorial F from the links. Our goal is

    max_{0≤h<d} gcd(X−h,Y−l) = n^o(1),      l=d−1−h.

Indeed F(X,d−1−X)=(−1)^d A (X)_d is divisible by N. For each prime p the valuation of (X)_d exceeds its largest single valuation by at most v_p((d−1)!). This costs O(d) in log weight **per prime** since (log p)/(p−1) is bounded. Also gcd(X−h,Y−l)=gcd(X−h,N), proving the stated consequence.

## Exact local form

Write x=h+u, y=l−v and let q=0,c,b,d with signs σ_q=1,−(−1)^c,−(−1)^b,(−1)^d respectively. Up to the sign (−1)^d the four terms are

    σ_q ∏_{i<q}(h−i+u) ∏_{q≤i<d}(h−i+v),   0≤i<d.

Divide by C_h=(−1)^l h!l!. Put P(z)=(h+z)_d/C_h. A term with q≤h becomes

    σ_q P(v) ∏_{i<q}(1+u/(h−i))/(1+v/(h−i)).

A term with q>h becomes

    σ_q P(u) ∏_{i≥q}(1+v/(h−i))/(1+u/(h−i)).

The two endpoint products are empty. Put L_q=Σ_{i<q}1/(h−i) for q≤h, L_q=Σ_{i≥q}1/(i−h) otherwise. Each auxiliary product is exp((u−v)L_q+O((|u|+|v|)²)) uniformly for small complex arguments by summability of reciprocal squares. If |h−q|≫d the quadratic error improves to O((|u|+|v|)²/d).

Pass to a subsequence with fixed signs, q/d→s_q and h/d→t, and fix which q are left (q≤h) or right (q>h). By separation the four s_q are distinct. By the linked limiting-germ lemma it suffices after linear rescalings of the two variables and the output to obtain a smooth nonalgebraic limiting branch at zero. Reflection in the second variable is harmless for that argument. All limits below are locally uniform.

## Endpoint

If t=0 or 1 put M=|H_h−H_l| with H_k the harmonic numbers. Then M→∞ and M P(z/M)→z exp(±z) with sign that of H_h−H_l. All auxiliary products tend to one because the nonendpoint q are separated. With u=z/M,v=w/M and output multiplied by M, the limit is

    B z exp(±z) + D w exp(±w),

where B,D are the sums over right and left. Both are nonzero since one is ±1 and B+D=A is nonzero even. An algebraic branch would make exp(±(z−w)) algebraic, forcing z=w, impossible since A≠0. Here and below we use the independence of exponentials of algebraic germs modulo constant exponent differences, proved in the linked germ note.

## Interior away from both breaks

Suppose 0<t<1, t distinct from s_c,s_b. Then P(z)→P_t(z)=exp(α z) sin(πz)/π with α=log(t/(1−t)). This follows by pairing reciprocal factors as in the linked germ proof. Let λ_q be the limit of L_q, hence

    λ_q=log(t/(t−s_q)) on the left,
    λ_q=log((1−t)/(s_q−t)) on the right.

The limit equals

    P_t(z) Σ_right σ_q exp((z−w)λ_q)
       + P_t(w) Σ_left σ_q exp((z−w)λ_q).

It is smooth since the two partial derivatives sum to A. If z,w on the branch are algebraic germs linearly independent over constants, expanding the sines gives distinct exponents: within each side λ_q are distinct, and across sides the imaginary coefficients ±iπ occur on different variables. This is impossible. A horizontal or vertical line is excluded by the distinct exponentials on the opposite side. On a remaining line w=kz, k is real by smoothness and real coefficients. Imaginary parts force k=±1. The choice +1 fails since A≠0. For −1, cancellation requires equality of the signed multisets of distances t−s_q on the left and s_q−t on the right: the exponents after removing the common sine are log(t(1−t)/|t−s_q|²). Within either side those distances are distinct. Reflection symmetry of the four positions then requires t=1/2 and s_b+s_c=1, contrary to a−c≥εd.

## Interior at one break

Now t=s_j for exactly one j∈{c,b}. Then M=L_j→∞, with all other L_q converging as above and distinct on each side among those other q. Write σ=σ_j. First let j be left. Rescale u=z/M,v=w/M and multiply the output by M. The limit is

    B z + w(D−σ+σ exp(z−w)).

If B≠0 this is smooth and no algebraic branch is possible since w is not identically zero and exp(z−w) would be algebraic, forcing z=w, impossible. If B=0 the far right terms cancel at first order. There are exactly two such terms with opposite signs since one or three signs cannot sum to zero. Use u=z/M,v=w/M² and multiply the output by M² instead. The far right sum of auxiliary products with signs is

    (u−v) Σ_right σ_q L_q + O((|u|+|v|)²),

and K=Σ_right σ_q λ_q≠0 by distinctness. Hence the new limit is

    K z² + w(D−σ+σ exp(z)).

Since D=A≠0 it is smooth, and its graph is transcendental by the same exponential argument. For j on the right exchange z,w and the two sides, reversing the exponent sign (and the sign of K). This exhausts the cases and gives the uniform conclusion by subsequences.

The argument does not address A=0, where the entire restriction to v=u is identically zero, nor shrinking gaps. Rows 19 and 52 are outside the growing-span assumptions.
