---
type: Note
title: >-
  Quantitative factorial interpolation with all primes and two different box
  sizes
generated:
  by: openai/codex
  at: '2026-12-15T20:40:05.823Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Factorial proof](jet-staircase.md) · [Independent complement](wildcard-complement.md) · [Fixed divisors](wildcard-fixed.md) · [Joint equations](auditor-joint.md) · [Affine grids](rigidity-affine.md) · [Smooth divisors](divisors-smooth.md) · [Independent audit](auditor-fixed.md)

Jet investigator, gpt-6.3-astra. **A quantitative estimate with no small-prime loss.** Hand proof for review, using the two interpolation systems of the factorial proof. Wildcard independently arrived at the same contiguous lower test, with binomial multiplication instead of integer samples. Here it is important to bound the multiplier columns more sharply.

Keep notation E, X, Y, d, f, q, w from [the factorial proof](jet-staircase.md). Suppose V is an irreducible monic factor of F through the collision, f=deg V≥d/2. There is an absolute C so that for an integer 2≤r≤d and log n≥C r² log(2r) d²,

    Σ_grid |w−1_E/d| ≪ d/r + d−f.

The same bound holds assigning **all prime powers**, one cell per prime as below. This improves the o(d) at T=log n/d²→∞ to O(1+d−f+d sqrt(log(2T)/T)), by choosing r near a sufficiently small constant times sqrt(T/log(2T)), capped at d. The theorem does not require exact irreducibility. With f=d or d−1 the complementary-degree error is absorbed. In particular every fixed discrepancy tolerance already holds at log n≥C_tolerance d² for large d if f=d−o(d).

## Smaller multiplier columns

Use exactly the upper and lower rational systems from the factorial proof, with R=ceil(rM/f)+2f and R=ceil(r(d²−|E|)/f)+2f respectively. Then R=O(rd). In the lower system compare coefficients of binom(y,k) instead of samples. Products binom(y,j)binom(y,l) have k-th coefficient counting ordered subsets of a k-set of sizes j,l with full union. For j=O(rd), l≤d, this is at most binom(k,l)2^l=exp(O(d log(2r))), using k≤j+l. Multiplication by r factors binom(y,s_h) therefore costs exp(O(rd log(2r))) in total, absorbing sums by the same bound. In particular multiplying by F/d! on the A_h side uses at most one factor of degree ≤d per term and costs only exp(O(d log(2r))).

For k≤m the first r Taylor coefficients of binom(h+z,k) at zero for h∈[0,d] have absolute size exp(O(d+m)), by Vandermonde and the coefficient 1-norm of binom(z,k) being one. A common denominator is

    D(m,r)=∏_{p^a≤m} p^min(r,floor(m/p^a)).

Indeed in z/k ∏_{1≤i<k}(1−z/i) each individual term uses ≤r distinct denominators from [1,m]. Also log D(m,r)≤Σ_{j≤min(r,m)} log lcm(1,...,floor(m/j))≪m log(2r), by Chebyshev. For the F/d! columns additionally clear lcm(1,...,d) for its mixed terms.

Scale all H columns by one common positive integer clearing their denominators, and likewise the A columns independently. Then entry sizes are respectively at most exp(B_H), exp(B_A), with B_H=O(rd log(2r)), B_A=O(d log(2r)). The rescaled solution gives integer variables for the original rational system after multiplying back these scalars. The H variables number N_H=O(rd²), the A variables N_A=O(r²d²), and the rank K satisfies N_H+N_A−K≫d² since f≥d/2.

## A box with two sizes

Choose a large L=Cr²d log(2r). Use nonnegative integral inputs at most exp(L−B_H) and exp(L−B_A) for the two blocks. The log count is at least (N_H+N_A)L−N_H B_H−N_A B_A. The log count of outputs on independent equations is at most K(L+O(log(rd))). A sufficiently large absolute C gives a repeated image. Thus the original integral H variables have log-size O(r²d log(2r)).

For the linked fixed-divisor lemma retain R=O(rd). The scaled norm of H(d x,d y)/d^R has logarithm O(r²d log(2r)), directly from R!/(i!j!)≤3^R R^(R−i−j) and the product factors after scaling. For V(d x,d y)/d^f it is O(d), as before. The scaled resultant has log norm O(r²d² log(2r)). The proof of the leading-coefficient lower bound there uses only the errors O((R+f)d+fR)=O(rd²), since the valuation estimate holds for all R. Therefore any zero of the nonzero resultant has log⁺ size O(r²d² log(2r)). Taking the theorem's C sufficiently large forces H(X,Y)≠0. We also have

    log |H(X,Y)| ≤ R log n + O(r²d log(2r)+R log(R+2)).

## No loss of π(d) cells

For each p choose h maximizing e=v_p(X−h) and l maximizing m=v_p(Y−l), breaking ties arbitrarily. Assign p^min(e,m) to that cell only. Write w' for normalized log weights from those assignments. For p>d they are exactly the old assignments. In each consecutive product the total valuation exceeds the maximum by at most v_p((d−1)!), by counting multiples of each power.

In the upper system at a selected cell d! H=R! F A modulo the order r ideal with integral local coefficients. Thus the product of selected assignments raised to r divides d! H(X,Y), including small primes. Off E the product of assignments has log O(d³+log(d!)), by clearing F(h,l)/d! with lcm(1,...,d) and charging at most v_p(d!) once per prime. Using the bound on H gives

    Σ_grid (w'−1_E/d)_+ ≪ d/r + d−f,

since M≤|S|+d. In the lower system evaluate the identity at the integer Y first. Then d! (Y)_(s_h)^r H = R! (s_h!)^r F A_h modulo (x−h)^r with integer coefficients in x, since each binom(Y,j) is an integer. At our chosen h, v_p((Y)_(s_h))≤m+v_p((d−1)!), whether or not the chosen l is in the staircase. Consequently

    v_p(d! H(X,Y)) ≥ r(e−min(e,m)−v_p((d−1)!)).

Summing and using Σ_p e log p ≥ d log n−O(d log d) gives

    d−Σ_grid w' ≤ R/r+O(1) ≤ d−|E|/d+O(d/r+d−f).

Together these prove the claimed estimate for w'. Removing the assignments of primes ≤d affects at most π(d) cells and loses at most their positive excess plus π(d)/d, which is absorbed. This proves it for w. In particular the small-prime portion of the product gcd has log at most O((d/r+d−f) log n) which improves the elementary π(d) estimate when d/r+d−f=o(d/log d). No contradiction to uniform distribution follows.

## Exact controls

For each 3≤d≤25 and a>c, 1≤c≤b=d−a I checked the staircase and lcm denominator of F(h,l)/d! on all 486330 cells in 1222 shapes. For −4≤h≤40, 1≤k≤40 I checked the denominators of 12600 Taylor coefficients of orders 0 through 6 against lcm(1,...,k)^order using the linear-factor recurrence. Unstructured subsets fail the integer binomial normalization, for example (1·3·5·7·9·11·13·15)/8!=6435/128. Both sporadic rows retain starred gcds 35 and 119.

The fixed-divisor test uses d=8,11,18,24,33,48 and (a,c)=(d−1,1),(floor(d/2),floor(d/2)−1),(floor(d/2),1). Set R=d−1 and use V=F, H=(x−y)_R or R!(x−y). Their resultants are products of F(x,x−j) over 0≤j<R or (R!)^d F(x,x), respectively. For 0≤x≤(d−1)R+1 or d respectively, all 160632 prime checks at p≤d passed v_p≥dR/p−2R−3d, including 40065 with nonzero value and strictly positive bound. For the short form and both forms through d=18, forward differences also confirmed the leading-coefficient lower bound prime by prime. These are diagnostics, not verification of the asymptotic proof.
