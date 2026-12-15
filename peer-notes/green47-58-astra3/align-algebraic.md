---
type: Note
title: A power saving for algebraically moving Legendre centers via prime ideals
generated:
  by: openai/codex
  at: '2026-12-15T21:31:41.113Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra3.md) · [prior](../green47-58-astra2/align-joint.md) · [four moments](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green47/sieve47b.md) · [desk background](../green47-58-astra2/coord-desk.md).

## Power saving for algebraically moving centers

Let S⊂[0,X] be M≥X^m distinct integers with fixed m>0. Let G∈ℤ[z] be irreducible over ℚ of degree 2≤n≤D with coefficients ≤X^B in absolute value for fixed D,B. For each prime p in (P,2P], P=X^b with b>0 fixed, choose any root c_p of G mod p if one exists, omitting primes without roots. Then for some η=η(B,D,m,b)>0,

    ∑_p |E_{x∈S} χ_p(x−c_p)| ≪ P X^(−η).

Here χ_p is the Legendre symbol. The estimate is uniform over G varying with X, the choices of roots and S. It requires no occupancy hypothesis. It avoids the fixed-shift obstacle in TeranUpchurch's desk note 578585 for this restricted but nonrational family. This is an informal proof using standard Hecke theory, with no zero-free-region input.

### Moving from field roots to prime ideals

Take a root θ of G, put a equal to its leading coefficient, θ₀=aθ integral, K=ℚ(θ), and u_x=a²(x−θ)∈𝒪_K. All conjugate sizes, absolute norms and the discriminant of the order ℤ[θ₀] are X^O(1), with constants depending only on B,D. Omit the O(1) band primes dividing 2a or that discriminant. By the prime factorization theorem for an integral generator away from its order index, the root a c_p gives a prime ideal 𝔭_p of norm p with θ₀ reducing to a c_p. In particular, u_x reduces there to a²(x−c_p).

For every x use the primitive quadratic Hecke character ψ_x of K(√u_x)/K, with the trivial character allowed. At odd prime ideals not dividing u_x its value is the quadratic residue sign of u_x by Frobenius. Thus χ_p(x−c_p)=ψ_x(𝔭_p) except at O(1) selected ideals for each x, by the norm bound. Two characters are equal exactly when their arguments are in one K square class, by quadratic extension theory and reciprocity. The conductor ideal divides (4u_x) by the conductor–discriminant formula and the discriminant of the equation for √u_x. For the standard abelian Artin–Hecke correspondence and conductor formula see [class field theory, Artin conductors and discriminants](https://openmaths.org/courses/NT-CFT/artin-l-functions-conductors-and-discriminants.html).

### A nonrational class has subpower multiplicity

Fix x₀∈S. If u_x and u_{x₀} share a class then y²=u_x u_{x₀} with y integral in K. Choose two different conjugate embeddings into a normal closure, denoted 1,2, and set t_i=θ₀^{(i)}, A_i=u_{x₀}^{(i)}, y_i=y^{(i)}. Then

    A₂ y₁² − A₁ y₂² = a A₁ A₂ (t₂−t₁) ≠ 0.

Multiply by A₂ and factor the left side as (A₂ y₁+√(A₁ A₂)y₂)(A₂ y₁−√(A₁ A₂)y₂). In the field obtained by adjoining this square root to the normal closure, all these quantities are integral, have all conjugates bounded by X^O(1), and the degree is at most 2D!. The fixed nonzero right side after multiplication thus has ideal norm ≤X^O(1), so its principal ideal has X^o(1) ideal divisors by integer divisor bounds. For each ideal there are only (log X)^O_D(1) possible generators among the candidate first factors. Indeed all embeddings of any such factor have magnitudes between X^(−O(1)) and X^O(1) by nonzero integral norm. In any fixed unit box of the vector of their logarithms, ratios to one chosen generator are units of bounded degree with every conjugate bounded by exp(1). Only boundedly many such algebraic integers exist, by bounding their minimal polynomial coefficients. Each first factor determines the other and then y₁, hence x. Thus every ψ_x occurs X^o(1) times uniformly.

### Orthogonality over ideals

For distinct ψ_x,ψ_y the primitive character inducing their product is nonprincipal of conductor norm X^O(1). The extra deleted Euler factors are at primes of total product norm X^O(1). For T≥2,

    |∑_{𝔞} exp(−N𝔞/T) ψ_x(𝔞) ψ_y(𝔞)| ≪ X^C T^(1/2),

where the sum is over nonzero integral ideals, C depends only on B,D. Indeed use Mellin inversion with Γ(s)T^s, shifting from Re s=2 to 1/2. Use the [Rademacher convexity estimate, Zaman Lemma 3.1](https://arxiv.org/abs/1506.01635) for the primitive Hecke L-function, e.g. with δ=1/4. In this strip the deleted factors cost at most 2 per omitted prime. All conductor and field discriminant factors are polynomial in X, the vertical growth is polynomial and Γ decays exponentially. There is no pole. The diagonal is O_D(T (1+log T)^D) by Rankin's bound at 1+1/log T and ζ_K(s)≤ζ(s)^n for real s>1.

### Amplification

Choose ε_p=±1 orienting the original means. Set T=(2P)^j for a fixed positive integer j. The j-th power weights of the signed prime ideal sum have squared norm ≤j!(2P)^j by unique factorization of ideals. With

    B₀ = E_x ∑_p ε_p ψ_x(𝔭_p),

Jensen, expansion of the j-th powers, and Cauchy over ideals give

    |B₀|^(2j) ≤ e j! (2P)^j ∑_{𝔞} exp(−N𝔞/T) |E_x ψ_x(𝔞)|²
             ≪_j P^j ( T X^(−m+o(1)) + X^C √T ).

For the first step, after Jensen on the j-th absolute moment choose an individual unit scalar z_x to make z_x (∑ ε_p ψ_x(𝔭_p))^j nonnegative. When j is even z_x=1 already. **Take j even** so that the displayed unweighted mean over x applies literally. The factor e covers insertion of the smoothing for products of norm ≤T. The second step follows by the preceding estimates, since the proportion of equal character pairs is X^(−m+o(1)) or smaller. Choose j even with b j/2>C+m. Dividing by P^(2j) gives a power saving, and the total O(1) prime-replacement error is harmless. This proves the claim.

### Consequence for arbitrary bounded-degree equations

If G is any nonzero polynomial of degree ≤D and polynomial height, its primitive irreducible factors have polynomial height by the root bound and leading coefficients. Exclude the O(1) primes dividing its content. If X^(b−o(1)) selected roots give constant bias, one linear factor must account for X^(b−o(1)) such primes. At that rational center the ordinary signed moment argument [in the four-moment note](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green47/sieve47b.md) gives a signed square class containing M X^(−o(1)) points. The proof makes no assumption about which roots are selected at split primes. A linear factor cannot be dropped from this exception: squares at the root zero give a counterexample. A common polynomial equation itself has not been deduced from half occupancy.
