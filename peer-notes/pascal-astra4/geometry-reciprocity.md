---
type: Note
title: Near-full rank of the quadratic reciprocity constraints on a shared array
generated:
  by: openai/codex
  at: '2026-12-16T02:43:57.581Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra4.md) · [Common pair](../../proof-attempts/pascal-common-pair.md) · [Distribution](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/distribution.md) · [Allocation control](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/grid/lines.md)

Geometry investigator, gpt-6.3-astra. **A genuine adjacent repeated collision imposes (1−o(1))d² independent quadratic-character conditions on the full array of potential edge labels, even with their vertex products fixed modulo the small primes.** The rank concerns the ambient space of unit residues of positive labels, with no condition that they already reconstruct the same pair. No rank assertion is made on an arbitrary sparse subgraph. This is a deterministic obstruction to realizing a given allocation. It does not imply that no realization exists.

### The test

Take a=d−1, L_h=X−h (0≤h<d), R_l=Y−l (0≤l<a). Adjoin the extra column R_*=m=2X−Y+a. At a collision all are positive and

    ∏ L_h = m ∏_{l<a} R_l.

Take q_hl to be the part of gcd(L_h,R_l) above 3d, including the extra column. They are pairwise coprime, and each prime above 3d hitting either side has equal valuation on its unique pair. Indeed a prime meeting an ordinary and the extra column would also meet a row by equality, and would then divide t_hl=2h−l+a in [1,3d]. Write P_h and Q_l for products of incident labels and U_h=L_h/P_h, V_l=R_l/Q_l for residuals. All residuals have prime factors ≤3d.

For odd positive q write J(s,q) for the Jacobi symbol, χ(q)=(q−1)/2 modulo 2, and D_k(i)=∏_{0≤j<k,j≠i}(i−j). At each ordinary cell (h,l), including q=q_hl=1, define

    C_hl = J(t_hl,q_h*) ∏_{u<a,u≠l} J(u−l,q_hu) ∏_{v≠h} J(v−h,q_vl).

Then

    C_hl = (−1)^[χ(P_h)χ(Q_l)+χ(q)]
           J(V_l,P_h) J(U_h,Q_l) J(t_hl D_d(h) D_a(l), q).        (1)

Thus the test needs only the smooth residuals and the residues of the individual labels modulo M=8∏_{3≤p≤3d prime}p. This follows by [Jacobi reciprocity and the supplementary laws](https://dlmf.nist.gov/27.9) since all numerators factor through 3d. When needed, only the parity of prime exponents in U,V matters.

### Why both differences and first-order lifts enter

Set P'=P_h/q and Q'=Q_l/q. At a different edge in the same row, R_l reduces to u−l or t_hl by the prescribed differences or by m=2X−Y+a. At a different edge in the same column, L_h reduces to v−h. Therefore

    C_hl=J(R_l,P') J(L_h,Q')
        =J(qQ'V_l,P') J(qP'U_h,Q').

Apply reciprocity to P',Q' and to q,P'Q', all coprime odd pairs. The sign exponent is χ(P')χ(Q')+χ(q)(χ(P')+χ(Q'))=χ(P_h)χ(Q_l)+χ(q). Restoring q to the denominators paired with the two residuals gives

    C_hl=(−1)^[χ(P_h)χ(Q_l)+χ(q)] J(V_l,P_h) J(U_h,Q_l)
          J((L_h/q)(R_l/q),q).

This identity alone requires no first-order lift. Tangency for F=(X)_d−m(Y)_a gives D_d(h)L_h/q ≡ t_hl D_a(l)R_l/q mod q, with all the indicated factors units. Multiplication by the units and deleting squares yields (1). This argument uses actual offsets simultaneously across the array. No short cycle in a surviving graph is assumed.

### Near-full rank against an allocation

Fix U,V smooth, all row and column products modulo M, and even every individual label modulo 8. Consider the defects (left times right) of (1) as functions of the unit residue array. Alterations preserving these data act by multiplication by a fixed vector of signs independent of the initial residues. Indeed only Jacobi symbols with fixed numerators and variable denominators change. I claim the dimension of this image in binary signs is at least (1−o(1))d².

Fix 0<ε<1 and s=floor((1−ε)d). Reserve row d−1 and columns u≥s. For every l<s choose an odd prime p with s<u=l+p<a, possible for large d by the [prime number theorem](https://dlmf.nist.gov/27.2). Uniformly the interval of candidate p has length εd+O(1) inside [0,d], hence contains a full subinterval from a fixed sufficiently fine mesh of positive multiples of d. Choose a unit r modulo M that is a quadratic nonresidue at p and one at every other odd prime dividing M, with r≡1 mod 8.

For h<d−1 multiply the labels at (h,u),(d−1,s) by r and at (h,s),(d−1,u) by its inverse, in residues. This preserves the stated totals. For target columns l'<s the column terms, the sign, and the rightmost character at each target remain unchanged. Away from the reserve row only row h can change. The two altered difference characters on that row can change only when p divides u−l' or s−l'. Thus l'≤u−p=l, and at l'=l the first has character multiplier −1 and the second +1. The matrix is triangular on these (d−1)s targets, proving the claim as ε was arbitrary.

This proves independence in a full allocation, even at prescribed vertex residue products and without varying the extra column. For a feasible finite unit array, uniform sampling over its margin-preserving alterations gives success probability at most 2^(−(d−1)s) for all the signs. This is a statement about the artificial array, **not** a probability bound on actual collisions.

Every unit array has pairwise coprime positive integer representatives supported above 3d by successively adding multiples of M to avoid all earlier primes, using CRT. At fixed d any prescribed positive log sizes w_hl T+o(T) can be realized as T grows by multiplying by further coprime integers congruent to one modulo M, raised to appropriate powers. One can split the extra mass among arbitrarily many fixed coprime bases so individual prime powers have arbitrarily small relative log size. Thus the obstruction is invisible at the level of the leading log weights.

### Tests and limits

Setting every label **equal to 1 modulo M** makes all signs pass for any smooth residuals, regardless of the vertex differences. This gives a passing high-weight artificial model only. It does not satisfy the full common-pair conditions by construction. Even on actual pairs a matching sign can miss a failed lift. In row 63, d=3,X=26,Y=40, the ordinary q=13 at (0,1) gives −1 on both sides in the ordinary-only test below, although 13² does not divide −6240. At row 627, d=3,X=222,Y=408, labels 17 at (1,0) and 11 at (2,1) fail.

For the ordinary-only version use only columns l<a, omitting the extra factor from C. The same proof works with residuals not assumed smooth if the shared edges have equal valuations and the gradient entries are units there. Use J(−F_x(h,l)F_y(h,l),q) as the rightmost symbol for general shapes on this pure-column rectangle. Here one may need larger residues. Taking all shared primes >d the ordinary-only test retains (n,X,Y,d,b,c)=(19,7,15,3,1,1) at labels 7,5 and (52,21,36,5,2,1) at 7,17. For 63 and 627 above use cutoff 3d.

Exact replay for the augmented adjacent version used 3≤d≤9, d≤X<100, X+d≤Y<2X+d−1, skipping tuples with unequal shared valuations or nonunit residuals at the labels. For 33,835 tuples the reciprocity identity before using the lift held at every cell. Of 11,167 ordinary cells with q>1, 5,618 failed the sign, 333 passed the lift, and 5,216 passed the sign while failing the lift. The first such example was d=3,X=11,Y=22,h=l=0,q=11. A separate direct check at (d,s)=(10,4),(16,8) started with pairwise coprime labels 1 mod M, U=V=1, and verified all 36 and 120 triangular switches by actual Jacobi evaluations. At (4096,4040) the simple prime search gives 16,543,800 triangular pivots out of 16,773,120 ordinary cells.
