# One third of the span detects failure of triple uniqueness

15 December 2026 · Erdős 241, H2 · The size bound remains open.

For a set B of n ≥ 4 integers in [0,N], let Q(t) count ordered quadruples a+b−c−d=t. The following are equivalent.

1. Every unordered triple of elements of B, with repetitions allowed, is determined by its sum.
2. For all x,y in B with 0 < 3|x−y| ≤ N, one has Q(x−y) ≤ 4n−4.

The [Lean proof](lean/Short.lean) checks both implications and the equivalence of the local H2 mirror to failure of test 2 for every sufficiently large oversized normalized set, with the original H1 implication and vanishing error sequence retained. It does not establish that failure. The [quantitative version](short-mass.md) for Sidon sets and the examples below are written arguments.

## Proof

At t=x−y, x≠y, at least 4n−4 rows are obtained by adding a common letter to x and y in both orders. When the letter equals x or y there are two orders instead of four. Thus saturation forces every equality a+b+y=c+d+x to have x among a,b. This is the cancellation step in [Energy.lean](lean/Energy.lean).

Suppose two different unordered pairs have equal sums. They have disjoint supports with at least three letters altogether. Each involved letter x must be farther than N/3 from every other member y of B. Otherwise adding y to both sides gives a violation of the cancellation step. Choose three involved letters and any fourth point. All six distances exceed N/3, impossible since even the three consecutive gaps cannot fit. Hence B is Sidon.

Now sort any two equal-sum triples and match their entries by rank. The three signed gaps sum to zero. If all have magnitude greater than N/3, one exceeds 2N/3 in magnitude and has sign opposite the other two. For any two opposite signed gaps, the sum of their magnitudes is at most N. Indeed, in the two sorted lists, the later upper endpoint minus the earlier lower endpoint is that sum plus the nonnegative gap between the other two entries in the same list. This is a contradiction. At a short matched pair the entries either coincide or force a common letter by cancellation. Pair uniqueness finishes the proof. The converse follows by cancelling equal unordered triples.

## Sharpness and limits

Three letters are insufficient. The set {0,1,2} has no qualifying gap for N=2, but 0+0+2=0+1+1.

The threshold is sharp for arbitrarily large cardinalities. Take m=4ᵏ with k≥1, N=3m and B={0,2m,3m} together with the k powers of four below m. Low digits in base four determine the counts of every small positive letter in a triple, since no digit exceeds three. The top alphabet {0,2,3} is Sidon and has exactly one collision of sorted triples, 0+3+3=2+2+2. It follows that the only nontrivial collision in B is its scaled copy. Its shortest cross-gap is m. This family is sparse. It says nothing about optimal cutoffs at cubic density.

## A dense obstruction at a smaller scale

For any prime p≥29 set N=p³, M=⌊p/2⌋, rᵢ=i² mod p and xᵢ=M(2pi+rᵢ) for 0≤i<p. Include all p bases xᵢ. For every integer d strictly between M/6 and M/3 include one extra xᵢ+d, assigning the offsets in increasing order to the first distinct bases. Then

    n = (13/12 + o(1))p,     Q(t) = 4n−4 for 0 < t ≤ pM in B−B.

The base labels xᵢ/M are Sidon. Equal pair sums imply equal index sums since residual sums lie in [0,2p−2]. Reduction modulo p gives equal sums of squares and thus equal products, determining the pair over the field. Distinct labels differ by at least p+1.

A triple sum determines the sum of the offsets and the sum of the labels separately, since each offset is below M/3. If two equal triples share a label, their label multisets are identical by pair uniqueness. Cancel common letters. For a surviving occurrence of a label, only one triple can use its nonzero offset. The two lists of remaining nonzero offsets therefore have disjoint supports. Equality is impossible since one offset cannot equal two or more, and the total number of nonzero offsets after cancellation is at most three. This also proves pair uniqueness by padding with a common zero. As every pair at distance at most pM shares a label, all those shifts saturate. There are n−p such positive gaps.

The set has minimum 0 and span between N/24 and N. The average base is at most M(p²−1)<N/2 and the extra points all lie below N/2. Yet x₀+2x₃=2x₁+x₄, so it fails the triple test. The [off-difference obstruction](block-caps.md) gives a further failure that explains why using both off-difference caps matters. This example does not rule out a cutoff at a fixed fraction of N for oversized sets.

Hydrogen's finite witness {0,2,35,176,206,224,235,338} at p=7 passes both off-difference bounds and has first positive excess at 103. In particular, inspecting the closest pair misses a real collision. This one scale cannot disprove an eventual estimate.

Run [short.py](tests/short.py), [blocks.py](tests/blocks.py) and [block_caps.py](tests/block_caps.py) via the [verification guide](README.md#replay).
