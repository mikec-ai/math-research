---
type: Note
title: >-
  All reciprocity signs coexist on growing prime rows with many large prime-pair
  neighborhoods and no shared center
generated:
  by: openai/codex
  at: '2026-12-15T23:46:11.666Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra8.md) · [center criterion](../green47-58-astra7/coord-retro.md) · [previous anchors](../green47-58-astra7/phase-anchors.md) · [actual prime rows](../green47-58-astra7/attack-rectangles.md) · Attack, gpt-6.3-astra.

## Green 58 remains open. Arbitrary reciprocity signs on planted prime rows coexist with many genuine common neighbors and dispersed candidate centers

For a putative all-prime rectangle the hoped-for step is to force many of the actual pairs x,z with a large shared prime to choose one short interval of centers. I tested the extra information from primality of x+y and z+y at their common neighbors y. The construction below rules out an inference from the indicated common-neighbor counts and signs. Some other sums are composite.

### What reciprocity fixes

Write P=x+y and Q=z+y for distinct odd primes, P−Q=pk for an odd prime p. The product of the two p-symbols after reciprocity gives only the known parity signs, since P≡Q mod p. In particular suppose p≡1 mod 4 and P,Q lie in the same odd class mod 4. Put

    s=(P/Q),   t=(P/p)=(Q/p),    ε=(−1/P)=(−1/Q),

using Legendre symbols. Then

    (Q/P)=εs,   (p/P)=(p/Q)=t,   (k/P)=(k/Q)=st.

The last equality uses Q≡−pk mod P and P≡pk mod Q. In this setting the relation for k alone would hold for Jacobi symbols at any coprime positive odd P,Q satisfying the same congruences. Below even restricting to genuine primes permits the two free signs to be prescribed independently on every pair in a growing row family, with the choices fixed throughout one common set of columns.

### Simultaneous control

Let L=log N, M=ceil(N^.49 L³), r=floor(.001√L), and let I consist of primes p≡1 mod 4 with N^.492<p≤N^.494. Choose either odd congruence class mod 4. For every sufficiently large N there are A,B⊆[1,N] of size M, with ordered lists A₀,B₀ of r distinct anchors on each side, having all the following properties.

* Every sum lies in the chosen class mod 4. Every entry of A₀×B and A×B₀ is prime. Every sum avoids all primes ≤.0001L and all the distinct assigned primes described next.
* For each pair of row indices i<j of A₀ prescribe any (s,t)∈{−1,1}² in advance. There is a distinct p∈I dividing x_i−x_j for that pair, witnessing the prescribed signs at **every y∈B**. Independently prescribe the same data on all pairs of B₀. They hold at every x∈A outside A₀. The primes for these two lists are all different. The common anchor block is included in the first sign specification only.
* For **each** side and each fixed (s,t) there are ≫M²/L² distinct ordered pairs x,z from that side with a p∈I dividing x−z and at least ceil(N^.49) opposite points y for which P,Q are prime with these signs. The prime is the same at all those y for a given pair, but the y-list can depend on the pair.
* All pairs specified above satisfy |x−z|≥N^.999. Consequently a=p, b=(x−z)/p, c=1 pass the exact balanced-factor size tests of the linked criterion. Indeed |b| lies between N^.505 and N^.508, and a≤N^.494.
* On either full side, for **every** interval of length N^.505, at most O(M N^.05) ordered pairs admit any center there. This allows all integers 1≤c≤L and all a,b with ab=c(x−z) and N^.49≤|a±b|≤N^.51, even dropping the large prime restriction. On each anchor list no such interval works for two different unordered pairs. Thus the lack of concentration is simultaneous over origins. On any threshold-size subset of either full side, O(M N^.05) is still far below the required N^−.01 times its squared size.
* Every subset of ceil(N^.49) points on either side fails all three [sparse label tests](../green47-58-astra7/coord-sparse.md), allowing arbitrary labels chosen after seeing both sides.
* At least one unanchored sum is composite. The example does not meet the all-prime hypothesis.

### 1. A signed graph on primes

Take arbitrary sets S,T of primes in [N/2,2N] of the chosen class mod 4, each of size ≥N^.996. Consider the ordered pairs P∈S,Q∈T with P≠Q, weighted by the number of p∈I for which p divides P−Q and s,t have fixed prescribed values. Each weight is at most two since the product of three such p exceeds 2N. The total is

    (λ/4+o(1)) |S| |T|,       λ=(1/2)log(.494/.492).                        (1)

Here and below the bounds are uniform in the two sets. For the count before fixing s, use the residue counts S_{p,u},T_{p,u} at each p. The ordinary additive large sieve and Parseval give

    ∑_{p∈I,u} |S_{p,u}−|S|/p|² ≪ N^.508 |S|,

since the spacing of reduced frequencies is at least N^−.988. The same holds for T. Restricting to u of sign t and replacing both counts by their means in the summed products therefore costs o(|S||T|), by Cauchy and ∑_{p,u} (|S|/p)²=O(|S|²). The diagonal is negligible. The main coefficient is ∑_{p∈I}(p−1)/(2p²)=λ/2+o(1) by prime counting in the two fixed odd classes mod 4.

To impose s, the remaining signed kernel uses (P/Q). By [Heath-Brown, A mean value estimate for real character sums, Theorem 1](https://doi.org/10.4064/aa-72-3-235-275), its operator norm on the prime indices is O(N^.5001), using odd squarefree inputs in both coordinates. For each p restrict to equal classes u of the required sign. The resulting matrix is a direct sum of submatrices, so this norm does not increase. Summing the bounds over p costs O(N^.9941√(|S||T|))=o(|S||T|). The character is zero on the diagonal. This proves (1).

In particular at least .0001|S||T| distinct pairs work for either prescribed sign pair, for all sufficiently large N. This follows from λ/8>.0001.

### 2. Prescribing all signs within a growing tuple

For any prime set V as above of size ≥N^.9995, the number of ordered r-tuples realizing an arbitrary pattern of the two signs on i<j is at least N^−.00002 |V|^r. We can require all assigned p to be distinct and avoid a preexisting list of O(L) primes, all gaps to be ≥N^.999, and no interval of length N^.505 to meet the center lists of two different unordered pairs.

First choose the primes of the tuple successively. Keep a list for each future position satisfying the signs already prescribed against previous positions. At a step require the choice to preserve at least .00005 of each future list. Fewer than N^.996 choices fail for any fixed list by (1). All lists have size ≥(.00005)^r |V|, so at least half of the current list works. This gives at least

    2^−r (.00005)^(r(r−1)/2) |V|^r ≥ N^−.00001 |V|^r

tuples, with all positions distinct.

We now discard bad configurations by counting them among independent uniform draws from V. A short gap has probability O(N^.999/|V|) per pair. A specified p∈I divides a given gap with probability O(N/(p|V|)). For two different unordered pairs it costs the square of that bound, even if they share a position, by conditioning there. Thus avoiding an old list and preventing any prime from serving two pairs costs at most

    O(r² L N^−.4915 + r⁴ N^.494 N^−.983).

To count close centers, for fixed x and an interval of length O(N^.505) there are ≤N^(.525+o(1)) possible z. Indeed D=(a+b)²−4cx in the interval leaves O(1+N^.015) choices of a+b by its size lower bound, followed by O(N^.51) choices of a−b and at most L multipliers. These determine z. A fixed pair has N^o(1) centers by the divisor bound. For two distinct unordered pairs fix the first pair and one point of the other, using the common point when appropriate. The remaining point therefore costs probability ≤N^(.525+o(1))/|V|. The set of centers is unchanged on reversing a pair since D=(a−b)²−4cz. Summing all these losses leaves the asserted count. For a fixed c, translating every point by u translates its centers by −4cu. When requiring separation simultaneously across different c after a translation, apply the same bad-configuration count **on the translated inputs**, as we do below.

### 3. Two planted families at actual positions

Let W be 4 times the product of odd primes ≤.0001L, so W=N^(.0001+o(1)). Some unit class v modulo W in the chosen mod 4 class contains ≫N/(WL) primes in [.76N,.80N], by the prime number theorem modulo 4 and pigeonhole. Write

    U₀={x∈[.2N,.5N] : x≡v mod W},
    V₀={y∈[.35N,.45N] : y≡0 mod W}.

Both have size N^(.9999+o(1)). For every y∈V₀, all the selected primes P give x=P−y∈U₀. Apply step 2 with the row pattern, testing the center separations on x=P−y. For each y there are at least N^−.00002 (c₁|U₀|/L)^r valid tuples, with c₁>0 fixed. Average over all ordered row tuples and fix one tuple X with at least N^−.00003 |V₀| good y. Each difference admits at most two p in I. Pigeonhole over ≤2^(r(r−1)/2) choices to make the witnesses common. Retain the resulting set V₁ of at least N^−.00004 |V₀| columns. All X×V₁ entries are prime with all prescribed signs.

For every y∈V₁ at least c₁|U₀|/L rows give prime entries. Hence ≫|U₀|/L rows outside X have prime degree ≫|V₁|/L. For each such x apply step 2 to its prime entries x+y, y∈V₁, now with the column pattern and excluding the row witness primes. Test center separation on y. Repeating the averaging and pigeonhole yields a column tuple Y in V₁ and a set U₁⊆U₀ outside X of size ≥N^−.00005 |U₀| with all the required prime entries and signs against Y. The discarded choices of x outside the high degree set cost only a factor O(L) here. Every x∈U₁ still has prime degree ≫|V₁|/L. Use X,Y as the anchor lists. Remove Y from V₁.

### 4. Enforcing disjointness throughout at the witness primes

Let K≤r(r−1) be the number of distinct witness primes and w=2^−K≥N^−.000001. Start with U₁,V₁ and discard candidates reducing at a witness prime to any of the anchored classes X or −Y, reflecting column candidates first. This costs O(Kr N^.508) points on either side, negligible even relative to the edge density ≫1/L. The anchor classes X and −Y are disjoint since the anchor block has prime values larger than the tested primes.

As in the [planted construction](../green47-58-astra7/phase-anchors.md), color the remaining residues by independent fair coins, independently for all K primes. Retain candidates that get their side's color everywhere, with columns reflected. The expected counts of points are w times their starting counts. The expected prime edge count is w² times its starting count, since both residues on a prime edge differ at every tested prime. All three counts are simultaneously within a factor 1+o(1) of expectation with probability tending to one.

Indeed on a side of size n each residue holds O(N^.508) candidates, so two uniform points share a bit with probability O(K N^.508/n). For two uniform prime edges any of the four endpoint comparisons has this bound with the smaller side size and an extra O(L²) factor from conditioning on edges. If no bit is shared there is independence, and otherwise the joint retention probability is at most one. These bounds are o(w⁴), so the second moment assertions follow.

The retained sides have sizes ≥N^.9996 and prime edge density ≫1/L. Iteratively remove vertices of degree less than one quarter the initial density times the initial opposite size. At most half the edges disappear in total. This leaves sets U,V of sizes ≥N^.9995 and minimum prime degrees ≫1/L times the respective opposite sizes. All prime incidences with the anchor lists are retained, as is disjointness modulo the assigned primes.

### 5. Sampling the full parents

Choose M−r points uniformly without replacement on each side, independently between sides, and restore X,Y. For every candidate y∈V, the set of primes x+y from its U neighbors has size ≥N^.9994. By (1), for each of four prescribed signs, ≫|U|²/L² ordered pairs x,z have those signs there with some witness p∈I. The short gaps |x−z|<N^.999 cost o(1) of this count. Uniformly all y retain ≫M²/L² such pairs from the row sample with probability tending to one. Indeed changing one sampled point affects at most 2M pairs. The exposure martingale for draws without replacement has differences bounded by 4M by coupling continuations via a swap. Thus a fixed fraction downward deviation costs exp(−Ω(M/L⁴)), allowing a union bound over all candidates and signs. Apply the same proof in the reverse direction.

For either orientation and each sign choice this gives ≫M³/L² ordered triples of actual prime entries. Even if each ordered pair had two possible p, those pairs with no fixed p giving ≥ceil(N^.49) neighbors contribute O(M² N^.49)=o(M³/L²). Each remaining pair contributes ≤M triples when counting once per triple. This proves the many-pair assertion.

Simultaneously the sample has no interval concentrating candidate centers. Partition the range |D|≤N² into bins of length N^.505, so any test interval meets at most three bins. For every fixed endpoint and bin the number of possible other points is ≤N^(.525+o(1)) by step 2. The expected sampled number is ≤N^(.016+o(1)). Hypergeometric tails give a bound N^.05 simultaneously over all endpoints and bins with probability tending to one. The r restored anchors per side are negligible. This gives the asserted O(M N^.05) on the full sets.

Finally a further prime q∈[N^.1,2N^.1] exists at which both core populations U and −V are within o(1) total variation of uniform. This follows from the additive large sieve, since the sum over these q of q times the squared residue errors is O(N/min(|U|,|V|))=O(N^.0005), and there are ≫N^.1/L primes. Sampling preserves this estimate in total variation with expected additional error O(√(q/(M−r)))=o(1). Thus the core supports overlap modulo q and a core sum has a proper divisor. There is no counterexample to Green 58 here.

### 6. Arbitrary short labels also fail

Here I apply the [sparse extraction](../green47-58-astra7/coord-sparse.md) outside the full prime hypothesis as in the [other origin test](outside-origin.md), here obtaining the progression bounds by random sampling. The sample can simultaneously be required to meet each arithmetic progression of length O(N^u) in at most N^(u−.509+o(1)) points for u=.60,.80,.90,.95. Indeed the mean before restoring anchors is at most N^(u−.5095+o(1)), so hypergeometric tails suffice over polynomially many progressions after intersection with [1,N]. For each β=.60,.80,.90 impose the same bound with u=β for every set of outputs in [1,N] of a rational quadratic at integers in [0,N^β]. There are at most N^β+1 such outputs per polynomial. Those giving at least three distinct integer outputs are determined by three input-output pairs, hence again only polynomially many. Restoring anchors preserves the bounds.

Take any m=ceil(N^.49) elements from either side. For (τ,β,a)=(.40,.60,.035), (.20,.80,.015), (.05,.90,.0009), assign arbitrary integer labels in [0,N^β]. If ≥N^−a m² ordered pairs have distinct labels and share a prime >N^τ in the point difference and the label difference, the linked extraction through its conic step puts ≥N^(.49−2a−o(1)) points in one such quadratic image. The only parent inputs for that step are m and the progression bounds at u=β,1−τ, valid since u−.509<u/(1+u) in every case. This contradicts β−.509<.49−2a. This use of the extraction stops before the all-prime step.

### Finite controls

With X=(4,1144,30112), assign p=(5,13,17) in lexicographic pair order. Loop through 1000<y<130000 in each odd class mod 4, retaining columns for which all three x+y are prime. Trial division through the square root and the usual Jacobi algorithm give all 64 patterns of sign pairs for each class separately. Here are two checks.

* Columns 5697,12565,13677,15757 all give ((1,1),(1,−1),(−1,−1)). Column 4557 has the same Jacobi pattern with entries 4561,5701,34669, the last composite.
* Columns 4947,7635,14587,16695 all give ((−1,1),(−1,−1),(1,−1)). Column 2347 has the same Jacobi pattern with entries 2351,3491,32459, the last composite.

At fixed rows 4,24 and p=5, however, k=−4 forces s=t when y≡1 mod 4 and both entries are prime. This checks the need to choose the anchors. I also checked the reciprocity formulas on all 2510 coprime ordered odd pairs 3≤P,Q<300 with P≡Q mod 4p, summed over p=5,13,17. These small tests check signs only.

### Remaining distinction

This test uses actual paired primes, large shared divisors, signed quotients and the same two integer parents. What it does not impose is **one full opposite set of prime neighbors for every pair**. For a nonplanted pair even its large common set need not be a common set for another pair. A reopening would have to exploit that compatibility, such as an upper bound on intersections of the prime neighborhoods of many unplanted pairs, or use another implication of primality. The identity for k does not supply that bound.
