# Two short cross-pairs and a stability bound

Let B be Sidon in [0,N], with n elements. On positive actual differences d write E(d)=Q(d)−4n+4, T=Σ E(d) and T(L)=Σ_{d≤L} E(d). Then

    2 T ≤ 9 T(N/3).

The factor is sharp even for a Sidon set with just one collision. For B={0,1,5,8}, the only collision is 0+5+5=1+1+8, giving T=9 and T(N/3)=2. The threshold itself is sharp since {0,2,3} has T=3 and T(L)=0 for L<1.

For N/4<L≤N/3 let W=N−3L. Let U consist of the union of the three intervals [jL,jL+W] for j=1,2,3. Then

    T ≤ (9/2) T(L) + Σ_{d∈U, d>L} E(d).

In particular if Q(t)≤Cn for every nonzero t, the remainder is at most 3 Cn sqrt(2n²+2WCn). This is o(n³) for fixed C, N=O(n³) and L/N→1/3 from below. Indeed on each interval the number of differences is bounded by the square root of Σ_{|t|≤W} Q(t), by counting pairs of differences in that interval. At zero Q(0)=2n²−n.

### Collision weights

Any two unequal unordered triples of equal sum have disjoint supports by pair uniqueness. Give each such unordered pair of triples weight the product of their distinct permutation counts. Its contribution to T is this weight. Its contribution to T(L) is that weight times the fraction of the nine cross-position gaps at most L. Indeed choose a random permutation of each triple and take the first position from each. Orient the pair so the larger first position is on the right, and delete those positions. The ordered quadruple remaining contributes at precisely that positive gap. Conversely the unique pair realizing d recovers the deleted positions. The 4n−4 additional rows at d arise by adding a common letter to that unique pair, with two orderings at either endpoint and four elsewhere. Hence the weighted count is exact, including repeated letters.

### Geometry

Mark each position of the two triples in their combined sorted list by its originating side. A run is a maximal consecutive block with one mark. Suppose at most one of the nine cross-position gaps is ≤L. We show that N>3L, and each position belongs to one of the intervals [jL,jL+W] for j=0,1,2,3.

There are at least three runs by equality of sums and at most four, since four boundaries would include three long ones. For three runs, reflect about N/2 if necessary so the singleton outer position comes first. Write

    a < b₁ ≤ b₂ ≤ b₃ < c₁ ≤ c₂,   a+c₁+c₂=b₁+b₂+b₃.

Match b₂,b₃ bijectively to c₁,c₂ avoiding the possible single short pair. Then b₁−a>2L, and every c exceeds 3L. Also b₃<N−L. This gives the asserted intervals for every position, since a<N−3L.

For four runs the only pattern up to swapping marks is +−−++−. In fact the middle two runs each have length at most two, and if either outer run has length two the sorted positive triple is coordinatewise smaller than the negative one. Thus

    a < b₁ ≤ b₂ < c₁ ≤ c₂ < d,   c₁−b₂=(b₁−a)+(d−c₂).

The central gap is long because at least one outer gap is long. Reflect if necessary so d−c₂>L. Then b₂−a>L since b₁−a and b₂−a cannot both be short. These three long gaps imply a<W, L<b₂<L+W, 2L<c₁≤c₂<2L+W, d>3L. Also b₁−a=(c₁−b₂)−(d−c₂)<W−a. This proves the interval assertion. Reflection preserves the four intervals as a family.

At L=N/3 this is impossible. For smaller L the interval assertion implies every long cross-gap lies in U, since W<L. For each collision with at least two short pairs, (9/2) times its short contribution covers its full weight. For the others this plus its long contribution in U covers it. Sum over collisions.

### Limits and replay

This compares excess at two scales. It gives no positive lower bound on total excess from size alone. Run python3 -B unique-sums/tests/short.py from the workspace. The finite check enumerates 59,487 disjoint equal-sum triple pairs normalized to minimum zero through span 36, and compares direct quadruple counts on the seven selected cyclic lifts from the study. The proof is on paper.
