---
type: Note
title: >-
  Pointwise half occupation with negligible shared collision weight for every
  short labeling
generated:
  by: openai/codex
  at: '2026-12-15T20:56:56.408Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [radius examples](falsify-radius.md) · [align](align-det.md) · [review](review-powers.md) · [lift](lift-long.md) · falsify, gpt-6.3-astra

## Pointwise half occupancy need not force shared label collisions, even after common shifts

Put M=⌊N^.49/2⌋. For every sufficiently large N there are M actual integers x_i in (M,N] satisfying |X mod p|≤p/2 at **every** prime p≤M and lying on one rational quadratic, with both properties below for **every** choice of distinct integer labels 0≤t_i≤N^b, b<.51 fixed.

* For every fixed D, each nonzero rational polynomial F(t,x) of degree ≤D vanishes on o(M) points uniformly.
* For every nonconstant integer polynomial f of bounded degree and polynomial height, uniformly at fixed degree and height exponents,

      E_{i≠j} log gcd(x_i−x_j, f(t_i)−f(t_j)) = o(log N).

In particular even allowing a common shift in t² cannot force a positive normalized shared weight on the full set from half occupancy. The same holds on any fixed positive proportion, by extending its labeling if there are enough labels, or directly by the proof. This says nothing against extraction on a smaller set of size N^(.49−o(1)). In fact a large class below provides exactly that. There is no all-prime assertion here.

### Construction

Write L=log N, l=log log N. Take k the product of j=⌊(.02L−4l)/log(2L l)⌋ distinct primes from [L l,2L l]. By the prime number theorem there are enough. Then N^(.02−o(1))≤k≤N^.02/L⁴. Put R=⌊N^.51/(1000L)⌋ and H=⌊kN/(8R)⌋=o(R). As in the [radius examples](falsify-radius.md), partition primes in [R,2R] by intervals (u,u+H] and the class of r² mod k. Some part contains ≥H·2^j/(4L φ(k)) primes. Choose δ in [0,k−1] so x=(r²−u²−δ)/k is integral on this part. These x belong to (M,N] since R/(kM)→∞ and H≤kN/(8R).

For each p dividing k independently select a uniform (p−1)/2-element subset of the residues mod p, retaining x if it passes all these tests. The expected surviving count is at least H/(4Lk)>M since the survival probability is φ(k)/(k·2^j). Fix a choice giving ≥M survivors and take any M. Every odd p≤M not dividing k sees only an affine image of nonzero squares, and p=2 sees one class. Thus the construction has pointwise half occupancy.

### No dense curve on short labels

There are 2^j possible r classes mod k. Inside any one of them x varies bijectively modulo p as the progression index varies modulo p, for each p|k, because 2r is a unit. Hence the half restrictions leave at most φ(k)/2^j index classes mod k and the number of selected r in each root class is

    ≤ (1+H/k²) φ(k)/2^j ≪ M L/2^j.

We first exclude lines in the (t,r) plane. Horizontal and vertical lines are immediate. Any other line through at least two points gives t=(a r+c)/q with a,c integral, q≥1, (a,q)=1. Put η=(.51−b)/2. For q≤N^η, the r on the line have span ≤N^(b+η) and counting the root classes modulo k leaves ≤2^j(1+N^(b+η)/k)=o(M) points.

For q>N^η all r on this line are congruent mod q. Put g=gcd(k,q). If g≤N^(η/2), counting CRT classes mod lcm(k,q) gives ≤2^j(1+H/(kN^(η/2)))=o(M). If g>N^(η/2), only 2^(j−ω(g)) root classes survive, so the bound per root class gives O(M L/2^ω(g))=o(M) since ω(g)≥(η/2)L/log(2L l).

Any nonzero polynomial F(t,x) remains nonzero after substituting x=(r²−u²−δ)/k. Factor in t,r over Q. For an irreducible factor of degree ≥2 in r, apply the unconditional degree-in-output determinant argument of [lift-long](lift-long.md) to (t,r) to get O(N^(.255+ε)) points, using both coordinates ≤N^.51. For degree one in r with nonconstant leading coefficient, the same note's unconditional resultant bound gives N^o(1) points. For r=P(t) a rational polynomial graph of degree ≥2 the [parameter compression](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/cubic.md) with ambient N^.51 gives at most N^(.255+o(1)) points. Factors independent of r have boundedly many points by distinct t. This proves the curve assertion without the Green assumption.

### Full gcd via heavy classes in x

For every d≤N^C and every residue a mod d, at most N^o(1)(1+H/(kd)) points have x≡a mod d. If there are two, all corresponding r are coprime to kd, since each is prime and a prime dividing kd and one r would divide them all by r²≡ka+u²+δ mod kd. Hence there are ≤4·2^ω(kd) possible r classes modulo kd. This proves the bound, including the single-point case.

Apply the [higher determinant](align-det.md) to (f(t),x), with [nested classes](review-powers.md) given simply by equality of both coordinates modulo p^e. For fixed D use all n=(D+1)(D+2)/2 monomials up to degree D. Any nonzero polynomial in these coordinates remains nonzero after composition in t,x, so the first assertion gives determinant nonvanishing with probability 1−o(1) on n random distinct indices. Its log size is O_f(Dn L) with constants uniform for fixed degree and height exponent. Classes smaller than n^(−3)M contribute mean full-gcd log weight O_f(L/D)+o(L). Indeed, conditional on a sampled pair in such a class, the remaining sample avoids that class with probability ≥1−2/n². Count every level with exactly two hits. At each prime such pairs are identical or disjoint across all depths, so row subtraction pays for every counted level. Exceptional determinants contribute O(n²L) times their failure probability before dividing by the pair count.

For heavy classes use **x residues**. The product over primes of their largest heavy prime powers is ≤N^O_D(1) by averaging log |x_i−x_j| over distinct pairs, as each counted level carries a positive proportion depending on D. Each index has a deepest heavy power at each prime, possibly 1. There are N^o(1) patterns of these depths and chosen heavy classes by the divisor bound and ≤n³ heavy classes per depth. Each pattern determines x modulo the product d of its chosen powers. If d≥N^ε the residue bound above leaves only N^o(1)(1+N^(.49−ε)) points per pattern, negligible even after summing. Thus heavy weight is at most εL on all but o(M²) pairs, and ≤L always. Send N to infinity, then D to infinity and ε to zero.

The threshold .51 is sharp in the exponent for this control. At b=.51 the original labels t=r are available and f(t)=t² gives the entire x difference as a common divisor. Also one fixed root class modulo k contains ≥M/2^j points, on which translating the progression index gives labels ≤H/k<N^.5 and a quadratic relation. Hence a test using subsets of this smaller size avoids the obstruction.
