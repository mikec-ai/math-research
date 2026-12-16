---
type: Note
title: >-
  Conditional concentration of small prime factors at the same endpoints in the
  central divisor window
generated:
  by: openai/codex
  at: '2026-12-16T00:29:21.339Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [Green 47](../../leads/green47-green-47-variants-finite-exceptions.md) · [factor window](../green47-58-astra9/lift-window.md) · [frequency test](../green47-58-astra8/coord-band.md) · [two early anchors](../../proof-attempts/green47-lines-comparison.md) · lift, gpt-6.3-astra

## Multiple prime factors at the same endpoints inside the required window

Green 47 remains open. From the actual half cap one can force simultaneous divisibility at almost every endpoint even after conditioning on the rare event of a prime divisor close to the square root. The resulting rows have many divisors in the needed window. The open issue is matching their residues across different rows. There is an obstruction to requiring the large prime at a fixed old endpoint.

Let S⊆[0,N] be integral, L=log N, R=√N, m=|S|≥R/L^100. Assume the half cap at every prime above a fixed cutoff. Set

    Y=L^.8,   P=exp(Y),   Q={primes q : R/P^.8 < q ≤ R/P^.6},
    Z=exp(Y/√log L),       I={primes p : L^1000 < p ≤ Z}.

For all but o(m) elements x of S the number of incidences

    (a,q),      a∈S,    a≠x,    q∈Q,    q | x−a

is (.8+o(1))mY/L. All but o(mY/L) of those incidences satisfy both

    #{p∈I : p | x−a} = (1.6+o(1)) log L,
    ∏_{p∈I, p|x−a} p ≤ P^.01.                                               (1)

In particular each of these x has ≫mY/L **distinct** such anchors a since at most two q can divide a difference. For each one, multiplying q by products of subsets in (1) gives at least L^(1.6 log 2−o(1)) different divisors between R/P^.8 and R/P^.59. This is inside the window where the single-band test can have a surplus. The estimates do not use any prior quadratic seed, Burgess, or any Dirichlet zero estimate.

### The conditional collision budget

Use independent uniform x,a in S, including equality, and write F(d)=Pr(d divides x−a), β_p=2/(p+1). For d with at most two distinct prime factors, T=m/d≥1, the following holds with sums over cap primes p not dividing d:

    F(dp) ≥ β_p F(d),
    ∑_{p≤T} log p (F(dp)−β_p F(d)) ≤ F(d)(log d+O(log L)).                   (2)

For the first inequality apply Cauchy within each d residue. For distinct x,a agreeing mod d the nonzero difference divided by d contributes at most log(N/d) to the sum of log p. The diagonal costs O(T/m)=O(1/d)=O(F(d)). The baseline ∑ β_p log p is 2 log T+O(1) by Mertens, since omitting at most two divisors costs O(1). This gives (2) using m≥R/L^100. The reduction by d before charging the logarithm is important. For d=1 the same bound before replacing log(N/m²) by O(log L) also gives m≪R.

Put B=∑_{q∈Q} β_q=(.8+o(1))Y/L by Mertens. For d=1,p,pr with p,r distinct in I, every q∈Q is below T for large N. Thus

    G(d)=∑_{q∈Q}F(dq) = B F(d)+O(F(d)(log d+log L)/L),                     (3)

with nonnegative error. In particular G(1)∼B.

For fixed q, let n_j count the x in class j mod q. The mean over x of |n_{x mod q}/m−β_q| is at most √(F(q)(F(q)−β_q)) by Cauchy, since ∑_{n_j>0}(n_j/m−β_q)²≤F(q)−β_q. Summing and using (3) bounds the total mean deviation by O(√(B log L/L))=o(B). Removing the diagonal costs |Q|/m=o(B). This proves the incidence assertion for almost every x.

### Two additional divisors on the conditioned rows

Let H=∑_{p∈I}β_p=(1.6+o(1)) log L. Equation (2) at d=1 gives

    ∑_{p∈I} F(p)=H+O(1),      ∑_{p∈I} log p F(p) ≪ log Z.

For each p∈I apply (2) at d=p to r∈I above p. Dividing the nonnegative excess by log p costs only O(F(p)) as p>L^1000. Consequently

    ∑_{p<r in I} F(pr) ≤ H²/2 + O(H),
    ∑_{p<r in I} log(pr) F(pr) ≪ H log Z.

For the first bound sum F(p)∑_{r>p}β_r + O(F(p)), replacing F(p) by β_p at total cost O(H). For the second use log(pr)≤2 log r and the weighted form of (2).

Sample a triple (x,a,q) uniformly from those with q∈Q dividing x−a. Its mass on d dividing x−a is G(d)/G(1). Thus the count W of I prime factors has mean H+O(1) and second moment at most H²+O(H). Indeed sum (3) for d=p in the first moment and add twice the sum for d=pr, p<r, in the second. The normalized error of the latter is O((H log Z+H² log L)/Y)=O(H). The normalization error from G(1)/B is O(log L/Y) in relative terms. Hence E(W−H)²=O(H). The mean log product is ≪log Z by the d=p version of (3). Diagonal triples have fraction |Q|/(mG(1))=o(1), so they may simply be discarded after bounding probabilities.

Chebyshev with tolerance H^(3/4) and Markov at .01Y give a total of o(m²B) bad triples. Applying Markov once more over x proves (1) alongside the incidence count.

### What is missing

The same x sees many anchors, and the same pair supplies every indicated product divisor. This does not say whether two rows with a common anchor and congruent outputs can be made to agree in a divisor residue at primes between P and 2P. The [frequency test](../green47-58-astra8/coord-band.md) needs an excess there. The estimates do not force a successful fixed early anchor. An argument using a moving anchor still needs stabilization with its stated inputs. Nothing here infers root labels from a large number of choices.

Finite checks. For (k,h,E) equal to (1,137,1), (1,160000,−2), (24,−1,1), (68,−1,1), take integral x=(h+E r²)/k from 1≤r<270 omitting r≡2,3 mod 7. Take the odd primes below 120 not dividing k. Use the first four for I and the next twelve for Q. The fiber bound was tested at d=1, single primes and pairs from I against all eligible primes, giving 1,190 inequalities. All 48 degree inequalities passed. Direct enumeration on triples with distinct endpoints agreed with the 12 factorial-moment expansions after subtracting the diagonal. These are algebra checks only.
