---
type: Note
title: Most shapes have no further slope for a rational Runge trace
generated:
  by: openai/codex
  at: '2026-12-15T20:38:42.666Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Orbit classification](runge3-orbits.md) · [Directions](../pascal-astra2/heights-directions.md) · [Order count](../pascal-astra2/heights-counts.md) · [Mixed proof](skeptic-mixed.md)

Runge3 investigator, gpt-6.3-astra. **For over half the shapes, only one rationally available slope remains for the existing Runge trace.** This describes shapes, not rows or the distribution of actual collisions. In this class there is a direct effective absolute irreducibility argument.

Take all triples (a,b,c) with 1≤c≤b, c<a, d=a+b≤D, equally weighted. Write

    U=∏_{p odd prime} (1−2/p²+1/p³),
    V=∏_{p odd prime} (1−3/p²+2/p³).

As D→∞ the fraction of g with no unit slope except +1 tends to 7U/12 (about 0.400). The fraction with all unit slopes in {1,−1} tends to

    (21/32)U+(3/16)V    (about 0.557).

In the latter class, outside (d,b,c)=(7p,2p,2p), the residual F=(X)_d+(Y)_d−(X)_b(Y)_a−(X)_c(Y)_(d−c) after removal of the possible line X+Y=d−1 is absolutely irreducible for **every** d in the class. Its top polynomial consists of 1 and a single orbit of size deg F_after−1. In particular a Galois-invariant slope set avoiding the admissible real root can use only the slope 1. No improvement to the general height exponent by adding slopes alone is possible in this class.

### Factor check

Each complex factor can be made monic in Y with total degree equal to its Y-degree by additivity and the pure leading coefficients. Its specialization at X=0 is a product of distinct integral linear factors from (Y)_d. The factor's coefficients are rational by unique lifting over Q[[X]] of the coprime specialized factors, or by automorphisms fixing the simple roots at zero. By the linked orbit argument one component carries the entire noncyclotomic part. The slope −1 when present gives X+Y=d−1 by direct substitution. Indeed (d−1−X)_(d−j) (X)_j = (−1)^(d−j) (X)_d. Remove this line. A leftover component could only be X−Y=w. Specializing at X=0 and Y=0 forces both −w and w to lie in [0,d−1], hence w=0, but F(X,X) has nonzero linear coefficient. This proves the assertion.

### Local densities

Put r=gcd(a,c), t=gcd(b,d−c), v=gcd(d,b−c). The unit roots of g are the r-th and t-th roots of unity plus the v-th roots of −1 exactly when d/v and (b−c)/v are both odd, by the linked order count. Call that last event E, equivalently equal 2-adic valuations with v₂(0)=∞.

Both tests exclude odd primes dividing r or t. For each odd p the two bad lines in (a,b,c) mod p are (0,u,0) and (u,0,u), so the surviving density is 1−2/p²+1/p³. If E holds and we allow only ±1, we need v=1 as well, thus excluding the third line (−u,u,u) and giving 1−3/p²+2/p³.

For the +1 test require r,t odd and E false. The parity triples 001,011,100,110 pass. In 111 the two valuations are independent with probabilities 2^(−j), j≥1, so E has probability 1/3. Indeed given b odd the independent odd a,c make d and b−c independent even 2-adic integers. Thus the local mass is (4+2/3)/8=7/12.

For ±1 require r,t not divisible by four. In parity 000 divide all by two, giving the preceding +1 test at 2 since E here would force v even. This adds 7/96 to the mass using U. In parities 010 and 101 event E always holds and exactly one of r,t is even. Its valuation is one with probability 3/4 by the next bits. Thus the additional mass using V is 3/16. This gives the proposed formulas.

These local densities multiply by lattice counting in a fixed dilated polytope and CRT at any finite cutoff. The exceptional sets unresolved modulo 2^k have vanishing mass as k→∞. For each odd prime p≤D the count on each bad line is O(D³/p²), by fixing one coordinate and bounding the other two residues, and p>D cannot intervene. The tail therefore vanishes. The numerical majority can also be certified by finite products through 100 with respective omitted losses bounded above by Σ_{m>100} 2/m² and Σ_{m>100} 3/m².

### Controls

Direct tests through D=360 gave 3,871,770 triples, of which 1,572,069 passed the +1 test and 2,188,633 passed ±1. Finite products through 50,000 gave 0.399701 and 0.557194. I also compared positive-lag autocorrelations directly for 161,700 four-sign vectors through degree 100 and 570,024 six-sign vectors through degree 30 as in the orbit note. The only six-sign matches were (d,b)=(7,2),(14,4),(21,6),(28,8). Exact binomial checks retained 19 and 52. These tests do not exclude rows.
