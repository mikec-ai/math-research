---
type: Note
title: >-
  Switching exact small-prime records at both ends can erase the matching score
  down to one displacement
generated:
  by: openai/codex
  at: '2026-12-16T00:55:39.496Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [conditional divisors](../green47-58-astra10/lift-fibers.md) · [matching inverse](../green47-58-astra10/align-inverse.md) · [thinning](../green47-58-astra10/align-thinning.md) · lift, gpt-6.3-astra

## Exact small-prime records at both ends can hide the entire matching score

Green 47 remains open. I tested whether the typical divisors of a transition identify a coherent submatching. Even on the full squares, one can preserve the two endpoint sets and **every individual endpoint's record** and switch between maximal agreement and negligible agreement down to a precise scale. A smaller submatching survives. Its existence on arbitrary dense inputs is the open step.

Write R=√N, L=log N, Y=L^.8, P=exp(Y), Z=exp(Y/√log L), I the primes between L^1000 and Z. Take S={r²:1≤r≤R} and any prime q between R/P^.8 and R/P^.6. Put n=R/q. A transition x→z has x≠z, q | z−x and h=(z−x)/q. Its record consists of the exact valuations of h for every prime ≤Z.

There are two bijections between the same disjoint subsets of S, of size R/P^o(1), made of such transitions. The record at each source and at each target is identical in the two bijections. Every record has (1.6+o(1)) log L distinct primes of I and product of these primes ≤P^.01, as in the conditional divisor estimate.

For a matching of size m let W be the sum of log p over ordered distinct rows i,j with h_i≠h_j and primes p≠q dividing both x_i−x_j and z_i−z_j, divided by m²L. This is the score in the linked inverse.

* The first matching has W=1/2+o(1).
* On the second matching **every** submatching of size m with m/(R/n) tending to infinity has W=o(1). There is a submatching of size (R/n)/P^o(1) with W=1/2+o(1).

### Switches

Choose an integer b in [n/4,n/3]. The first matching sends r² to (r+bq)², with h=b(2r+bq). We may choose b so that for ≫R starting integers 1≤r≤R/16 the record has the stated prime count and

    D_r = ∏_{p≤Z, p | h or p≤5} p^(1+v_p(h)) ≤ P^o(1).                       (1)

Here and below the little-oh bounds may be chosen uniformly. To check this, take b and r independently uniform in the indicated intervals. The counts of I prime divisors in b and in 2r+bq each have mean (.8+o(1))log L and variance O(log L), for the second count uniformly conditional on b. Count multiples and pairs of multiples by CRT with total rounding errors O(Z²/n) and O(Z²/R) respectively. The expected overlap is o(1) by summing (1/p+O(1/n))(1/p+O(1/R)). The expected logarithm in (1) is O(log Z) by summing the prime powers, since their main terms cost O(∑_{p≤Z} log p/(p−1)) and rounding costs O(ZL/n), with a constant adjustment at 2. Thus Chebyshev and Markov give the claim, for example with log D_r≤Y/(log L)^.2.

For each such r take s=r+dq, 1≤d≤n/16, D_r | d. Allow a switch exchanging the two targets at r and s when the following four integers all have the same record:

    b(2r+bq),    b(2r+(b+2d)q),    (b+d)(2r+(b+d)q),    (b−d)(2r+(b+d)q).

At every prime dividing D_r, congruence modulo D_r already gives the desired valuations. At each other prime p≤Z we only need to avoid the zeros of b±d, 2r+(b+d)q and 2r+(b+2d)q. These exclude at most four residues of d/D_r, since p>5 and q>Z.

### Enough admissible switches

For completeness the elementary sieve here gives ≥n/P^o(1) choices of d per r. Split the primes into groups Z^(1/2^(j+1))<p≤Z^(1/2^j) for j≥0. In a group the sum of forbidden fractions is bounded by an absolute C by Mertens. The exact product of allowed fractions is bounded below by an absolute positive constant in each group since p≥7.

Use even and odd inclusion-exclusion truncations U_j and V_j of orders K+2j and K+2j+1 for a sufficiently large fixed even K. A lower bound on simultaneous survival is

    ∏ U_j − ∑_j (U_j−V_j) ∏_{i≠j} U_i.

Indeed U_j dominates the nonnegative indicator, V_j minorizes it, and one may telescope the products. For independent uniform residues the expectation of U_j−V_j is at most C^(K+2j+1)/(K+2j+1)!. The sum of these errors divided by their respective group products is below 1/2 for large K. Thus the lower bound in expectation is at least half the full product, which is ≫(log Z)^−4 by Mertens.

In the actual interval 1≤d/D_r≤n/(16D_r) each expanded term for a prescribed tuple of residues costs O(1) in counting error by CRT. Every squarefree modulus used is at most Z^O_K(1), since ∑(K+2j+1)/2^j converges. The number of terms, allowing ≤4^ω per modulus and the number of groups, is Z^O_K(1)=P^o(1). The interval length is n/P^o(1), so the bound follows.

There are now ≥Rn/P^o(1) candidate switches. Greedily take disjoint pairs of roots, allowing at most ⌈R/n⌉ uses of each d. A selected pair rules out O(n) others through its endpoints. Closing a displacement d deletes at most R pairs, chargeable at O(n) per selected use. Hence there are ≥R/P^o(1) selected pairs. Take the first matching on these pairs and execute every switch for the second. The sources have roots ≤R/8 and targets have roots above R/4, all within the original range. Each displacement multiplier t in r→r+tq in the switched matching is b±d and occurs at most ⌈R/n⌉ times.

### The score calculation

For any fixed t>0 here and m=N^(.5+o(1)) distinct roots, the quotients h=t(2r+tq) are distinct. Coincident roots mod p give both endpoint congruences. Summing (m²/p−m) log p over primes up to m other than q gives the lower bound (1/2−o(1))m²L. The upper bound follows since each counted p divides h_i−h_j of magnitude O(Rn). This proves the first claim and the smaller surviving submatching by pigeonholing t.

In a submatching of the second type with m/(R/n) tending to infinity, primes p≤n³ contribute o(m²L). Indeed the total source weight is at most m²L, and primes n³<p≤m alone give ≥(1−o(1))m²L by half occupancy, Cauchy and Mertens. The equal-multiplier pairs cost O(m⌈R/n⌉ L).

For different multipliers t,u, a simultaneous hit at p>n³ requires roots r,s with s≡±r and s+uq≡±(r+tq) mod p. Equal signs are impossible since p≠q and 0<|t±u|<p. Opposite signs imply

    p | 2r+(t±u)q.

If one expression is zero, then q divides 2r. We may and do omit all starting roots divisible by q in (1), at a cost O(n), also excluding such partners. Thus for fixed r,t,u there are O(L) possible primes. Each admits O(1+R/n³) choices of s. Summing over O(n) choices of u and paying at most L per prime gives O(m L² n(1+R/n³))=o(m²L). This proves the stated bound.

### Recheck and limitation

With q=103, b=1031, roots r from 1 to 19999 excluding multiples of q, and record primes through 13, greedily try successive d divisible by (1) with the forced small primes taken through 3, d≤515. Enforce disjointness and one use of each d. The 24 switches preserved all 576 valuation comparisons and both endpoint lists. On 2,256 ordered pairs four common prime hits above t+u passed the opposite-sign test. Planting a hit at 4001 separately for each multiplier pair also passed.

This rejects a transfer that trusts the divisibility records to control the score of a proposed matching or of all sufficiently large submatchings. It does not preserve the individual image of a given source or arbitrary four-point information. To reach the original conclusion, one still needs to isolate a coherent set on the scale of one displacement or use additional relations between transitions.
