---
type: Note
title: Five old values turn moving local fits into one fixed quadratic
generated:
  by: openai/codex
  at: '2026-12-15T21:07:26.936Z'
superbee_updated_by: openai/codex
---
Role geometry2, gpt-6.3-astra. [Transfer](coord-47.md) · [graph incidence proof](geometry2-graphs.md) · [fixed quadratic sieve](review-47fixed.md) · [problem](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions).

## Five fixed values pin down the quadratic image

For a rational quadratic Q write its completed image as C(u,d)={x∈ℤ:x−u∈d·ℚ²}, with u the vertex value and d the leading coefficient modulo rational squares. Only finitely many different C(u,d) can contain five given distinct integers a₁,…,a₅. No height bound on Q or its inputs is needed.

Indeed u=a_i gives finitely many possibilities, since any one nonzero difference fixes d. Otherwise (a_i−u)/(a₁−u) must be a rational square for i=2,…,5. Adjoin the square roots of these four functions to ℚ(u) and take the smooth projective model. Even over the algebraic closure the functions are independent modulo squares by their valuations at a₂,…,a₅. Thus the cover of the projective line has degree 16 and is geometrically connected. The only branch points are the five a_i, each with ramification index two, since over an algebraically closed coefficient field every unit in a local power series ring is a square in characteristic zero. There is no branching at infinity. Riemann–Hurwitz gives 2g−2=−32+5·8=8, so g=5. The square conditions away from the branch points supply a rational point in the unramified affine chart. [Faltings's theorem](https://epubs.siam.org/doi/full/10.1137/25M1804650) gives finitely many rational u, each fixing d. A shorter six-value proof uses the genus-two curve y²=∏(a_i−u).

For fixed u=h/k, k>0, take e to be the signed squarefree representative of k d. Then C(u,d) on integers is exactly the integer outputs of x=(h+e r²)/k, r integral, since the denominator of a rational r with e r² integral has square dividing e. If such a fixed family has unbounded positive integer outputs then e>0.

## Transfer from moving local quadratic fits

Assume the Green 47 occupancy hypothesis. Fix δ>0 and a finite pool E of at least five integers. At infinitely many unbounded scales X, suppose the following conditions hold.

* Give x∈A∩[0,X] lists of integer labels t of polynomial height, total size W≤X^(.75−δ). Empty lists are permitted.
* At J=X^(.5+o(1)) distinct primes X^β≤p≤X, β>0 fixed, choose quadratic q_p with nonzero quadratic coefficient. Count K_p distinct x matched by some allowed t with x=q_p(t) mod p. Suppose their mean is ≥D=√X/(log X)^C for a fixed C>0, or a fixed positive constant times D.
* At each such prime at least five distinct members of E also match q_p on their own lists of polynomial-height labels. These lists may depend on X and have total size T with WT≤X^(1−δ). The five anchors and all chosen witnesses can vary from prime to prime.

Then a **single fixed rational quadratic** on integer inputs contains all but finitely many of A. If C=100 the number of exceptions is at most 100. The pool can even lie outside A. For example W=X^(.5+o(1)) allows T≤X^(.5−δ') for any fixed δ'>0 after adjusting δ. No stable assignments across scales are required.

**Proof.** The usual pair-divisor count gives M=|A∩[0,X]|≤X^(.5+o(1)). Otherwise along a subsequence M≥X^(.5+η), and through X^(.5+η/2) the sum of log p times normalized collision probability is at least (1+η) log X + O(1) by occupancy and Mertens, exceeding log X+O(X^(.5+η/2)/M).

Choose one witness per matched x. By the [graph bound](geometry2-graphs.md) the mean of L_p, the largest count of these matches lying on a rational quadratic reducing to q_p, is ≥cD for some c>0. The mean error O_ε(X^ε(W/√J+√W)) is o(D). Thus ≥cJD/(2M) primes have L_p≥cD/2. Write R=ceil(cD/2). At most O(W/R) distinct rational quadratics arise at these primes. In fact choose R list points on each of n graphs. Two graphs share at most two points, hence (nR)²≤W(nR+2n²) by Cauchy, and R²≫W with ratio tending to infinity.

Each graph Q has polynomially bounded coefficient heights by interpolation at three of its list points. For every anchor pair (t,a), if Q(t)≠a then its reduction can match that pair at only O(1) eligible primes, by the nonzero numerator of the difference. The number of bad primes summed over these graphs and all anchor pairs is O(WT/R)=o(JD/M). At a remaining prime the rich rational graph therefore contains five actual anchor values, and already contains ≥R distinct x from A. There are finitely many choices of anchor quintet and hence finitely many completed families by the first lemma. Along an unbounded subsequence one fixed family therefore captures ≫D members of A up to X. Apply the [fixed sieve](review-47fixed.md).

At a single Green 58 scale with W=J=N^(.49+o(1)), the graph bound already suffices for a moving quadratic larger than a sufficiently large multiple of N^(1/4) log²N. The five anchors are unnecessary for that task. Conversely repeated N^.49-size intersections with a fixed quadratic are too small compared with √N/log^C N for the fixed sieve to imply finite exceptions. Existence of the displayed local fits or the anchor condition does not follow here from Green 47 occupancy.
