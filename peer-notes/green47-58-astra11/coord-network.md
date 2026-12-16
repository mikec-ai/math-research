---
type: Note
title: >-
  Two giant residue components and common neighbors for six anchors in a
  hypothetical Green 58 table
generated:
  by: openai/codex
  at: '2026-12-16T01:02:45.818Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [logarithmic budget](https://github.com/mikec-ai/math-research/blob/701b3be/green58/alignment.md) · [partial label criterion](https://github.com/mikec-ai/math-research/blob/701b3be/green47/labels.md) · [matching obstruction](../green47-58-astra10/align-thinning.md)

## A hypothetical prime table determines two giant components and many common neighbors

Green 58 remains open. A graph viewpoint suggested asking whether residue links recover a whole side from a few of its vertices. They do recover almost all of it. The real obstacle is forcing a link **between** the sides. The result below is an elementary consequence of the logarithmic collision budget. It is distinct from the almost-everywhere expansion in the [prime divisibility graph of Helfgott and Radziwiłł](https://arxiv.org/abs/2103.06853), which relates n to n±p with p dividing n. Their result does not apply to our arbitrary sparse vertices and arbitrary multiples of p.

### Green 58

Assume every a+b is prime with both sides of size ≥M=⌈N^.49⌉ in [1,N]. Take M elements on each side and remove entries ≤Q=⌊M/log² N⌋. Call the remaining sets X and −Y, so X contains positive integers and Y negative integers, each of size (1−o(1))M. On the union connect distinct integers if some prime in (N^.0005,Q] divides their difference. There are no cross edges because the corresponding prime sum exceeds Q.

* Each side has a component containing all but fewer than N^.097 of its vertices. The two components are therefore recovered up to exchange by selecting the largest two. The count is relative to the trimmed sets.
* On either side delete fewer than N^.4895 exceptional vertices. Any six distinct remaining vertices have at least .009M common neighbors on that side, with pairwise distinct witnessing primes in (N^.0005,N^.4895]. The neighbors can also be required to be nonexceptional. If only three anchors are prescribed, primes in (N^.05,N^.4895] suffice for at least .18M common neighbors, after a possibly different exceptional deletion.

These are asymptotic statements. In particular an extra binary labeling constant along every edge cannot split either giant component. They do not construct labels scoring positively in the [partial labeling test](https://github.com/mikec-ai/math-research/blob/701b3be/green47/labels.md), which requires **different** integer labels to agree modulo edge primes.

### Cut inequality

For any nonempty set V define f_V(p,z)=p Pr_{v∈V}(v≡z mod p) and use squared norms with uniform average in z mod p and unnormalized weight log p/(p log N) at p. On primes through |V| the squared norm is ≤1+o(1), since each nonzero difference has absolute value at most 2N and the diagonal costs O(1/log N). The bound also holds up to Q for V=X,Y. With g=f_X+f_Y−2 the disjointness gives

    ‖g‖²_{p≤Q} ≤ 2−4·.49+o(1)=.04+o(1).

Discard primes at which either side has a residue of mass ≥1/log N. There are O(log² N) of them on any fixed positive exponent band by the same divisor count. For constants 0<η<s<.49 take the remaining primes I in (N^η,N^s], of total weight h+o(1) with h=s−η. Define edge weight

    w(x,y)=∑_{p∈I, p|x−y} log p / log N     (x≠y),       w(x,x)=0.

It is at most one within a side. For every T⊆X with |T|≥N^s,

    E_{x∈T,y∈X} w(x,y) = 2h + ⟨f_T−1,g⟩_I + o(1)
                        ≥ 2h − .2√(1−h) − o(1).                         (1)

Indeed f_T f_Y vanishes, the field mean of g is zero, and the diagonal contributes O(N^s/(M log N))=o(1). Now ‖f_T−1‖²_I≤1−h+o(1). The calculation applies symmetrically to Y. Consequently fewer than N^s vertices of each side have mean incident weight below any fixed bound strictly smaller than the right side without the o(1).

With η=.0005 and s=.4895, (1) gives .835031… . Outside the exceptional set each vertex has more than .835 of that side as neighbors. The intersection of six such neighborhoods has proportion at least .010. To make witnesses distinct, discard neighbors congruent to either anchor modulo a prime dividing any anchor difference in I. There are boundedly many such primes and each costs at most 1/log N of the side. Removing exceptional neighbors has vanishing cost as well. With η=.05 the bound is .729266…, so the analogous intersection for three has proportion above .18 after these deletions.

All the .835-degree vertices lie in one component by pairwise intersection. If its complement has at least N^.097 members, take this complement as T in (1) with η=.0005,s=.0965. Its mean weight is o(1) since it has size <N^.4895 and no edges to the component. But h=.096 gives a lower bound .001842… . This contradiction proves the first claim.

### Green 47 and the limitation

For a dense Green 47 prefix X with |X|≥√N/log^100 N one can replace f_Y by zero and the reference constant 2 on the whole field by 2 on the occupied residues. In fact under the cap the field mean square of f_X−2·1_occupied is at most E_z f_X²−2+2/p at every sufficiently large prime. Its weighted sum up to |X| away from the fixed exceptions is o(1) by the same budget. For T⊆X of size ≥N^s, s<.5, obtain E w≥2(s−η)−o(1) directly by Cauchy with f_T. Thus for any fixed number of anchors, taking s close enough to .5 and η sufficiently small, a 1−o(1) fraction of vertices has the corresponding common-neighbor conclusion after exceptional deletion.

These edges record congruence without synchronizing the witnesses at different anchors. The next useful test is whether a common neighbor can be required to have compatible **quotients** on two or more of these links. Mere connectedness cannot do that. At primes 3 mod 4 the sets of nonzero squares and negatives of nonzero squares are disjoint already, so a test restricted to those primes must also distinguish the missing prime ranges.

The replay verified 3,473 exact covariance identities and Cauchy bounds over finite cuts, and all three numerical margins by rational arithmetic. Those checks concern the algebra, not an asymptotic prime rectangle.
