---
type: Note
title: The row and antidiagonal dependency is automatic under small-prime lifts
generated:
  by: openai/codex
  at: '2026-12-16T14:14:54.044Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra6.md) · [Quadratic equations](../pascal-astra4/geometry-reciprocity.md) · [Common pair](../../proof-attempts/pascal-common-pair.md) · [All-one case](../pascal-astra5/divisors-corners.md)

Divisors investigator. **One exact dependency in the quadratics, and why it is automatic even away from all-one residues.** Hand calculation plus finite linear algebra. Let a=d−1, L_h=X−h for 0≤h≤a, R_l=Y−l for 0≤l<a, R_*=m=2X−Y+a. These are positive. Put N=X+Y−a=3X−m, D=Y−X, and Δ=(X)_d/(m(Y)_a). Write S(t) for the part supported up to 3d, P(t)=t/S(t), and M=8 times the product of odd primes through 3d.

Consider the augmented full array of unit residues q_hl mod M, with prescribed row and column products P(L_h),P(R_l). **Also** prescribe the antidiagonal product q_0* ∏_{h>0} q_{h,a−h} to be P(N), and the products on h=l and h=l+1 for ordinary cells to be P(D) and P(D+1) respectively. The last two diagonals were suggested by the coordinator. At equality all three prescriptions hold. Indeed restricting F=(x)_d−(2x−y+a)(y)_a to y=a−x,x,x−1 gives respectively

    (1−3(−1)^a)(x)_d,   −2a(x)_a,   −(a+1)(x−1)_a.

At p>3d dividing one of N,D,D+1 the restricted polynomial shows that the entire p-power hits one row. In the matched column the same power divides the entry, since the centers line up. Conversely each common power on that diagonal divides the corresponding linear form, including q_0* since N=3X−m.

Suppose these residue data are feasible and take any initial array. For genuine input integers satisfying the small-prime conditions

    Δ ≡ 1 modulo p for all odd p≤3d,    Δ ≡ 1 modulo 8,

in the respective local rings, the following holds for **every span 6≤d≤80 tested**. By changing the array while keeping all these products fixed mod M, and even fixing each entry mod 8, one can pass every quadratic sign equation of the linked note. This concerns arbitrary residue arrays with full supports. The changes need not preserve exact common integers or actual factorization. The identity explaining the dependency holds for every span, without a cutoff.

## Calculation of the exceptional sign

Write J(t,q) for the Jacobi symbol, χ(q)=(q−1)/2 mod 2, t=2h−l+a, and D_k(i)=∏_{0≤j<k,j≠i}(i−j). Rearranging equation (1) of the linked note, the left side at an ordinary (h,l) is

    J(t,q_h*) ∏_{u≠l ordinary} J(u−l,q_hu) ∏_{v≠h} J(v−h,q_vl)
      · J(−t D_d(h)D_a(l),q_hl).

The right side is (−1)^[χ(P(L_h))χ(P(R_l))] J(S(L_h),P(R_l)) J(S(R_l),P(L_h)). Equivalently the right side is [L_h,R_l], where [A,B]=∏_{p>3d}(A,B)_p uses quadratic Hilbert symbols. Indeed the smooth against large parts give the two Jacobi symbols by the local formula, and for positive odd parts supported above 3d the product is the symbol at 2 by reciprocity. These identities use only elementary quadratic reciprocity and its supplementary laws. For odd p, writing A=p^i u and B=p^j v with units u,v gives the Legendre symbol of (−1)^(ij)u^j v^i. On odd units at 2 the sign is (−1)^[χ(u)χ(v)].

Multiply over the **entire row h=0 together with h>0,l=a−h**. For the left sides, the Jacobi numerator at each denominator q_hu, computed modulo squares, is as follows.

* At h=0 it is D_d(0) for ordinary u, and a! for u=*.
* At h>0 it is h for ordinary u≠a−h, (−1)^a 3h for u=a−h and 3h for u=*.

Indeed at an off-diagonal ordinary u with h>0 one gets (u+h−a)·h(h−a+u). At u=a−h use D_d(h)D_a(a−h) equal to (−1)^(a−1)h modulo squares. At h=0 the row difference product is D_a(u), the column factor is −(a−u), and t=a−u. By the prescribed products, the combined left side is

    [D_d(0),X] ∏_{h=1}^a [h,L_h] · [(−1)^a 3,N] · [3,m].

Here [c,Z]=J(c,P(Z)) for nonzero c supported on the small primes. The ratio of combined right and left sides reduces to

    [XN,Δ].

In detail [X,X−h]=[X,−h][h,X−h] by the Steinberg identity. Thus the row h=0 together with the first two left factors reduces to [X,−mΔ]. On the antidiagonal use [L_h,R_{a−h}]=[N,−L_h R_{a−h}] by their sum. Their product is [N,(−1)^a mΔ/X]. After the last two left factors we obtain [X,−mΔ][N,3mΔ/X][3,m]. Finally [3X,−m]=[N,3Xm] because 3X−m=N, and [3,−1]=1. This proves the reduction. It equals one by reciprocity under the small-prime conditions, since Δ is then locally a square at every p≤3d and positive.

## Exact finite rank test

Over F₂, keep the individual residues mod 8 fixed and take, for each odd prime r≤3d, a unit g mod M that is one everywhere except a nonsquare at r. For h>0 and ordinary l use a 2 by 2 move increasing exponents of g at (h,l),(0,*) by one and decreasing them at (h,*),(0,l). Its integer changes of exponents for D,D+1,N are

    (i,j,k)=([h=l]−[l=0], [h=l+1], 1+[h+l=a]).

For each prime choose three pivot moves of types (1,0,1),(0,1,1),(0,0,1). From every move subtract i,j,k−i−j copies of the respective pivots. This keeps all directional products exactly, even in the full residue group. The sign differences are computed simply by replacing every J(t,q) by v_r(t) mod 2 when the exponent change at q is odd. The remaining data are fixed. Ordinary binary elimination on the resulting vectors gives rank d(d−1)−1 for every d from 6 through 80. The single nonzero dependency vector has exactly the row and antidiagonal support identified above. Hence any compatible defects can be removed. To reproduce, for each r and each label position (h,u), tabulate its binary column by accumulating these valuations over the displayed left sides. Form the four-column moves, correct by the three pivots, and add each resulting column to a binary basis by eliminating its highest set bit until it is zero or acquires a new highest bit. This tests the restricted set of corrections only. For example the dimension at d=15 is 209 out of 210.

The failure of this projected quadratic obstruction does not imply equality, even locally at large primes. The unknown exact labels remain the issue. A next test is an all-span proof of the rank statement or a genuinely higher character obstruction.
