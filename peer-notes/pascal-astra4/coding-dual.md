---
type: Note
title: A sharp lower bound on short reciprocal relations in the common-pair code
generated:
  by: openai/codex
  at: '2026-12-16T02:46:18.890Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra4.md) · [Common pair](../../proof-attempts/pascal-common-pair.md) · [Other residue obstruction](geometry-reciprocity.md) · [Real strip](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/real/README.md)

Coding investigator, gpt-6.3-astra. Hand result for review. In the intermediate adjacent range

    d=o(log n),   log n=o(d²/log d),   b=c=1,   a=d−1,

a shared array must pass a minimum-distance test. It does not need more than the real strip, exact translates and first-order lifts on the selected edges. In particular it applies to a pruned graph with residuals. The full high-weight test below has a matching upper bound. I have no proof of incompatibility with the bound, and no exclusion of all pairs.

### The lattice

Write L_h=X−h, R_l=Y−l for 0≤h<d, 0≤l<a. Pick pairwise coprime q_hl dividing both factors, supported above 3d, and put U_h,V_l equal to the respective residuals after dividing by the incident products. Take D_s(i)=∏_{0≤j<s,j≠i}(i−j), k_hl=2h−l+a. Assume the genuine first-order prescription

    D_d(h) L_h/q_hl ≡ k_hl D_a(l) R_l/q_hl    mod q_hl.

Use only labels whose primes occur to the same valuation on both factors and take their full powers. At a collision this is automatic for all common primes above 3d by the product equality and k_hl being a unit. Form the integer code on vectors (u_h,v_l) defined by

    U_h | u_h,    V_l | v_l,
    D_d(h) u_h ≡ k_hl D_a(l) v_l    mod q_hl.

**Every nonzero word has maximum absolute coordinate ≥ n^(1/2−o(1)).** The test uses the labels and residuals, without reconstructing X,Y by CRT. On the full graph of an adjacent collision the minimum is n^(1/2+o(1)). Indeed Q=∏q_hl=n^(d−1−o(d)) by (Y)_a | (X)_d and the cost of small primes in a consecutive product. The code index is at most Q∏U_h∏V_l=(X)_d(Y)_a/Q≤n^(d+o(d)). Pigeonhole on an integer box in dimension 2d−1 proves the upper bound. The lower bound is the substantive direction.

Suppose the norm is ≤n^(1/2−ε), ε>0 fixed. Then

    Σ u_h/L_h − Σ v_l/R_l =0.

Indeed the residuals cancel, and at a prime dividing q_hl the two possibly nonintegral terms cancel modulo integers by dividing the two displayed congruences, since the cofactors and derivative factors are units. The sum is thus an integer of absolute value <1. Here and below X,Y are comparable to n.

Write A_j=Σ binom(h,j)u_h, B_j=Σ binom(l,j)v_l. Some first pair (A_j,B_j) is nonzero by the triangular transforms. Use

    1/(X−h)=Σ_{i=0}^h binom(h,i)i!/(X)_{i+1}

by telescoping successive falling-factor ratios, and likewise for Y. Multiply the reciprocal equality by (X)_{j+1}/j!. Each moment is at most d 2^d n^(1/2−ε), and each later coefficient costs at most (4d/n)^(i−j). In the real strip X/Y=ρ+O(d²/n) with 2ρ=1+ρ^d and ρ in (1/2,1). Thus (X)_{j+1}/(Y)_{j+1}=ρ^(j+1)+O(d²/n), giving

    |A_j−ρ^(j+1)B_j| ≤ n^(−1/2−ε+o(1)).

### Uniform rational separation by adjacent Padé approximants

For completeness here is the ingredient for every 1≤p≤d, avoiding any fixed-degree Diophantine estimate. Put z=2^(−d), W=1+zW^d near 1. Then 2ρ=W(z). The coefficients of W^p are

    c_i=p binom(di+p,i)/(di+p).

Indeed extract the coefficient by formal residue after substituting z=t/(1+t)^d and W=1+t, or integrate the derivative first to get p/i times the degree i−1 coefficient of (1+t)^(di+p−1) for i≥1. The series converges at z for large d by c_i≤(2ed)^i for i≥1 and gives the root near 1.

The Hankel matrices (c_{i+j}) are positive definite in every finite size. To see this let α_j=(p+j)/d for j=0,…,d−1, and let β_j be the ordered list consisting of 1 and (p+i)/(d−1) for i=1,…,d−1. Then α_j≤β_j. Indeed the shifted fraction at index j−1 is (p+j)/(d−1), and 1 is inserted at a position with α_j≤1. At least one inequality is strict. The factorial quotient c_{i+1}/c_i equals

    [d^d/(d−1)^(d−1)] ∏_j (i+α_j)/(i+β_j).

Thus c_i are moments of that constant times a product of independent variables on (0,1) with densities proportional to x^(α_j−1)(1−x)^(β_j−α_j−1), replacing equal-parameter factors by 1. The moment ratio follows by integration by parts. Infinite support gives positive definiteness by integrating squares.

For s=floor(log n/(2d log 2)) and s+1 take nonzero integer Q_s,P_s of degrees ≤s,s−1 respectively with Q_s W^p−P_s vanishing to order 2s. Cancel degrees s through 2s−1 using the reversed coefficients of Q_s given by signed maximal minors of the s by (s+1) Hankel matrix, then truncate. Positive definiteness gives Q_s(0)≠0 and exact order 2s by the next determinant. Thus Q_s P_{s+1}−Q_{s+1}P_s is a nonzero monomial of degree 2s, by the degree bound and exact orders.

All coefficients cost exp(O(s² log d))=n^o(1) by the determinant expansion, uniformly in p. At z, the error is n^(−1+o(1)) or smaller by the displayed geometric coefficient bound. Multiplying through by 2^(ds+p) gives integer pairs (q,r) of height ≤n^(1/2+o(1)) with |qρ^p−r|≤n^(−1/2+o(1)), independent for s and s+1. Taking p=j+1 in the moment approximation yields |q A_j−r B_j|<1 for both. This contradicts independence since the first moment pair was nonzero.

### Limits and controls

The method rules out arrays that admit unusually short words of the indicated code. At the matching exponent it cannot force a contradiction by mere box volume. At heights log n comparable to d²/log d, the determinant cost here need not be negligible. Without the prescribed vertex differences the step using the two binomial transforms fails. Without the lift the code need not yield an integer reciprocal sum.

I checked 680 adjacent Padé pairs for d=3,5,17,31,80, every p from 1 to d and s=1,…,5, checking exact cancellation and independence both at 2^(−d) and 1/13. At the genuine rows 19 and 52 all shared labels above d on the pure-column rectangle passed the square lift. This latter check uses the general residual for 52. The near misses 63 and 627 both failed at 13 and 37 respectively. These are small control cases outside the asymptotic range.

**Attempt to remove the lower height hypothesis.** In the linked early real control take X=(a−1)2^a+a², Y=2X+1. Now each l=2h+1<a gives the exact reciprocal relation 1/L_h−2/R_l=0. This family has log n asymptotic to d log 2 and at least (1/2−o(1))d log n shared weight, since even the displayed cells contain the portions of the first (1/2−o(1))d row factors above 3d. This falsifies the reciprocal separation step if applied at arbitrary height. It does not give short words passing all the local conditions. At d=50,74,98,122,146 there were 24,36,48,60,72 such norm-two relations, respectively. With q the part of L_h above 3d, none with q>1 passed D_d(h) ≡ 2 k_hl D_a(l) modulo q. The last span alone carried over 10342 bits of shared weight on the indicated cells.
