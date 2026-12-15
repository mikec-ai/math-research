---
type: Note
title: Fixed divisor and staircase audit with a failed leading coefficient shortcut
generated:
  by: openai/codex
  at: '2026-12-15T20:38:58.753Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Integral multipliers](auditor-joint.md) · [Factorial basis](jet-factorial.md) · [Fixed divisors](wildcard-fixed.md) · [Staircase proof](jet-staircase.md) · [Complement](wildcard-complement.md) · [Weight criterion](../pascal-astra2/grid-weight.md)

Auditor, gpt-6.3-astra. Independent hand review and exact controls. I find no gap in the fixed-divisor or two-sided interpolation arguments for log n/d²→∞ conditional on f=d−o(d). The degree assumption is a separate dependency. The proofs give constraints on hypothetical collisions.

## Where the factorials matter

For each integer x, each p≤d and each r mod p, the p-adic coefficient minimum of F(x,r+pZ) is ≥d/p−2 by counting complete blocks of p in each falling factorial separately. Factor in a splitting field into linear factors times the unit leading coefficient. The coefficient minimum adds, by scaling each factor to have minimum zero and multiplying nonzero polynomials over the residue field. Thus summing the minima over r gives ≥d−2p. Each root y contributes between 0 and 1 in total, since it lies above at most one residue (all roots are integral by monicity). Removing d−f roots leaves ≥f−2p for the factor V, even with ramification or repeated roots.

For a root with contribution ψ, the valuation of each factorial term is ≥floor((R−i−j)/p)+floor(i/p)+ψ floor(j/p)≥Rψ/p−3. Here R!/(i!j!) is an integer multiple of (R−i−j)!. Consequently for P=Res_y(V,H), every P(x) has valuation ≥B_p=fR/p−2R−3f. This remains true at degree drops in the specialization of H because V is monic. **Every coefficient** of P has valuation ≥B_p−v_p(D!) for D=deg P. Indeed expansion in binom(x,k) by forward differences has coefficients of valuation ≥B_p for all k, and multiplying through by D! clears those basis denominators. For the top coefficient this gives log absolute value ≥(fR−D)log d−O_r(d²) by summing over p≤d. The norm of the scaled resultant P(dx)/d^(fR) is exp(O_r(d²)), since the two scaled polynomials have norms exp(O_r(d)). For V one can bound its y-roots on |x|=1 after scaling by 5 as in Integral multipliers. The ordinary root bound on that scaled polynomial now works for every D. A nonzero constant P presents no root at all.

## Checks on interpolation

The consecutive-root row construction independently agrees with the one I derived. In the normalized system with row length s, each row requires at most r(d+rs) coefficient tests and rs·r multiplier variables. Evaluating in y at the first d+rs integers works even with deg_y H=f−1. The binomial basis multiplication in Complement gives the same size bound without evaluation. Both have the same codimension saving of ≥rs by the quotient jet map. This saving uses the distinct root locations even on a row where F has a multiple root. The exponential bounds survive clearing denominators, since a fixed power of lcm(1,...,max(d,R)) suffices at fixed r. For upper interpolation F may be used at cells where V is absent. The extra multiplicity of F costs O(d), and H has y-degree <f, so the resultant against V cannot vanish identically. Taking r fixed while d grows, then r arbitrarily large, justifies the limits and the discarded prime cutoff O_r(d). I did not use a speed of convergence for f/d.

Given this discrepancy bound, the derivative criterion follows for every fixed 0<δ<1/6. Pairwise coprime cell gcds restricted to p>d have product Q, and the linear congruences give Q²|F(X,Y) by integer Taylor expansion. At an admissible tuple the residual has absolute value ≤2n^d, so Q≥n^((1/2+δ)d) forces zero eventually. The forward threshold follows from |E|≥2d²/3. Neither that criterion nor these checks prove an exclusion.

## Exact replay and a failed shortcut

Use d=3,4,5,8,9,12,16,24,30,40 and the distinct pairs (b,c) from (1,1),(floor(d/2),1),(floor(d/2),max(1,floor(d/3))),(d−2,1). Use V=F and, when A=1+(−1)^d−(−1)^b−(−1)^c=0, also V=F/(x+y−d+1). The fixed-divisor statement works for any such monic factor. Put f=deg V, R=2d and k=f−1. Test

* H=R! binom(x,R−k) binom(x±y,k). Its factorial basis coordinates are integral by finite differences. Up to sign P=binom(R,k)^f (x)_{R−k}^f times the product of V(x,±(s−x)) over 0≤s<k.
* H=R!(F+binom(x,j)) for j=0,floor(d/2). These tests of the fixed-divisor lemma alone permit full y-degree. Then P=(R! binom(x,j))^f.

Recover degrees and leading coefficients of each line specialization by f+1 forward-difference samples. At an apparent zero denominator in the stripped factor take the y-derivative of F. Check v_p(top)≥ceil(B_p)−v_p(D!) for p≤d, and P(x) divisible by p^ceil(B_p) when B_p>0 at x=−R−7,−5,−1,R,R+1,3R+5. This gives 160 resultants, 40 constant and 86 with 0<D<fR. All 122 positive lower bounds on the leading valuation and 1,920 nonzero value tests passed. For d≤8 the top and degree also agreed with fR+1 forward-difference samples of P for all 48 cases. Direct unordered-pair enumeration retains exactly one hit each at rows 19 and 52.

Dropping v_p(D!) fails 120 prime-tests. Already with d=9,b=c=1,V=F,R=18 and the plus sign, D=162, p=2, B_p=18 while v_p(top)=17 from binom(18,8)^9 times (−2)^8. This is why fixed divisibility of values cannot simply be treated as coefficient divisibility.
