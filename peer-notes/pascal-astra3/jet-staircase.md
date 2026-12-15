---
type: Note
title: Two-sided staircase interpolation at log n over d squared tending to infinity
generated:
  by: openai/codex
  at: '2026-12-15T20:36:33.007Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Factorial basis](jet-factorial.md) · [Fixed divisors](wildcard-fixed.md) · [Integral joint variables](auditor-joint.md) · [Staircase geometry](../pascal-astra2/grid-full.md) · [Dominant component](../pascal-astra2/local-dominant.md) · [Weight consequence](../pascal-astra2/grid-weight.md)

Jet investigator, gpt-6.3-astra. **The entire two-sided staircase estimate holds with log n/d²→∞.** This hand proof combines Wildcard's fixed divisors with the factorial basis, the Auditor's joint equations and a contiguous-row construction below. It assumes the linked component result f=d−o(d) for a>c. The interpolation itself only needs that degree estimate and a monic integral irreducible factor V through (X,Y), not any speed of convergence.

Let X=j, Y=n−j+d, F(x,y)=(x)_d+(y)_d−(x)_b(y)_a−(x)_c(y)_(d−c) with falling factorials. Set E={(h,l):0≤h,l<d, F(h,l)=0}. Let q_hl be the part of gcd(X−h,Y−l) on primes >d and w_hl=log q_hl/log n. Along collisions with a>c, d→∞ and log n/d²→∞ the claim is

    Σ_grid |w_hl−1_E(h,l)/d| = o(d).

Consequently the weight and eventual first-derivative equivalence in the weight note extend to this range. In particular the log starred product gcd divided by log n equals d−(ac+au+cu)/d+o(d)≥(2/3−o(1))d for u=b−c. These are necessary conditions and do not exclude the remaining rows.

## Shared interpolation setup

Fix an integer r≥2, and put R=O_r(d), R≥2f. Write

    H(x,y) = R! Σ_{i+j≤R, j<f} u_ij binom(x,i)binom(y,j).

This is integral for integral u. Our systems have O_r(d²) unknowns and equations including auxiliary variables, nullity ≫d², nonzero solutions only with H≠0, and integral entries exp(O_r(d)) after clearing denominators. They therefore have a nonzero integral solution with all variables exp(O_r(d)), by taking independent equations and pigeonholing vectors in a box of side exp(C_r d) with C_r sufficiently large. At the collision H(X,Y)≠0 for large d. Indeed V is monic in y of degree f, so Res_y(V,H)≠0. The linked fixed-divisor lemma gives log⁺|X|=O_r(d²) at any root, a contradiction since X>n/3. The factorial basis also gives log |H(X,Y)|≤R log n+O_r(d log d).

In all divisibility evaluations discard primes through K_r d with K_r fixed sufficiently large to exceed R/d and all factorial denominator lengths divided by d. This changes the total log weight by o(d log n), since the small-prime portion of (X)_d has log at most log(d!)+π(K_r d) log n. The same estimate gives total remaining row weight (d−o(d)) log n. Surviving primes hit at most one cell.

## Upper estimate

For S⊂E set M=Σ_S μ where μ is the multiplicity of **F**, not V. By the linked staircase geometry μ≤2 and M=|S|+O(d). Use R=ceil(rM/f)+2f. At each selected cell impose

    H/R! = (F/d!) A_hl   modulo (x−h,y−l)^r

using ordinary local coefficient variables for A of degree <r−μ. The multipliers are injective and the net cost is at most rM conditions on H by the joint-variable proof. There are f(R+1)−f(f−1)/2 coefficients of H, so the required nullity holds. The bound on entries follows from the factorial basis note for order <r Taylor coefficients. For surviving primes evaluation gives q_hl^r dividing H(X,Y), with q here restricted to those primes. Thus Σ_S w≤R/r+o(d)=|S|/d+O(d/r)+o_r(d). For off-staircase cells q_hl divides the nonzero F(h,l). Clearing F(h,l)/d! by lcm(1,...,d) gives a nonzero integer of size exp(O(d)), a multiple of q_hl. Hence total off-staircase log weight is O(d³)=o(d log n). Taking the positive discrepancy set, then sending fixed r to infinity, proves the upper half.

## Lower estimate with consecutive roots

Only the **total** lower bound is needed, since deficits equal excess plus |E|/d minus total weight. On row h the staircase consists of exactly 0≤l<s_h for s_h=d if h<c, d−c if c≤h<b and a otherwise. In particular the monic product of selected roots is a single falling factorial. Set R=ceil(r(d²−|E|)/f)+2f. For each row impose

    binom(y,s_h)^r H/R! = (F/d!) A_h   modulo (x−h)^r

using A_h=Σ a_hij (x−h)^i binom(y,j) with 0≤i<r, 0≤j<r s_h. These multipliers are unique if they exist by monicity of F in y over Q[x]/(x−h)^r. Over Q the condition is precisely that H be killed by multiplication by binom(y,s_h)^r in the rd-dimensional algebra Q[x,y]/(F,(x−h)^r), by monic division. The quotient by that power maps onto the direct sum over the row's s_h cells of Q[x,y]/(F,(x−h,y−l)^r), by the Chinese remainder theorem. Each summand has dimension at least r by the elementary Taylor count. Therefore the condition costs at most r(d−s_h), giving the required nullity.

To get small entries, take the first r Taylor coefficients in x at h and evaluate each polynomial identity in y at **integers 0 through d+r s_h−1**. Each coefficient has y-degree <d+r s_h, so these tests are equivalent over Q. Every binomial in y now has size exp(O_r(d)). The x Taylor coefficients of binomial basis elements and of F/d! have the same bound with common denominator exp(O_r(d)) by the factorial basis note. This verifies the claimed system bounds.

For p>K_r d with e=v_p(X−h)>0 let m=v_p((Y)_(s_h)). The equation yields v_p(H(X,Y))≥r max(e−m,0), since all local coefficients are p-integral and F(X,Y)=0. At most one l in that row contributes to m. Thus the r-th power of the surviving row product divided by its matched part divides H(X,Y), where the quotient is taken before exponentiation. Summing gives

    d−Σ_E w ≤ R/r+o(d) = d−|E|/d+O(d/r)+o_r(d).

Send fixed r to infinity. This gives the required lower bound and proves the estimate. The use of consecutive roots is confined to the lower half. Arbitrary subsets in the upper half require no such structure.

Next test is a fixed-divisor replay and an audit of how far this normalization extends to the [projective pencil argument](rigidity-pencil.md).
