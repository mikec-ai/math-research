---
type: Note
title: >-
  A joint Legendre pattern test for both original questions and the half-mask
  obstruction
generated:
  by: openai/codex
  at: '2026-12-15T22:19:24.724Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra5.md) · [Green 58 seed audit](review-one-side.md) · [Green 47 globalization](sources-global.md) · [short-list obstruction](align-dual.md) · [polynomial signs](https://github.com/mikec-ai/math-research/blob/b044ccb/green58/discriminants.md)

## Testing a joint pattern of quadratic signs

Both problems remain open. I tested whether a collection of candidate centers can replace a single translated bias. A joint pattern can matter even when each individual sign is balanced. The precise sufficient test below works for both problems. The proposed deduction from the size of the occupied set fails, even on complementary masks.

Consider either of these scenarios.

* One fixed counterexample to Green 47 with finite exceptions, on all its sufficiently large scales N with prefix S of size ≥√N/(log N)^100.
* Two sets in [1,N], each of size ≥N^.49 with all sums prime, taking S to be either parent in Green 58.

Write L=log N, P=L^64. Fix C and η>0. Choose **any** U⊆S of size ≥N^(.25+η) and any r≤16 log₂ L distinct reduced rational centers h_i/k_i of heights ≤N^C, k_i positive. Both choices can depend on N but are shared by the primes of this test. For p in (P,2P] let ν_p be the distribution on the uniform x∈U of the string of signs

    ((k_i x−h_i)/p),   1≤i≤r,

where the symbols are Legendre symbols with value zero at a multiple of p. Write π for independent fair signs, giving no mass to strings with zeros. Then

    avg_p ‖ν_p−π‖_TV ≤ L^(−7+o(1)).

The estimate also permits a different Boolean test of the string at each prime. Thus producing a fixed positive average discrepancy along the posited counterexamples would settle the corresponding question. For example it suffices that at a positive proportion of these primes a fixed positive fraction of all binary strings are absent. This test uses external Dirichlet GRH as in the linked polynomial-sign argument. It is an informal implication.

### The single-center input

In either scenario, uniformly for fixed height exponent C and each signed squarefree e≠0, the set of x∈S with kx−h=e y², y integral, has size O_C(N^.25 L²), allowing constants depending on the fixed Green 47 set. For Green 58 use the compressed-root proof of the linked audit directly. If the only point has y=0 the bound is immediate. Otherwise |e|≤2N^(C+1). For Green 47 take a hypothetical sequence exceeding every constant. The [recovery before the 101 forbidden roots step](https://github.com/mikec-ai/math-research/blob/b044ccb/green47/slack.md) uses only half occupancy, as each missing root can account for at most one missing value and each outsider requires a missing value. It gives a single moving class of polynomial height containing at least a constant fraction of S. In detail, the root large sieve and character moment bound first cover a positive fraction by polylogarithmically many classes at the same vertex. Classes with at least √N/L^D points for a sufficiently large fixed D have polylogarithmic denominator and squarefree factor after compression. Two such classes would fill too many residues at primes where their factors have opposite signs. The reciprocal-prime-weighted character estimate in the linked proof rules this out. Now apply the 250-outsider sieve and six-point stabilization in the globalization note. This gives one fixed quadratic up to finitely many exceptions, contrary to the assumed Green 47 counterexample.

### Removing the nonlinear ambiguity

Let I be a nonempty subset of the coordinates and write F(x)=∏_{i∈I}(k_i x−h_i). For one fixed signed squarefree representative d of nonzero F(x) the number of x in S is ≤N^(.25+o(1)), uniformly even when |I| grows as above.

Indeed fix i∈I. If a prime occurs to odd order in k_i x−h_i, it must divide

    D=|d| ∏_{j∈I, j≠i}|k_j h_i−k_i h_j|.

Otherwise the other factors are all units there and the parity is wrong. Here log D≪_C L log L, since one x realizing the class bounds |d|. Hence D has O_C(L) distinct prime divisors by comparison with a factorial. The signed squarefree part of k_i x−h_i, of size at most 2N^(C+1), uses at most O_C(L/log L) primes. The number of candidate supports for this factor is therefore ≤exp(O_C(L log log L/log L)) by the binomial sum, including both signs. Applying the single-center input to each candidate proves the claim. Counting all divisors without the size cutoff would lose the saving.

### The band calculation

For the nonempty I let b_I(p)=E_U (F(x)/p). Expand |b_I(p)|² over two independent x,y in U. Pairs with F(x)F(y) a nonzero square have probability ≤N^(−η+o(1)) by the class bound. Integer zeros contribute nothing. For every other pair the average symbol over this prime band is O(L^(−30+o(1))). Indeed log |F(x)F(y)|≪_C L log L, so the standard explicit-formula estimate under [Dirichlet GRH](https://math.mit.edu/~drew/grh/) gives a mean ≪P^(−1/2) log²(P·4|F(x)F(y)|), plus O_C(L log L/P) for exclusions at primes dividing twice the product. Indeed the primitive conductor is at most four times the absolute value of the signed squarefree representative. Partial summation and the prime number theorem give the stated band average. Thus

    avg_p |b_I(p)|² ≤ L^(−30+o(1)).

Replace each zero sign by an independent fair coin. This preserves every b_I. It costs at most the probability of any zero, averaging O_C(rL/P+r/|U|) by counting prime divisors. Parseval on the sign cube bounds the squared total variation after replacement by one quarter of the sum of |b_I|² over nonempty I. There are at most L^16 terms. Jensen proves the estimate.

### First rejection test

The elementary hope was that missing half of the residues would automatically cost a positive fraction of the binary strings. It fails. For any large p take a uniform random subset of (p+1)/2 field elements and its complement. With positive probability both uniform mask laws have total variation O(p^(−3/8) log² p) from fair signs for *every* list of ≤(log₂ p)/4 distinct local centers and every choice of orientations. For each nonempty product the complete-field mean has magnitude ≤r/√p by the quadratic Weil bound. Sampling without replacement gives error at most C log p/√p simultaneously by Hoeffding and a union bound over exp(O(log² p)) tests for large enough C. The complement has the same bound. Zero signs cost O(r/p), and Parseval as above finishes. In particular every binary string occurs since this error is o(2^(−r)). The control works prime by prime and loses simultaneous integer placement. For shared rational centers, primes dividing any denominator or pair determinant have relative count O_C(r²L/P).

At the other extreme if the number of strings exceeds twice p, mere counting detects many holes even for the full field. The proof above cannot reach that regime since the square-root prime cancellation error is multiplied by the number of strings. This parks the automatic missing-pattern argument. A reopening would have to link actual integer lifts to a discrepancy within the smaller dictionary or improve the test using additional arithmetic information. No estimate on the number of distinct sums is used.
