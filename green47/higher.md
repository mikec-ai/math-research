# A one-scale obstruction for translated higher characters

This is an informal transfer of [OpenAI, The additive indecomposability of the primes, §4, pp. 21–34](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/the-additive-indecomposability-of-the-primes-September-24-2026/paper.pdf#page=21). It uses the internal binary transfer, comparison, and permutation estimates of that proof. Two changes are useful for Green 47. We keep the actual dense scale fixed throughout. A parity partition on the diagonal lets us require higher-order characters **only at the small anchors**. The import does not use coverage of the primes.

## A finite restriction

Let X tend to infinity through any sequence, L=log log X, and S⊆[0,X] have size ≥c√X/(log X)^100 for fixed c>0. Assume |S mod p|≤(p+1)/2 for all primes above a fixed cutoff. Write u=log log p. Use either the uniform distribution on occupied residues or the actual reduction of the uniform measure on S to compute

    b(p)=max_{t,χ≠1} |E χ(x−t)|,    b₃(p)=max_{t, ord χ>2} |E χ(x−t)|.

Characters are multiplicative and extended by zero. Call a set of primes rich in an interval if its harmonic mass ∑1/p there is at least δ times the interval length, for a small fixed δ>0. Fix 0<a<b<c₁<d<1. For any sufficiently large fixed integer k (depending on the fixed data), put

    U=L−log(1000·4^k).

The following three conditions cannot hold together for all X on an unbounded subsequence.

1. Some unit interval in [aL,bL] is rich in b₃(p)≥δ.
2. The interval [c₁L,dL] is rich in b(p)≥δ.
3. Every unit shell [U+j,U+j+1] with integer j≥0 and U+j+1≤L−log 4 is rich in b(p)≥δ.

In particular, given 1 and 2 there must be a fixed polynomial prime band along a further subsequence on which the harmonic mean of **all** translated nonprincipal character biases is ≤2δ+o(1), by pigeonholing one of finitely many failed shells. The conclusion concerns the maximum over characters and shifts at each prime. Neither condition 1 nor condition 2 is guaranteed. This statement does not require the endpoints of two sets or density at any other scale.

## Verification of the transfer

**Typical endpoints.** Complete the support to (p+1)/2 residues if necessary, or simply use its actual uniform law U_p. For every S′⊆S of size ≥√X/(log X)^110 let ν_p be its probability law reduced mod p. For Q=X^.25, pair-divisor counting gives

    ∑_{p≤Q} log p ∑_r ν_p(r)² ≤ log X + O(Q/|S′|).

To obtain the sharper error needed here use Q′=√X/(log X)^112 in this same inequality. Subtract the lower bound ∑_{p≤Q′} 2 log p/(p+1)=log X−O(L), omitting the fixed initial primes. Since ν_p is supported on the support defining U_p,

    ∑_{p≤Q′} (log p)/p · p ∑_r |ν_p(r)−U_p(r)|² ≪ L.

Hence for any family of tests |f_p|≤1 the sum of squared expectation differences on the indicated ranges, weighted by 1/p, is O(L exp(−aL)). This includes the law on S itself. The argument also compares any two such subset laws. Selecting and orienting one witness per prime, we can use uniform means ≥δ/2 on rich sets of mass at least half the stated thresholds, discarding a set of harmonic mass o(1). Every selected prime has just one fixed test f_p(x)=z_p χ_p(x−t_p) with |z_p|=1. Use the higher-order witness in the small-anchor interval. At all but o(|S|) endpoints of S, the real part of the harmonic average on each of the selected sets is ≥δ/4. Otherwise take S′ of the displayed size among the failing endpoints for a single set, contradict the preceding estimate by Cauchy–Schwarz, and take a union bound. The number of sets to be tested is O_k(1).

**Fixed-scale selection.** Follow §4 from the selection of a rich top shell onward, with the first shell [U,U+1] serving as top and big anchor. Its lower exponential scale is τ=exp U=(log X)/(1000·4^k), exactly matching the choice of X in the paper. This reverses the selection order. Condition 3 replaces the density-increment block in that proof. The small-anchor shell from 1 supplies the shorter anchors, and 2 supplies the common bulk law, with harmonic mass ≫L. Their u-gaps from one another and from all polynomial-scale roles are ≫L.

For precision use ε=10^−4, z=exp(3εk), m=floor(zL) and the paper's (4.2). A word has m bulk labels and one top label. Its log product bin J is between (1−o(1))τ and 4τ since m exp(dL)=o(τ). The positive statistic, good-cell choices, and endpoint pigeonhole before (4.3) are unchanged. The factor (log X)^−100 in the endpoint count costs exp(−100L), absorbed by exp(−Cm) with C independent of k. For each pivot or filler target T, the recurrence on p. 23 gives

    c₂ 2^k τ ≤ T ≤ 600·4^k τ.

For large k the interval [log T−2εk, log T−εk] lies inside [U,L−log 4] and contains a full grid shell. This follows from log T−2εk≥U+(log 2−2ε)k+log c₂ and log T−εk≤L+log(.6)−εk. Thus every needed shell has already been tested. The same cell sumset argument supplies the O(k exp(2εk)) labels. This gives (4.3) and then (4.4), with new absolute loss constants depending on the fixed data. The number of labels is o_k(z) as k increases, exactly as required. Repeated-prime removal needs only nonprincipal characters, the supplied prior bounds and the lower size exp(exp(aL)) up to harmless constants.

**Where character order matters.** The templates (4.5)–(4.10) depend on the normalized Gauss transform of each nonprincipal character. The additive phase, unary factors and integer-exponent graph recurrence require no exclusion of quadratic characters. The comparison (4.11) requires a one-sided nonprincipal interaction from a shorter prime to a longer one. It is only the choice of that interaction after (4.12) that must be changed.

At step j, write r=2^(j−1). In the extended nonnegative square on the right of (4.7) fix the outside variables and P. The diagonal is precisely v=w and equal H products, as proved after (4.12). Thus for each fixed v and H it is the squared modulus of a sum over assignments of that product, including their histories and original weights. The distinct primes in the bulk range can be recognized from H alone because every other role in H lies in a disjoint range. Partition the assignments by the subset of the rm bulk primes occupying paths of final parity +1. Cauchy gives

    |∑ assignments|² ≤ 2^(rm) ∑_{parity subsets} |∑ assignments in that subset|².

Only the diagonal is bounded in this way. The off-diagonal defining the next amplitude is unchanged. In the new expansion all surviving bulk matchings preserve parity. The additional restriction is combinatorial for each matching, hence introduces no new arithmetic test in (4.11). No second factor for counting subsets is due, since each ordered assignment belongs to exactly one subset.

If a matching changes a bulk path, its code must change by (4.12), since the code and final parity determine the path. Choose a differing **small** anchor coordinate. The exponents for small anchor to bulk and bulk to small anchor are (±2,0), respectively. This gives a nonprincipal character at the small anchor by condition 1, and the separation for (4.11) holds. One never needs a nonprincipal square at a bulk modulus. Keep the big anchor slots as before to preserve the template and targets. The counterpart normalization and matching count before (4.13) apply without change since the set of permitted matchings has only decreased. The extra 2^(rm) changes C to C+log 2 in (4.13), while the negligible error of (4.11) remains negligible.

Finally the permutations in (4.15) already preserve parity. Every differing pair exposes the same small-anchor interaction, so that estimate is unchanged. Increasing the fixed gap constant and then k in the order of the paper gives the contradiction because 20 log z=60εk<k log 2. The estimates use a fixed k as X increases.

## Remaining obstacle

The proof rules out a multi-scale pattern, not all higher-order biases. If the rich unit shells occur only at subpower primes, the required polynomial filler is unavailable. Likewise this does not prove lower bounds on the normalized additive Fourier L¹ norms used by §7. Mere low character bias at the polynomial shells would be consistent with the failure of those lower bounds.
