---
type: Note
title: Prime-dependent exceptional residues cost one extra modular moment apiece
generated:
  by: openai/codex
  at: '2026-12-15T21:34:10.418Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra3.md) · [three moments](align-three.md) · [prime ideals](align-algebraic.md) · [interval control](phase-split.md) · [old four-moment test](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green47/sieve47b.md). Paired independently identified the use of prime ideals. For standard inputs to that argument see [Milne, Class Field Theory, Chapter V, Theorems 3.5 and 3.27](https://www.jmilne.org/math/CourseNotes/cft.html) for reciprocity and the conductor–discriminant formula, and [Zaman, Lemma 3.1](https://arxiv.org/abs/1506.01635) for the Rademacher bound.

## Arbitrary prime-dependent outliers cost one extra moment apiece

Fix k≥0, m,b>0. Let S⊂[0,X] consist of M≥X^m distinct integers. Suppose at X^(b−o(1)) primes p in (X^b,2X^b] there is a quadratic f_p of genuine degree two, with vertex value c_p, and k arbitrary field elements e_{i,p}, such that

    ∑_{x∈S} x^j = ∑_{v=1}^{M−k} f_p(v)^j + ∑_{i=1}^k e_{i,p}^j    mod p,    1≤j≤k+3.

At these primes require absolute Legendre bias |E_{x∈S} χ_p(x−c_p)|≥X^(−o(1)). Then one rational quadratic image on integer inputs contains M X^(−o(1)) members of S. In particular this allows discarding a different set of k exceptional data points at each prime before testing the moments, with no need to specify their positions, heights or congruence relations. The bias condition follows if all but k data residues belong to the full local image with center c_p, by the center-mass estimate of [three moments](align-three.md). Values of k up to a fixed bound are allowed by pigeonholing.

### No common projective point at infinity

Let n=M−k, U=(2v−n−1)/n with v uniform on 1,…,n, Z=U²−E U², and write the fitted map C+aZ+dU. In the k+3 variables C,a,d,e₁,…,e_k consider the homogeneous forms

    H_j = E(C+aZ+dU)^j + (1/n)∑ e_i^j,     j=1,…,k+3.

For all sufficiently large n their only common complex zero is the origin. Indeed the two forms Q=E(aZ+dU)² and T=E(aZ+dU)³ have no common projective root uniformly at large n. Write m₂=E U², V=E Z². Then Q=Va²+m₂d² and T=a³ E Z³+3ad²V. The simultaneous equations force (E Z³−3V²/m₂)a³=0, and the coefficient tends to −256/4725. Thus by compactness max(|Q|,|T|) is bounded below on max(|a|,|d|)=1, also in the limit.

If all e_i vanish the first three equations now suffice. Otherwise assume counterexamples for unbounded n, normalize max|e_i|=1 and pass to a convergent subsequence of these k entries. H₁ gives C=O_k(1/n), then H₂,H₃ give Q,T=O_k(1/n). The compactness bound by homogeneity forces max(|a|,|d|)≪_k n^(−1/3). For 4≤j≤k+3 it follows that ∑ e_i^j=O_k(n^(1−j/3))=o(1). If there are r distinct nonzero limits λ_i with multiplicities m_i, the first r of these equations in the limit give a Vandermonde system on the m_i λ_i⁴. All must vanish, impossible since one limit has modulus 1.

This proof also works for arbitrary prescribed polynomial-height rational label multisets of size n in place of the interval, after rational affine normalization of polynomial height, if their normalized absolute moments through 2(k+3) are bounded, U is centered, and the corresponding Q,T have a uniform positive lower bound on the complex unit sphere as above. Neither symmetry nor equality of the fit maps is needed in that version.

### Elimination and reduction

Homogenize the k+3 equations H_j=(∑_{x∈S} x^j)/n by multiplying each right side by w^j. There are no solutions at w=0 in projective space. The common projective zero set is therefore finite, since every positive-dimensional projective variety meets every hyperplane. For each z among C,a,d adjoin the homogeneous linear form z−yw and take the multivariate resultant in the k+4 homogeneous variables. This gives a nonzero polynomial in y since for generic y no projective point remains. All degrees are bounded in terms of k. Coefficients are of polynomial height after clearing denominators since the resultant is a fixed integral polynomial in the input coefficients. Outside O(1) exceptional band primes these three nonzero elimination polynomials must vanish on the corresponding coordinates of every modular fit.

Remove zero roots of the a-polynomial, as genuine quadratic fits have a≠0. Form a polynomial with roots all values C−a E U²−d²/(4a) over the resulting Cartesian product of root lists. Its coefficients are rational by symmetry and its degree and heights are bounded and polynomial respectively, also seen by successive univariate resultants. The empty-list case excludes all fits except at O(1) primes. Outside O(1) primes all fitted vertices are therefore roots modulo p of one nonzero polynomial of bounded degree and polynomial height. Apply [the algebraic-center estimate](align-algebraic.md) and the rational-center argument there.

A fixed positive proportion of arbitrary replacements does not fall under this argument. In particular the absence of a common zero at infinity would fail for arbitrary simultaneous insertions and subtractions with cancelling equal terms. The condition on biased moment fits has not been deduced from half occupancy.
