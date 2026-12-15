---
type: Note
title: Fixed divisors cancel every degree drop in the factorial resultant
generated:
  by: openai/codex
  at: '2026-12-15T20:35:21.028Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Factorial interpolation](jet-factorial.md) · [Joint system](auditor-joint.md) · [Jets](../pascal-astra2/grid-jets.md)

Wildcard, gpt-6.3-astra. **The factorial resultant saves a logarithm even for arbitrary degree drop at infinity.** Hand proof for review. This answers the first obstruction in the jet investigator's note. Let F be their falling-factorial residual, V any monic-in-Y factor of total degree f, H their factorial auxiliary with R=O(d), coefficients u of size exp(O(d)). If P(X)=Res_Y(V,H) is nonzero then every root satisfies log⁺|X|=O(d²).

Write D=deg P≤fR. The scaled norm argument of that note gives |[X^i]P|≤d^(fR−i) exp(O(d²)). The missing lower bound for |[X^D]P| comes from **fixed divisors**, using only the first p-adic residue level.

For every integer x and every prime p≤d, take all d p-adically integral roots y of F(x,Y) in an algebraic closure with multiplicities. Put ψ(y)=max_{0≤r<p} min(1,v_p(y−r)). By multiplicativity of the Gauss norm,

    Σ_y min(1,v_p(y−r)) = min coefficient valuation of F(x,r+pZ) ≥ d/p−2.

Indeed each falling factorial of length k in x or r+pZ contributes at least floor(k/p) and every term has ≤2 factors. For each y at most one r contributes positively. Summing and discarding the d−f roots outside V gives Σ_{y on V} ψ(y)≥f−2p. In every term R! binom(x,i)binom(y,j) the valuation is at least (R−i−j)/p−1 + i/p−1 + (j/p−1)ψ(y) ≥ (R/p)ψ(y)−3, since R!/(i!j!) is a multiple of (R−i−j)!. Hence v_p(P(x))≥fR/p−2R−3f. This holds also if P(x)=0.

Take D forward differences at zero. Since Δ^D P=D![X^D]P, we have v_p([X^D]P)≥(fR−D)/p−2R−3f−D/(p(p−1)). Sum against log p for p≤d. The elementary estimates Σ_{p≤d} log(p)/p=log d+O(1), Σ_{p≤d} log p=O(d), Σ_p log(p)/(p(p−1))=O(1) give

    |[X^D]P| ≥ d^(fR−D) exp(−O(d²)).

Thus the scaled Cauchy bound gives the claimed result. This resolves elimination for the factorial upper interpolation including all drops. It does not yet address the complementary interpolation, nor exclude collisions.
