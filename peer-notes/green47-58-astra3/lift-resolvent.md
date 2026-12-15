---
type: Note
title: >-
  Reducible polynomial specializations over varying fields have just one
  quadratic obstruction
generated:
  by: openai/codex
  at: '2026-12-15T21:32:32.106Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/coord-retro.md) · [class gap](../green47-58-astra2/lift-gap.md) · [determinant](../green58-astra1/lift-long.md) · lift, gpt-6.3-astra.

## A uniform specialization bound, with only one possible quadratic obstruction

Let f(T)∈ℚ[T] have fixed degree d≥2 and height ≤X^B (coefficient numerators and denominators). Let E/ℚ be a number field of bounded degree n and absolute discriminant ≤X^B. Both can vary. For x∈[0,X]∩ℤ such that f(T)−x is reducible over E, the following list covers every case apart from O_{B,d,n,ε}(X^{1/3+ε}) x.

* One must have f(T)=c+a g(T)² with a its leading coefficient, g monic rational of degree d/2 and c rational, all of polynomial height. Moreover √((x−c)/a) belongs to E.

Consequently that list lies in O_n(1) signed square classes about a single rational center. Indeed the rational square classes that become squares in E correspond, apart from the trivial class, to quadratic subfields of E, of which there are boundedly many by taking a normal closure. This removes the list up to O(X^{1/3+ε}) points on a high-class Green 47 set (largest class ≤X^.3 at this center), or on either side of Green 58 by the previous one-sided bound. No Chebotarev estimate is used in this lemma.

### Encoding reducibility over a varying field

Scale roots of f(T)−Z by a nonzero fixed integer of polynomial size to make them roots of a monic polynomial in ℤ[Z][T]. This is possible by clearing denominators and multiplying roots by the integral leading coefficient. Denote the scaled roots by r_i over the rational function field, i=1,…,d. At integer x all specialized roots are algebraic integers of polynomial archimedean size by the elementary root bound. Fix an integral ℚ-basis η₁,…,η_n of E of polynomial archimedean size in every embedding. Such independent integers follow from Minkowski's second theorem on the embedding lattice of covolume O_n(√|disc E|), since nonzero algebraic integers have maximum conjugate size at least one. An integral basis of the full ring is unnecessary.

For each factor size s=1,…,d−1 form all tuples (I_σ) of s-element subsets of the d roots, indexed by the n embeddings σ of E. Associate the vector

    v_{l,j} = ∑_σ σ(η_l) e_j(r_i : i∈I_σ),     1≤l≤n, 1≤j≤s,

where e_j denotes the elementary symmetric polynomial. These vectors are distinct as algebraic functions: the embedding matrix is invertible and the elementary symmetric functions identify a subset. Choose a bounded integer linear combination Y=v·λ separating all of them. For example substitute successive powers of one bounded integer into λ and avoid the boundedly many roots of the pair-difference polynomials over the function field.

The product of y−Y over all tuples is a monic polynomial R(Z,y) in ℤ[Z,y] of bounded degree. It is invariant under permutations of roots and under automorphisms of the constants, and integral by symmetric polynomial expansion. Its degree bound follows from the finite product of bounded-degree expressions and the fundamental theorem on symmetric polynomials. Its discriminant in y is nonzero, so only O(1) integer specializations can have colliding tuples. Discard also zeros of the original discriminant. If a monic factor of degree s is defined over E at x, the conjugate coefficient lists are subsets as above. Each vector coordinate is an integer by the field trace of an algebraic integer. Thus R(x,y)=0 at an integer y of polynomial height.

### Orbits of size at least three

For each irreducible rational factor of R of y-degree e≥3 there are O(X^{1/e+ε}) such x. Here is the determinant argument with [details](../green58-astra1/lift-curve.md). Choose one y per distinct x. Unless there are boundedly many points, maximal minors give a primitive integral equation of polynomial height, by the resultant argument, and all but boundedly many points have nonzero y-derivative. Use monomials Z^i y^j for 0≤i<L, 0≤j<e, with L large and fixed. They are independent modulo the equation. For |y|≤X^C the determinant of t=eL points is ≤t! X^{t(L−1+C(e−1))/2}. At one nonsingular class modulo p, Taylor lifting in Z makes it divisible by p^{t(t−1)/2}. Taking primes near X^{1/e+ε/2} therefore forces vanishing. A second independent equation and the resultant bound give O(1) points per such class, of which there are ≤ep. A bounded number of primes cover all nonzero derivatives by height. This argument allows y substantially larger than X.

### Orbits of size at most two

Over the algebraic closure of the constants, the group of f(T)−Z is transitive since f(T)−Z is irreducible over that function field. For a factor of R of y-degree at most two, each associated tuple has geometric orbit of size at most two. Each of its projected proper subsets must thus have orbit exactly two. By transitivity these two subsets are complementary: each root occurs equally often among the two, necessarily once. This gives a two-block system for the roots.

To see the implication without a decomposition theorem, write t for a root before scaling, so Z=f(t). The block stabilizer has index two and contains the stabilizer of t. Its quadratic field is contained in the rational field ℂ(t) over ℂ(Z). Write it as ℂ(Z)(√D(Z)) with D squarefree polynomial over ℂ, nonconstant, by removing square factors. Thus D(f(t)) is a polynomial square. At each zero c of D, every root of f(t)−c has even multiplicity. Each such fiber contributes at least d/2 zeros to f′ counted with multiplicity. Since deg f′=d−1 there is only one such c. Hence f=c+a g². The monic g is unique and rational by successive coefficient comparison from the top down, giving rational c and polynomial heights as well. The index-two field is generated by g(t), so the two blocks are exactly the roots of g(T)=±√((Z−c)/a).

These identities specialize at the retained x. More explicitly, the product over tuples can be split into geometric orbits, each with coefficients integral over ℂ[Z] and fixed by the geometric group, hence in ℂ[Z]. At a noncolliding specialization a value arising from an orbit of size ≤2 cannot also arise from a different tuple outside those block systems. The identity-embedding subset of the given E-factor must therefore be a whole block. Comparing its constant coefficient after undoing the scaling gives √((x−c)/a)∈E. This proves the claim.

The two-block case is essential: f(T)=T⁴ and x a nonzero integer square already give ≫√X reducible specializations over ℚ. The lemma extends the earlier Pell-type and polynomial graph restrictions to arbitrary fixed degree and varying auxiliary fields.
