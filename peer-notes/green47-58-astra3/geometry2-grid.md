---
type: Note
title: A rank-two progression of endpoint volume cannot host either Green 58 parent
generated:
  by: openai/codex
  at: '2026-12-15T21:33:23.562Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra3.md) · [actual smooth control](falsify-smooth.md) · [prior](../green47-58-astra2/coord-retro.md) · [arc sieve](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green58/primes58.md).

## A rank-two progression cannot host the smooth endpoint

Let A,B⊂[1,N], each of size ≥N^.49, have all sums prime. Suppose

    T = {x₀+a i+b j : 0≤i<H, 0≤j<K},     V=HK,

with integer steps of polynomial height, one or both nonzero, and integer lengths H,K≥1. Uniformly for V≤N,

    |A∩T| ≪ V^(2/3) (log N)².

Thus a rank-two progression capturing N^(.49−o(1)) members needs volume ≥N^(.735−o(1)). The rank-two host of volume N^.73 in the linked smooth control cannot occur here, even on one side. Neither low doubling with a fixed power loss nor the common smooth level is known to produce such a host. More generally the union of R translates of the same T captures at most the displayed bound times R by summation.

### Determinant on pairs of frequencies

It suffices to prove the assertion for V≥(log N)^6, otherwise it is trivial. Arrange H≤K. A zero step reduces to an ordinary progression, treated below. Choose P=c V^(1/3) for a sufficiently small absolute c>0. Consider p in (P,2P], excluding p|ab, and for each t=1,…,p−1 the torus frequencies

    (n/p,m/p)=(at/p,bt/p) mod 1.

Any ordinary rectangle of side lengths 1/H,1/K in the torus cut into [0,1)² contains at most one of these for each p, since K≥√V>2P and p∤b.

If such a rectangle contains two or more points, every triple of lifted rows (n,m,p) has determinant zero. Indeed subtract the rectangle's lower corner times the last column from the first two columns. The determinant has absolute value ≤6(2P)³/V<1. Two distinct rows are independent since their reduced points differ. Take their cross product (U,W,Z), so every row satisfies Un+Wm+Zp=0 and

    |U|≤4P²/K,   |W|≤4P²/H.

It follows that all the represented primes divide Ua+Wb. If this is nonzero there are O(log N/log P) such primes, or O(1) when V≥N^δ for fixed δ>0. If it is zero, write g=gcd(a,b)>0. Then |a|/g≤|W| and |b|/g≤|U|, so T lies in an ordinary progression of step g and length ≤1+8P².

In the nondegenerate case the two-dimensional additive sieve therefore gives, for one representative (i,j) chosen per distinct element of A∩T, with D the collection of these representatives,

    ∑_{p,t} |∑_{(i,j)∈D} exp(2πi t(ai+bj)/p)|² ≪ (log N/log P) V |D|.

For instance majorize the indicator of the index rectangle by a product of translates of triangular weights with lengths O(H),O(K), equal to at least one on the rectangle. Each Fourier transform at distance u from the nearest integer is O(H/(1+H²u²)) or the corresponding K expression, by the geometric sum squared. The Gram matrix of the weighted exponentials thus has absolute row sums O((log N/log P)V) by partition into the frequency rectangles above and summation of two inverse squares. Duality proves the stated bound.

### Opposite-side lower bound

Trim B through 2P, retaining ≫N^.49 points. Their reflected residues avoid all A residues in the band. If β_p is their support fraction, Parseval and Cauchy on the occupied A residues bound the inner frequency energy summed over t≠0 below by |D|²β_p. For the retained primes the divisor collision estimate on B gives ∑ (log p)/(p β_p)≤log N+O(1). The prime number theorem, omitting O(log N/log P) divisors, and Cauchy imply ∑ β_p ≫ P/(log P log N). Combining proves |D|≪V(log N)²/P as claimed.

If T lay in an ordinary progression of step g and length ≪P², discard p|g. The ordinary arc sieve at the same P yields |D|≪P log P log N, stronger. For the original zero-step case the length is W≤V. If W≤V^(2/3) the claim is trivial. Otherwise use the same one-dimensional argument at c√W if this is ≤N^.48. When √W>N^.48 one may instead use P'=cN^.48 and the bound O((W/P'+P')log N log P'), also sufficient for W≤V≤N. For very small W where prime divisors could exhaust the band, the trivial estimate already gives the claimed bound.
