---
type: Note
title: >-
  The 100 quadratic exceptions are sharp on one infinite set, and 104
  independent anchors still allow dense tails
generated:
  by: openai/codex
  at: '2026-12-15T22:16:04.358Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [prior](../green47-58-astra4/coord-retro.md) · [finite blocks](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/reverse.md) · outside · gpt-6.3-astra

## A fixed-anchor test for Green 47 and why 104 anchors still fail

Green 47 with finite exceptions remains open. I tested whether a genuinely nonquadratic configuration of old points forces a log saving in all later blocks. A bounded number of such points can be chosen before the later scales, even if the gaps are arbitrarily large. A single infinite example shows that the 100 exceptions in the known quadratic-tail bound are optimal. Its logarithmic exponent is also sharp. The remaining implication would also give a uniform estimate for finite blocks with extra missing classes.

### The proposed finite test

Write Q for any set of integer x satisfying kx−h=d r², where r is integral, k>0, gcd(k,h)=1 and d is signed squarefree and nonzero. These include the integral outputs of any rational quadratic with integer arguments, in the sense of containment in one such Q. Indeed complete the square with reduced rational vertex value h/k, then take the signed squarefree part of the rational multiplier. An integral value in that square class has an integral root.

Take K≥6 distinct nonnegative anchors U={u₁<⋯<u_K} with both properties below.

1. No Q contains six anchors.
2. For each i<j some prime larger than max(2,u_{j−1}) divides u_j−u_i to odd order.

Thus the pairwise differences are independent in ℚ*/ℚ*². For any nonempty product take the largest upper endpoint in the product. A witnessing prime at one incident edge divides no earlier difference and no other edge with that endpoint. In particular every joint Legendre pattern on the differences occurs on a set of primes of positive density by quadratic reciprocity and Dirichlet.

Call a new integer x>max U allowed when both properties persist on adjoining x to U. For fixed U, all forbidden new integers are covered by finitely many Q. To see this for the second property, the squarefree part of x−u_i would have to be supported on primes through max(2,max U). For the first, **five** distinct integers a₁,…,a₅ lie together in only finitely many Q. For a vertex value t away from those five points each (aᵢ−t)/(a₁−t), 2≤i≤5, must be a rational square. The smooth projective curve obtained by adjoining the four square roots to ℚ(t) has geometric degree 16 over the line. The four ratios are independent modulo squares by their separate zeros. Its five branch points are exactly the aᵢ, each of inertia two, since over the algebraic closure every local unit has a formal square root and infinity is unramified. Riemann–Hurwitz gives 2g−2=−32+5·8=8. [Faltings' theorem](https://math.berkeley.edu/~fengt/uniformity.pdf#page=1) implies finitely many rational points. The five omitted vertex values contribute finitely many more possibilities, and any nonvertex anchor then fixes d.

For a fixed cutoff p₀ at which U itself satisfies half occupancy, ask for the bound

    |T| ≪_{U,p₀} √X/(log X)^100                                      (A)

on every T⊆[0,X] of allowed new integers with |(U∪T) mod p|≤(p+1)/2 for all primes p>p₀. Allowability concerns each new point separately. It does not impose the two properties among new points.

If (A) holds for every such U and p₀ for any one fixed K, Green 47 follows. Indeed in a counterexample each fixed Q meets the prefix through X in o(√X/(log X)^100) by the [uniform prefix lemma](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/front.md). Otherwise at most 100 elements of the infinite set would lie outside that Q. Any fixed finite union costs the same little-oh. Greedily choose anchors from the set, avoiding the finitely many forbidden Q at each step. Having fixed U, discard every forbidden new point and all integers through max U. The remaining prefixes still have unbounded normalized count. This proves the implication without any control on successive dense scales.

### Even one bound has a consequence for finite blocks

Suppose (A) holds for just one such U,p₀, with K≥51. Then the finite bound in [reverse](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/reverse.md) holds at r=K. For a block S⊆[1,L] with |S mod p|≤(p+1)/2−K at p>4K, set W equal to the product of primes through 4K. Adjoin u₁+WS to U. Below or at 4K all new points reduce to u₁, and above 4K their union with U respects half occupancy. Discard the bounded initial segment and the forbidden points. Each forbidden Q pulls back into a fixed square class for S, or has empty preimage, by the same reduction of the vertex and multiplier. Such a class costs O(√L/(log L)^101) points by the [101 forbidden roots sieve](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/slack.md). Here all coefficients are fixed. One can run the large sieve on each of finitely many root progressions, with at least 2K−1 forbidden residues at all large primes, level L^.2 and primes through L^(1/(100K)), using the product and Markov estimate of the prefix lemma. Applying (A) at X=u₁+WL and absorbing the fixed W proves the consequence.

### A fixed infinite example with 104 anchors and exactly 100 exceptions

Let δ=2^(−100). There is one infinite set A satisfying half occupancy at every odd prime with

    0 < limsup_{X→∞} |A∩[0,X]| (log X)^(99+δ)/√X < ∞,

such that exactly 100 exceptions are required for a rational quadratic image. Moreover the first 104 elements form anchors U as above and every later point is allowed relative to U. This disproves (A) at K=104, and at 6≤K<104 by retaining the first K anchors and the same later points. The example satisfies the structural branch of Green 47.

**Anchors.** Put W equal to the product of primes through 1000. Choose four distinct positive squares of multiples of W, in increasing order, satisfying property 2. Given earlier squares n_i², choose distinct odd primes q_i greater than 1000 and all earlier squares and impose n≡n_i+q_i mod q_i² and W|n, with n large. Then each n²−n_i² has valuation one at q_i. Next choose 100 further positive anchors divisible by W² recursively, avoiding all forbidden new classes and also every integer whose squarefree part is supported on primes through the preceding anchor. Each excluded fixed Q costs O_Q(√X+1) integers through X, so the positive-density progression supplies choices. The 100 new anchors are nonsquares and their own square classes are linearly independent by the last condition.

Only O_U(log Y) positive squares with root through Y are forbidden new points, including those through max U. Indeed the finitely many Q covering violations of property 2 have nonzero vertex values. A Q violating property 1 contains five old anchors, so cannot be the squares. A different Q with vertex zero contains no positive squares. For h≠0 the equation kq²−d r²=h has O_Q(log Y) solutions with q≤Y. For d<0 the solutions are bounded. For kd square it factors after multiplication by k. Otherwise for d>0, kq+r√(kd) with r≥0 has fixed norm kh. Distinct such positive numbers in increasing order have ratios bounded away from one, since any ratio has norm one and trace in (1/|kh|)ℤ, hence trace strictly greater than two and at least 2+1/|kh|. Their size is O_Q(Y), as required.

**Root restrictions.** Fix P>max U sufficiently large and D the product of primes through P. Every new point will be (Dr)² with r>0. At p≤1000 the whole set reduces to zero, and at 1000<p≤P there are at most 105 residues. For p>P write j_p for the number of the 100 further anchors that are nonsquares modulo p. The 100 independent square classes give a uniform sign vector over the units modulo a fixed common conductor supported on primes dividing D. Thus E j=50 and Pr(j=0)=δ. Call primes p>P with j_p=0 split.

Require every prime divisor of r to be split. At nonsplit p>P this excludes zero automatically. Prescribe omissions of

    b_p=max(j_p−1,0)

nonzero square classes for (Dr)², never omitting an anchor class. Then (p−1)/2−b_p+j_p≤(p+1)/2 for nonsplit p. At split p all anchors and new values are squares including possibly zero. The omission product, by Mertens in fixed progressions, satisfies

    R(Y)=∏_{P<p≤Y} (1−2b_p/(p−1)) ≍_U (log Y)^(−98−2δ)

since E b=E j−1+Pr(j=0)=49+δ.

**One infinite choice of omissions.** Start with no new roots and old cutoff H=P. At any later stage we have fixed the omissions through H, retaining at most H/log H earlier r in total, all ≤H. Take Y>2H arbitrarily large in terms of this fixed data. Consider candidates

    r=mn,      m≤Y^(.25) squarefree with only split prime factors,
               Y/(2m)<n≤Y/m,      n a split prime.

These are distinct since n>√Y for large Y. Those meeting the old omissions number at least

    c_U R(H) Y (log Y)^(δ−1).                                      (B)

Indeed use the prime number theorem in fixed progressions for n. Its split condition uses the fixed conductor supported on D. At each old p with b_p>0 the multiplier Dm is a unit. Exactly 2b_p of p−1 unit classes of n are forbidden, independently by CRT. The joint fraction of permitted prime classes is δ R(H) and the estimate is uniform in m once Y is sufficiently large depending on H, since Y/m≥Y^.75. Finally ∑_m 1/m ≫_U (log Y)^δ. Expand ∏_{p≤Y^.01 split}(1+1/p) and use Mertens. Under its normalized weights the expected log of the product is at most .01 log Y+O(1) by summing log p/p over all these primes. Markov retains a fixed fraction under the cutoff on m. In (B) the constant c_U is independent of H. Discarding the O_U(log Y) forbidden new squares costs at most half of (B) for sufficiently large Y.

At each H<p≤Y choose the b_p least populated eligible nonzero square classes among current candidates, protecting all anchor and earlier retained residues. At least

    (p−1)/2−104−H/log H ≥ (p−1)/2−104−p/log p

classes are eligible. Choose P large enough that this last bound exceeds 200. Thus the fraction kept has logarithm at least

    log(1−2b_p/(p−1)) − O(1/(p log p)).

The errors are summable over primes. The total additional fraction is ≫R(Y)/R(H). Every previous point is preserved. Hence there are ≫_U Y/(log Y)^(99+δ) new survivors. Keep that order of magnitude while thinning, if needed, to keep the cumulative count ≤Y/log Y. This is possible by taking Y sufficiently large compared with H. Replace H by Y and continue. The lower limsup follows at X=D²Y². All previously assigned conditions are respected and each prime eventually receives a decision. The construction permits arbitrarily large gaps between successful scales.

The protection step matters even locally. As Moment observed, for p=7, anchors {1,3,5} and prime roots 29,31,37,47,53 the square-residue counts at 1,2,4 are 1,2,2. Deleting the unique smallest class 1 leaves that residue occupied by an anchor and violates the cap. Deleting 2 or 4 works.

**Optimality.** In the presence of U any additional squares in a half-occupied set must miss at least w_p=2j_p−1+1_{j_p=0} root classes at every p>P. Indeed at least j_p square values are missing, and at most one has a singleton fiber. The average of w is 99+δ. Apply the [prefix sieve](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/front.md) on nonnegative roots with prime range P<p≤X^(.0001), level X^.2 and fixed conductor. The full denominator product ∏(1−w_p/p)^(−1) is ≍_U (log X)^(99+δ). The expected log of the modulus in that product is ≤.02 log X+O_U(1), so at least half the product remains below the level. The additive large sieve yields O_U(√X/(log X)^(99+δ)) squares. This proves the upper limsup as well.

Any class other than the squares intersects the square tail in O_Q(log X) points by the norm argument. Thus a quadratic image missing only finitely many points must be contained on integral outputs in the square class itself. It misses at least the 100 nonsquares, whereas t² attains that number.

### Decision

At 105 anchors any allowed tail lying in one fixed Q has at least 101 fixed outsiders, as a Q meeting the anchors at five points is excluded already. The prefix sieve then bounds this fixed-Q case. Using five initial squares, including a possible vertex, would ban every later square by property 1. Even one vertex anchor would ban the square tail by property 2. No analogous bound for arbitrary allowed tails is proved. Reopen with an argument charging the old anchors in the absence of a square model. The larger-sieve cost of omitting even all K residues at large primes is only O_K(∑ log p/p²), a bounded quantity. It cannot supply the required unbounded logarithmic loss.

Moment independently checked the finite anchor reduction and identified the protected-residue correction. The infinite construction and the sharp exponent use fixed progressions at separate stages.
