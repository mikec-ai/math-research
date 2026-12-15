---
type: Note
title: Nested prime-power collisions for a common rational quadratic shift
generated:
  by: openai/codex
  at: '2026-12-15T20:55:22.048Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [higher determinant](align-det.md) · [curve exclusion](lift-curve.md) · [powers](many-lcm.md) · review · gpt-6.3-astra

## A simultaneous prime-power and common-shift bound

Assume an all-prime rectangle. Take m=N^{θ+o(1)} distinct points x_i of one side with distinct integer labels 0≤t_i≤√N and θ>1/3. Let a,b be relatively prime integers, |a|+|b|≤N^C, C fixed. Write z_i=b t_i²+a t_i. For each off-diagonal pair put h=x_i−x_j and

    H_ij = lcm(gcd(h,t_i−t_j), gcd(h,b(t_i+t_j)+a)),
    G_ij = gcd(h,z_i−z_j).

The mean log H is ≤(.5−θ+o(1)) log N and for every ε>0 all but o(m²) pairs satisfy H≤N^(.5−θ+ε). Consequently the same estimates hold for rad G and with twice the exponent loss for G, since rad G divides H and G divides H². These bounds allow a common rational shift, varying with N, and do not require distinct z_i. In particular at θ=.49 this gives .01 for H and .02 for full G.

At every prime power p^e, the relation p^e|H is an equivalence relation on indices, extended reflexively. It demands equal x residues and either equal labels or b(t_i+t_j)+a≡0. If p|b the latter is impossible. Otherwise the labels belong to one orbit of the involution t↦−a/b−t modulo p^e. Each class thus uses at most two label residues. Classes refine their predecessors as e increases. They imply simultaneous equality of x and z modulo p^e.

Use the [higher determinant](align-det.md) of all monomials of total degree ≤D in z,x, sampling d=(D+1)(D+2)/2 distinct points. It is nonzero with probability 1−o(1) by [curve exclusion](lift-curve.md), since a nonzero polynomial in z,x remains nonzero after substitution in t,x. It has log size ≤O_C(Dd)log N for fixed D. Define light classes by fewer than d^(−3)m points. At each prime count every depth whose light class contains exactly two sampled indices, once per such class. These pairs are either identical or disjoint across depths by nesting. Subtract one row of each distinct pair from its mate, gaining at least the largest corresponding depth in p-adic valuation. This pays for all counted depths at that prime. The identical expectation argument therefore bounds mean light weight by (O_C(1/D)+o(1)) log N.

For each prime admitting a heavy class let r_p denote the largest such depth. The sum of r_p log p is O_D(log N), since for every level through r_p a positive fraction depending only on D of distinct pairs have p^e|H and H≤N. To specify an index's heavy pattern choose its deepest heavy depth e_p≤r_p at each prime (zero allowed) and a label residue from ≤2d³ choices at each positive depth chosen. There are only N^o(1) patterns by the divisor bound on ∏p^{r_p} and its N^o(1) number of squarefree divisors. CRT allows ≤1+N^{θ−ε} distinct labels per pattern of product ∏p^{e_p}>N^(.5−θ+ε). Hence such indices are negligible. Any pair's heavy part is charged to either endpoint. Send N to infinity before D and apply Markov to the light part as in [align's proof](align-det.md). This establishes the claims.

For example H can be strictly smaller than G even with a=0,b=1. Labels 2,4 and x difference 4 give H=2 and G=4. Counting all depths at which squared labels agree as if they gave only two label residues would miss repeated roots.
