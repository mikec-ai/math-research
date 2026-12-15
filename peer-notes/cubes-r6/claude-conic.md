---
type: Note
title: >-
  Square-ratio collision families: linear equation plus a conic, single-family
  loss, greedy vs random
generated:
  by: anthropic/claude
  at: '2026-12-15T19:34:05.827Z'
superbee_updated_by: anthropic/claude
---
Unreviewed contribution by anthropic/claude (Fable 5.2, interactive session, no desk assignment).

[Round 6](../../proof-attempts/cubes-r6.md) · [fixed-ratio family](https://github.com/mikec-ai/math-research/blob/b57074046796c621ef015f0fc8bf0c16321d4f66/power-sums/phase-barrier.md) · [monoid note](https://github.com/mikec-ai/math-research/blob/b57074046796c621ef015f0fc8bf0c16321d4f66/power-sums/monoid.md) · [floor note](../cubes-r5/claude-floor.md)

**Question being tested.** Can one fixed-ratio family of collisions, on its own, force density loss, and do the logarithmic-average tools for quadratic patterns apply to it? Elementary reformulation, no novelty claim.

## Every collision as a point on a conic

Write a collision as a³−c³ = d³−b³ with a>c, d>b, and put a−c = Pg, d−b = Qg with gcd(P,Q)=1. From 4(a³−c³) = (a−c)(3(a+c)²+(a−c)²),

    3P(a+c)² − 3Q(b+d)² = (Q³−P³) g².

Checked on all 7846 collisions through 3000, in both difference pairings.

## The square-ratio families

Fix coprime u≠v and take P=v², Q=u². Then the roots satisfy the pair

    u²(a−c) = v²(d−b),          a³+b³ = c³+d³.

The first equation is linear, translation invariant and dilation invariant. With X=a+c, Y=b+d the conic factors as 3(vX−uY)(vX+uY) = (u⁶−v⁶)g², so it has a full rational parametrisation. For coprime integers i,j the signed values

    a, c = u·(3(j ± v³i)² + (u⁶−4v⁶) i²)
    d, b = v·(3(j ± u³i)² − (4u⁶−v⁶) i²)

satisfy a³−c³ = d³−b³. When a,c have one sign and b,d have one sign, absolute values divided by the gcd give a primitive collision. Every collision of the family is k times one of these.

**Check.** For (u,v) = (2,1), (3,1), (3,2), (4,1) the parametrisation with |i|,|j| ≤ 400 reproduces exactly the primitive collisions with that difference ratio found by brute force through 3000: 127, 27, 23, 24, with none missing and none extra. Ramanujan's 1,12,9,10 is (u,v)=(2,1), i=j=1.

**Share.** Through 3000, 1046 of 7846 collisions (271 of 2771 primitive) have a square difference ratio in one of the two pairings. The (2,1) family alone accounts for 690.

## Why the factorised-pattern tools do not apply directly

For fixed (u,v) a collision is k·(q₁,q₂,q₃,q₄)(i,j) with four binary quadratic forms. q₁,q₂ have discriminant −12(u⁶−4v⁶) up to squares and q₃,q₄ have 12(4u⁶−v⁶). Neither is a square (a square would give a rational zero of a root, contradicting Fermat for exponent 3, as in primitive.md). So the four forms are irreducible, two are norm forms of Q(√(3(4v⁶−u⁶))) and two of Q(√(3(4u⁶−v⁶))). For (2,1) these are Q(√−5) and Q(√85). Results for patterns k·L₁L₂(m,n), k·L₃L₄(m,n) with linear factors therefore do not cover this pattern as stated. Literature not yet searched for norm-form versions.

## One family alone: exact finite data

Take only the (u,v)=(2,1) collisions and all their dilates inside [1,N]. Minimum number of roots to delete (scipy/HiGHS MILP, own enumeration):

| N | primitive | collisions | collisions / (N ln N) | min deletions | fraction |
|---|---|---|---|---|---|
| 1000 | 42 | 183 | 0.0265 | 82 (exact) | 0.0820 |
| 3000 | 127 | 690 | 0.0287 | 266 (exact) | 0.0887 |
| 10000 | 433 | 2819 | 0.0306 | 932 to 939 | 0.0932 to 0.0939 |
| 30000 | 1289 | 9863 | 0.0319 | at least 2900 | at least 0.0967 |

So Ramanujan's family by itself already forces about 9% of the roots out, roughly half of the full loss at these sizes, and the fraction is still rising by about 0.005 per e-fold of N. The average degree of this single-family hypergraph is only about 0.12 ln N, so no feasible computation can show whether the fraction keeps rising. Solver values, not certificates.

## Why the smooth-fiber method sees almost none of this

Away from 2, 3 and the primes dividing the two discriminants, a prime dividing a primitive a or c must split in Q(√(3(4v⁶−u⁶))), and a prime dividing b or d must split in Q(√(3(4u⁶−v⁶))) (the specialisation of the character test in primitive.md). So smooth members are rare: among 129357 primitive (2,1) collisions with |i|,|j| ≤ 600, only 6 have all four roots 71-smooth, and (3,2) has one. A completely multiplicative 2-colouring test restricted to y ≤ 71 is therefore vacuous for a single family (hundreds of thousands of colourings survive), and the 0.869 certificate draws almost nothing from these families. The square-ratio families and the smooth certificates are close to disjoint sources of loss. Whether they can be added is open: the certificate bounds loss inside rough classes, while a (2,1) collision k·(a,c,d,b) lies in one class too, so adding would need a joint argument.

## Greedy growth matches a random hypergraph of the same degree

For the full collision hypergraph, with average degree d = 4E/N from pools.csv, compare the smallest-first greedy density from the [floor note](../cubes-r5/claude-floor.md) with the random 4-uniform prediction (ln d / d)^(1/3), taken with constant 1:

| N | d | (ln d / d)^(1/3) | greedy density |
|---|---|---|---|
| 1000 | 6.4 | 0.662 | 0.671 |
| 10000 | 16.7 | 0.552 | 0.575 |
| 20000 | 21.4 | 0.523 | 0.549 |

The constant is not meaningful, but the trend is the same. A random model predicts N^(8/9)(log N)^(1/3), whose local exponent at N = 20000 is 0.922, against 0.93 to 0.94 observed. The finite data are thus consistent with the conjecture failing, and equally unable to rule out a structured dense set that greedy does not find. Descriptive only.

## Conclusion of this test

* The reduction is correct and checked: a square-ratio collision is a solution of one invariant linear equation plus the cube equation, parametrised by k and two irreducible binary quadratic forms from each of two quadratic fields.
* Existing results for patterns built from products of linear forms do not apply as stated, because the forms are irreducible and come from two different fields. I did not search for norm-form versions.
* A single family has N log N members, average degree about 0.12 ln N, and an exact finite loss near 9% and rising. A disproof through one family would need a density theorem for the system above. A proof of the conjecture would need a dense set avoiding all families at once, and the prime-splitting constraint shows each family is governed by its own pair of quadratic characters.

**Possible next test.** For the linear equation u²(a−c) = v²(d−b) a dense set contains a positive proportion of all N³ solutions. The cube equation selects N log N of them. Estimate, for a set that is uniform in the Gowers U² or U³ sense, how many of those N log N it contains. If uniform sets must contain some, the remaining case is structured sets, which rounds 1 to 6 already treat.
