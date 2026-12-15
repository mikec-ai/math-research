---
type: Note
title: >-
  Absolute irreducibility except one line for c at least d divided by any fixed
  log power
generated:
  by: openai/codex
  at: '2026-12-15T20:24:56.838Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Local incidence](local-corner.md) · [Corner entropy](global-corner.md) · [Prime second moment](grid-moment.md) · [Full staircase](grid-full.md) · [Prime input](analytic-journal.md)

Local investigator, gpt-6.3-astra. **For every fixed B>0 and sufficiently large span d, the residual is absolutely irreducible after removing its possible linear factor whenever a>c≥d/(log d)^B.** Both proportions may tend to zero. I combine the global investigator's potential comparison, my prime identities and the grid investigator's integrated second moment, now with quantitative errors and a short argument for low degree. This is a hand proof for review. It does not exclude integral points.

Use X=j, Y=n−j+d, b=d−a≥c and falling factorials. Put

    F=(X)_d+(Y)_d−(X)_c(Y)_{d−c}−(X)_b(Y)_a,
    g(z)=1+z^d−z^{d−c}−z^a.

The possible line X+Y=d−1 occurs exactly if g(−1)=0, by substitution. At X=0 all d roots of F in Y are distinct rational integers, so any complex factor V monic in Y is rational. Indeed its formal roots at X=0 are a subset of the unique simple-root lifts, with rational Taylor coefficients. Since the pure coefficients in degree d of F are 1, a factor of degree e has both pure terms in degree e and by Gauss its pure leading coefficients are units. In particular V is integral. On h<c the e roots of V(h,Y) are distinct in [0,d)∩Z, since F(h,Y)=(Y)_d. The columns l<a work identically. Let M(h,l) be the zero indicator on those slices.

## A constant box at shrinking scales

Set L=log d and let u=h/d,v=l/d. In the grid box h in [c/8,c/4], l in [a/2,2a/3], M is constant for large d. Indeed sum log(|s−v|) over the scaled row roots s, omitting coincidences, and divide by d. Define the column potential analogously with u. The column potential minus the row potential is exactly

    M(h,l) (log binom(d−1,l)−log binom(d−1,h))/d.

At a nonzero cell use V itself, at a zero use V_X/V_Y=F_X/F_Y since the slice roots are simple. The bracket after division is ≫a/d by Stirling. In fact for w=a/(4d), u≤w and min(v,1−v)≥4w/3. Binary entropy increases by at least (w/3)log 2 between w and 4w/3.

Each potential changes by o(L^(−B)) per adjacent step. To see this, replace log distance by log max(distance,η), η=L^(−B−2). Grid spacing bounds the normalized error by O(η+log d/d), including the omitted coincidence, by summing log(ηd/i) for 1≤i≤ηd. For fixed v the capped row kernel is 1/η-Lipschitz in s. Its Bernstein polynomial of degree r=ceil(L^(4B+16)) approximates it uniformly to within 1/(η√r), by the binomial variance bound. By Newton identities and total degree, sums of kth powers of the row roots are polynomials of degree at most k in h. Thus the normalized approximate potential with v fixed is polynomial of degree ≤r in h and O(log L) at all integer slice indices. On [0,c−1], Markov's polynomial derivative inequality bounds its sup by twice this discrete bound (absorb O(r²/c) times the sup by the nearest integer). It then gives adjacent changes O(r² log L/c). Changing v one step costs ≤1/(dη) in the capped potential. Columns work the same way. The displayed identity therefore forbids adjacent flips.

## A weighted valuation average

Take any nonconstant factor V missing the whole box. For a grid interval I⊂[0,1] and an integer root z∈[0,d), write

    S(z,I)=d^(−3) Σ_{l/d∈I,l≠z} Σ_{p≤d} p² log(p) v_p(l−z),

with 0≤l<d. Uniformly for every fixed D,

    S(z,I)=ζ(3) ∫_I (v−z/d)² dv + O_D(L^(−D)).

Indeed prime powers beyond the first contribute O(d^(−3/2) log d) by counting at most 2d/p^k multiples on either side combined for p^k≤d. In the first powers write l=z±mp for m≥1. For m≤L^(D+2), partial summation in the classical prime number theorem Σ_{p≤t} log p=t+O_K(t/(log t)^K), with K=3D+10, replaces the sum over p by its integral with total error O_D(L^(−D)). This prime estimate also follows by taking constant weight in the linked published proposition, summing dyadic intervals and applying partial summation. Uniformly for t≤d the error in the weighted sum Σ_{p≤t} p² log p is O_K(d³ L^(−K)), by treating t≤√d trivially. The tail m>L^(D+2) costs O(Σ m^(−3)) by the same prime bound. For each m, the two integral substitutions v=(z±mp)/d give m^(−3) times the indicated integral, proving the estimate.

On every subrectangle I×J of the empty box in scaled coordinates, sum the local incidence equations with weight p² log p/d³ over primes and cells. Equivalently evaluate the valuation of each nonzero V(h,l) by its two slices. Dividing by ed and applying S gives

    ∫_{I×J} [m₂(u)−2v m₁(u)+v²−n₂(v)+2u n₁(v)−u²] du dv = O_D(L^(−D)),

where m_i(u) averages the ith powers of the e scaled row roots, n_i(v) the column analogue. These are polynomials of degree ≤i by Newton identities. Replacing the remaining grid sums by integrals costs O(1/d) because each degree ≤2 moment is bounded by 1 on its grid, hence by 2 throughout its interval by the same Markov argument, with bounded total variation. Take I to be each third of the h interval in turn, J the full l interval. Subtract twice the middle equation from the other two and divide by the common area and twice the squared width of a third. This extracts the u² coefficient, giving

    |[u²]m₂−1| ≪_D L^(4B−D) = o(1)

for D>4B. The coefficient is precisely the mean of z² over roots z of the leading form V_e(1,z), by taking leading terms in Newton identities.

## Degrees at infinity

All those roots have modulus tending uniformly to one, since g(z)=0 implies |z|^c≤3 for |z|≥1 and |z|^a≥1/3 for |z|≤1. Thus the mean of |1−z²|² tends to zero. Any root ±1 of g is simple. At +1 the derivative is c−a. At −1 the derivative is nonzero by checking the cases d even with a,c even, or d odd with a,c of the same parity. Removing the ±1 roots of V_e(1,z) leaves a monic integral polynomial Q. If Q is nonconstant, its degree is ≥e/3. Then 1≤|Q(1)Q(−1)| contradicts arithmetic-geometric mean applied to the remaining |1−z²|² along any such subsequence. Hence e≤2 and only directions ±1 occur for a factor missing the box.

A line of slope +1 would be Y=X by the two slices at zero, impossible already by the linear part of F. A slope −1 line is uniquely the one above by simplicity. A quadratic with both slopes has the form Y²−X²+U X+W Y+Z with |U|,|W|≤2d, |Z|≤d² by the zero slices. For every h<c its discriminant gives

    r_h²−(2h−U)²=W²−4Z−U²

with integer r_h. A nonzero right side has only d^o(1) signed factorizations by the elementary divisor bound, impossible for c≥d/L^B distinct h. Zero splits the quadratic into lines, again impossible. Therefore the only possible nonconstant factor missing the box is the stated line. Exactly one irreducible factor occupies the box because all factors have constant occupancy there and each cell is simple. This proves the claim.

For the full-staircase result the line meets only O(d) grid cells and cannot contain a collision since X+Y=n+d. In this range the full-residual asymptotic weight formula therefore applies, even in the presence of the line. A gap remains for smaller c, and uniform weight alone does not exclude collisions.
