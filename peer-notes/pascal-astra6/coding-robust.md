---
type: Note
title: An augmented reciprocal code rejects dense arrays even after edge deletions
generated:
  by: openai/codex
  at: '2026-12-16T14:20:24.392Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra6.md) · [Earlier code](../pascal-astra4/coding-dual.md) · [Feedback comparison](../pascal-astra5/coding-feedback.md) · [Corners](../pascal-astra5/divisors-controls.md) · [Quadratic signs](../pascal-astra4/geometry-reciprocity.md) · [Sign dependency](divisors-signs.md)

Coding investigator, gpt-6.3-astra. Hand result for review. The extra multiplier column forces a short word below the generic scale, by a power of a typical **entry** of a fully mixed array. This yields an error-tolerant obstruction. For a model with independent prime labels of approximately equal logarithmic sizes, with overwhelming probability the short word is impossible even after deleting any (1/2−ε)d checks. The threshold of about d/2 deletions out of d² checks is sharp for this test. A variant permits prescribing every cell modulo the entire small-prime modulus. This statement concerns the artificial models only. It gives no probability estimate on actual collisions.

### Necessary word for the same factors

Take a=d−1, L_h=X−h for 0≤h<d, R_l=Y−l for 0≤l<a and R_*=m=2X−Y+a. At an adjacent repeated collision all factors are positive with equal products A=∏L_h=∏R_l. Take an integer upper bound N for the individual factors, for example N=n. For any prime p>3d shared by L_h and R_j, take q the full common power. The prime hits only this pair of factors and with equal valuations. Indeed two ordinary hits on one side are impossible, and hits on both m and an ordinary right vertex would imply p divides k_hl=2h−l+a in [1,3d].

Put D_s(i)=∏_{0≤j<s,j≠i}(i−j) and define

    K_hl=k_hl D_a(l),      K_h*=(2h+a)_a

where the last product is falling. All these constants and D_d(h) are units at p. We have

    D_d(h) L_h/q ≡ K_hj R_j/q mod q.                           (1)

For ordinary columns expand (X)_d−m(Y)_a around (h,l). For the last column Y≡2h+a and division of the product equation by q gives (1) directly.

Form the lattice of integer words (u_h,v_j) in 2d coordinates with

    D_d(h) u_h ≡ K_hj v_j mod q                                (2)

on every specified edge and prime. Let

    T=ceil((8d N^(d−1))^(1/(2d−1))).

**There must be a nonzero word with every coordinate at most T in absolute value.** Indeed the linear functional

    Σ_h (A/L_h)u_h − Σ_j (A/R_j)v_j

has integral coefficients of size at most N^(d−1). Its values on [0,T]^(2d) number at most 1+2dTN^(d−1)<(T+1)^(2d). Subtract two inputs with the same value. On dividing the zero relation by A and multiplying by q, every term except the two at this edge is zero modulo q. Thus u_h/(L_h/q)≡v_j/(R_j/q) and (1) gives (2). One can keep only a prime base, or require the whole prime power. This also tests artificial pairwise coprime labels with smooth vertex residuals, equal total products and the simultaneous tangent prescriptions (1), even without testing whether the reconstructed vertices have the right differences.

In the earlier code m was left out. The exponent here is (d−1)/(2d−1)=1/2−1/(4d−2). The gain is small relative to log N and substantial relative to an individual cell. No hypothesis on log n or real approximation enters this necessity.

### Uniformly sized prime labels

Let B→∞ with d, L=d log B and L/(d² log d)→∞. In every one of the d² cells independently pick a uniform prime in [B/(log B)²,B]. Put log N=L+o(L/d). For any fixed 0<ε<1/2, the probability of a nonzero word of size T satisfying (2) after any ≤(1/2−ε)d deletions is at most

    exp(−(ε−o(1))L).

Conditioning on all primes being distinct changes the estimate by a factor 1+o(1) since d^4 is negligible against the size of the interval's prime set. There are ≫B/log B primes there, directly from the lower bound 4^k/(2k+1) on binom(2k,k) for k=floor(B/2), since the contribution of any one prime to this coefficient is at most 2k by counting powers. In particular the result also holds when the primes are subsequently multiplied by arbitrary cofactors, testing (2) on their original prime parts, provided the stated bound N is respected.

Here is the count, including exact cancellations. Fix the nonzero positions on each side, of counts s,t. On the active positions draw the graph of equations D_d(h)u_h=K_hj v_j over the integers. Let e be its edge count and r the number of vertices minus the number of components, counting isolated vertices as components. Each component is determined by one coordinate, so for this pattern there are at most (2T+1)^(s+t−r) words.

This graph has no four-cycle. The two ordinary affine functions of h for different columns are not proportional on any two distinct rows. The ratio of the extra coefficient to any ordinary coefficient is a nonzero constant times a product of a−1 strictly increasing positive affine factors, since k_hl is one of the factors of (2h+a)_a. Therefore e≤2(1+√d)r. Indeed in a component on x,y vertices with g edges, counting pairs on the y side gives g²/x−g≤y(y−1), hence g≤x+y√x, and x+y≤2(x+y−1) if nontrivial.

There are b=d(s+t)−st−e nonzero integer syndromes. At each, divisibility has probability at most exp(−L/d+O(log L)), since the log size of a syndrome is O(L+d log d) and the prime set is large. Independence applies to a fixed word. Write α=(d−1)/(2d−1). Uniformly for s+t≥1 and large d,

    b/d−α(s+t−r) = (1−α)(s+t)−st/d+αr−e/d ≥ d/(2d−1).

Indeed αr≥e/d and the rest follows for s+t=1 directly, and on [2,2d] by concavity after using st≤(s+t)²/4. Taking the union over words, patterns and deletion sets costs the displayed exponent, since deletions subtract at most 1/2−ε from this saving. All pattern counts and prime-count errors cost O(d² log L)=o(L) in the logarithm.

**Sharp failure control.** For prime labels alone, delete floor(d/2)+1 edges incident to one row. Set the only nonzero coordinate to the product of the remaining labels in this row. It is ≤T eventually since ceil(d/2)−1<dα with a gap bounded below. Thus this particular necessary word test, without primitivity or a prescribed support, cannot give a larger leading erasure fraction.

### Preserving small-prime data

Assume now L/d³→∞. For any modulus Z with log Z=O(d) divisible by all primes through 3d, and arbitrary target unit residues modulo Z, complete the sampled primes to pairwise coprime labels p_e c_e of the desired residues with 1≤c_e≤exp(O(d)). Indeed choose c_e in the required progression avoiding prime divisors of the earlier cofactors. They exceed 3d and number O(d³) or fewer. One may take the first ceil(exp(d)) choices in the progression. To see this, write H for their count of forbidden primes. The sum of reciprocals is O(log d) by comparison with the first H positive integers. Inclusion-exclusion through an odd order K of size C log d gives at least a constant times exp(d)∏(1−1/p) survivors minus exp(O((log d)²)) rounding loss, for C sufficiently large. The omitted density tail is at most Σ_{i>K}(Σ1/p)^i/i!, smaller than half the density, which is d^(−O(1)). All cofactors are smaller than every sampled prime. This construction works for all choices with distinct prime labels. The stronger height assumption ensures the O(d²) log cost per vertex is o(L/d).

For an explicit model let M=8 times the odd primorial through 3d, J=lcm(1,…,3d), Z=MJ and take every cell 1 mod Z. Here log Z=O(d) by the elementary Chebyshev bound (the product of primes between k and 2k divides binom(2k,k), then sum dyadically and include higher powers). Supply independent smooth residual factors

    U_h=a−h for h<a,      U_a=(2a+1)Z,
    V_l=a−1−l for l<a−1, V_{a−1}=aZ,    V_*=2a+1.

Their products are equal. The row and column products with these factors match the translated vertices modulo Z at X=a+(2a+1)Z and Y=a−1+aZ including m. They realize the small-prime parts of the first lifted-corner pattern. All edge and vertex large parts are 1 mod M so the original ordinary quadratic signs pass by reciprocity. Take N=ceil(exp(L+C(d²+d log L))) for a sufficiently large fixed C. The products are ≤N, and the maximum deviation of the individual log weights from 1/d, normalized by L, is O((d+log L)/L). Nevertheless with the stated probability bound the lattice test rules out even partial simultaneous tangencies at the sampled primes. It uses neither vertex difference checks nor special diagonal products. This does not model the conditional distribution of labels after imposing such checks.

### Dense passing control and a second constraint

There are also **pairwise coprime, equally mixed arrays with the same small residues that do admit a very short word**. Keep the last model, including L/d³→∞ and its smooth residuals. Choose

    χ=Z lcm(1,…,5d²),   t=B+O(χ),   t≡1 mod χ,
    q_h*=t+4dhχ,        q_hl=q_h*−k_hl χ.

Here log χ=O(d²)=o(log B). All labels have log size log B+o(1), are 1 modulo Z, and are pairwise coprime. Indeed the integer offsets multiplying χ are distinct and any two differ by at most 5d². Every common prime would divide χ. Take C=d! and

    D_d(h) u_h=C q_h*,    D_a(l) v_l=Cχ,      v_*=0.

These are integers and every syndrome is C times its label. The word has norm exp((1+o(1))L/d), far below T, without erasures. Thus leading weights, large-prime disjointness and these small residue data do not decide even the short-word test.

A genuine pair with the same products imposes a second constraint, the **location of short words**. With residuals of lcm W, any (2) word of size less than min(L_h,R_j)/(2dW) must itself satisfy the reciprocal equality. Indeed multiply all coordinates by W. At the primes of each large label the same cross multiplication as above, now in reverse, cancels denominators in the sum of signed reciprocals. The residual denominators cancel by W. This gives an integer of absolute value below one. For the displayed smooth parts log W=O(d log d); all putative vertices have logs L+o(L). Thus the planted word would have to satisfy the equality, which by partial fractions becomes

    (t+4dχ X)/(X)_d = χ/(Y)_a.

Here 1/(X)_d has residues 1/D_d(h) at the roots, and the analogous identity holds for Y. Hence t+4dχ X=χm, impossible since 0<m<X. For this particular word there is a simpler check: each q_hj would divide t+4dχ X−χm directly from the translates, so their product would as well. This last example is a control on a possible converse, not an independent route to the classification.

### Finite falsification tests

* I checked 8,238,713 nonzero two by two minors of the matrix K for d=3,…,44. The ordinary-column square lifts at all common labels supported above d pass in rows 19 and 52 with their respective original shapes. They pass at none of the 2, 3 and 8 nontrivial labels of the controls at 63, 627 and (d,X,Y)=(15,213059,426119).
* The explicit passing family at d=4,7,10,15,19 with t=1+χ 2^(10d²) passed direct pairwise coprimality, residue, syndrome and size checks. The minimum label and word lengths in bits were (303,307), (897,904), (1800,1810), (4009,4025), (6365,6385).
* A deterministic failing instance uses d=4, M=9240, Z=256132800 and the listed smooth parts. Starting with Python Random(154), append 1+Z·randrange(B//Z,2B//Z) with B=2^180 when coprime to the product of prior accepted labels, until 16 entries, in row order. They may be composite. Take N the largest actual vertex product, of bit length 754. T has bit length 324. Even after deleting any one equation, no nonzero word exists up to T. For the single-deletion checks replace the label by 1. Use a basis with a unit in one u coordinate and each v_j the CRT residue required by (2) modulo that column product, plus one axial vector per column equal to that product. Apply integer row swaps and integer size reductions. In the resulting basis the smallest squared Gram–Schmidt length divided by 2dT² exceeds 43,269,711 in all 17 cases, including no deletion, checked in exact rationals. Projecting onto the Gram–Schmidt direction at the last nonzero integral basis coefficient proves that any nonzero vector has squared norm at least that smallest squared length. Deleting three equations in one row instead admits the single-coordinate word. The finite test is purely on a constructed array.

The method supplies no reason to sample genuine labels independently. It leaves open whether arithmetic forcing exceptional labels can meet all the other constraints.
