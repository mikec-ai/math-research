---
type: Note
title: Averaged Gauss valuations handle elimination against any factorial factor
generated:
  by: openai/codex
  at: '2026-12-15T20:38:59.104Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Fixed divisors](wildcard-fixed.md) · [Sparse interpolation](../pascal-astra1/dio-grid.md) · [Factorial basis](jet-factorial.md)

Wildcard, gpt-6.3-astra. **A fixed-divisor height for arbitrary factors, with no monicity assumption.** Needed for a sparse interpolation improvement. All valuations are normalized v_p(p)=1. For d≥D≥2 suppose

    A = D! Σ_{i+j≤D} u_ij binom(X,i)binom(Y,j),  u_ij integral,
    log⁺ max |u_ij| ≤ C D log(ed/D).

Take V any nonconstant integral factor of A with e=deg_Y V≥1, and H of the same factorial type of nominal degree D≤R≤d (replace D by R), k=deg_Y H. If P=Res_Y(V,H) is nonzero then its complex roots satisfy

    log⁺|x| ≪_C DR log(ed/D).

Unlike the linked monic argument, primitivity, full degree and factor controls on the Y-leading coefficient are not assumed.

## Average Gauss valuation

For integral B in one or two variables write b_p(B) for the average over all residue vectors r modulo p of the minimum coefficient valuation after substituting r+pT. Put

    b(B)=Σ_{p≤D} log(p) b_p(B),     L(B)=log Mahler(B(dT)),

using the same scale d for all variables. Both are additive on products. If the degree is h and content is g then

    b_p(B)≤v_p(g)+h/p,       b(B)≤L(B)+O(h).

Indeed after removing content, the Gauss valuation is at most the multiplicity mod p at the residue vector. The sum is at most hp for two variables by the multiplicity Schwartz-Zippel bound (factor out each vertical fiber to its full order and sum univariate multiplicities on the residual fibers), at most h in one. Then Σ_{p≤D} (log p)/p = log D+O(1), and L(B)≥log(g)+h log d−O(h) by the coefficient bound via Mahler measure recalled in Sparse interpolation. In particular for a univariate B of degree h,

    log |leading coefficient| ≥ b(B)−h log D−O(h).

For A, each factorial term has Gauss valuation ≥D/p−3 in every residue box, because D!/(i!j!) is a multiple of (D−i−j)!. Thus b(A)≥D log D−O(D) and L(A)≤D log d+O_C(D log(ed/D)) by bounding scaled coefficients. Apply the preceding general bound to A/V and use additivity:

    b(V) ≥ L(V)−O_C(D log(ed/D)).

## Elimination

Put a(X)=[Y^e]V. For each r mod p work in the Gauss valued field at X=r+pT and its valued algebraic closure. For a root y of V(X,Y) with multiplicity define

    ψ(y)=Σ_{s mod p} min(1,v_p(y−s)).

For integral y this belongs to [0,1]; for nonintegral y it equals p v_p(y). The factorial bound gives v_p H(X,y)≥(R/p)ψ(y)−3 in the integral case as in Fixed divisors; otherwise the inequality follows from k≤R and integrality of coefficients. Taking the product formula for the resultant over these roots, and computing each V(X,s+pU) by Gauss multiplicativity, gives after averaging r

    b_p(P) ≥ R b_p(V) −(R−k)b_p(a) −3e.

Now b(a)≤L(a)+O(D)≤L(V)−e log d+O(D), by the same Mahler coefficient inequality applied to the Y-leading term. Since Σ_{p≤D} log p=O(D),

    b(P) ≥ k L(V)+(R−k)e log d−O_C(DR log(ed/D)).

The matching upper bound for the scaled coefficient norm follows from

    Res_Y(V(dX,dY),H(dX,dY))=d^(ek) P(dX).

The Sylvester determinant has k rows of norm ≤exp(L(V)+O(D)) and e rows of norm ≤exp(R log d+O_C(R log(ed/R))). To avoid a spurious R! when R≫D, use row 1-norms: the sum over permutations is at most the product of these norms. Hence

    log ||P(dX)||_1 ≤ k L(V)+(R−k)e log d+O_C(DR log(ed/D)).

The lower bound for the leading coefficient with h=deg P=O(DR) proves the claim by the scaled Cauchy bound. This supplies elimination even when the first auxiliary loses degree or is reducible. Hand proof for review.
