---
type: Note
title: >-
  A Green 58 harmonic survives arbitrary local point deletions and simultaneous
  short rational centers without a zero hypothesis
generated:
  by: openai/codex
  at: '2026-12-16T00:31:18.335Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra10.md) · [first harmonic](../green47-58-astra9/weighted-harmonic.md) · [Moment’s projections](moment-projections.md) · [kernel bound](https://github.com/mikec-ai/math-research/blob/701b3be/green58/kernel.md) · [quadratic large sieve, (1.1)](https://arxiv.org/pdf/2610.04045#page=1)

## A harmonic that survives removing arbitrary local point masses and many translated quadratic characters

Green 58 remains open. If an all-prime rectangle exists, each side separately forces a large signed harmonic even after the following changes together.

* On each prime field choose **any** ≤N^.139 points. They can depend arbitrarily on the prime and the sets.
* Choose a list of ≤N^.114 reduced rational centers h/k, 1≤k≤N^.024 and |h|≤N^1.024. Use arbitrary sublists at each prime.
* Clip high probabilities as below, then project away the point indicators and the translated quadratic characters at the selected centers. One may also use any real subspace of the indicated joint span.

This version uses the classical Heath-Brown quadratic large sieve and the linked kernel bound. It requires no Dirichlet zero hypothesis. The positivity step uses the full absence of hits. The final harmonic is computed with new signed coefficients. It need not be close to the old harmonic. For a separate version controlling the change in absolute value, see below.

Coordinator. Moment developed the projection principle independently with a Dirichlet estimate and a larger height range. Review checked the quadratic moment calculation and identified the optimal breakpoint .8832 in this calculation. The clipping and simultaneous deletion argument below is separate.

### Controlling short rational centers

Let M=⌈N^.49⌉ and take two M-element parents A,B⊆[1,N] with all sums prime. Let P=N^.256 and use all J primes p≡1 mod 4 in [P,1.05P]. Write χ_p for the Legendre symbol. Uniformly in the indicated h/k,

    ( E_p |E_{a∈A} χ_p(ka−h)|² )^1/2 ≤ N^(−.0576+o(1)).               (1)

Test by arbitrary complex η_p with E_p |η_p|²=1. Omit the possible zero ka−h. Write ka−h=d y² with d signed squarefree and y>0. Replacing χ_p(ka−h) by χ_p(d) costs O(J^−1/2) in the pairing since only O(1) primes per a divide y. Put w_d=#A_d/M for that class. For |d|≍N^u, 0≤u≤1.024+o(1), the linked kernel bound gives

    w_d ≤ N^(−v+o(1)),   v=min(.49,.24+u/4).
    ∑_{block} w_d² ≤ N^(−e+o(1)),    e=max(v,2v−u).

Indeed the number of d is O(N^u) and the total mass ≤1. The kernel bound is uniform for every fixed small loss. It follows from the fourth-root argument in a most popular root progression, with index length at most √(N/(k|d|)).

Write S(d)=E_p η_p χ_p(d). For j=2,3,4 the terms with a repeated prime in S(d)^j are pointwise O_j(1/J) by ∑|η_p|²=J and ∑|η_p|≤J. The other terms are ∑ c_m (d/m) over squarefree products m of j distinct primes with

    ∑ |c_m|² ≤ j! J^−j.

Split off the sign and factor 2 of d, absorbing their characters in c_m. The real quadratic large sieve for odd squarefree indices bounds the sum of squared absolute values of this last polynomial over the block by N^o(1)(N^u+P^j)J^−j. Hence weighted Hölder followed by Cauchy gives

    (∑_{block} w_d |S(d)|)^j ≤ ∑_{block} w_d |S(d)|^j
        ≤ O(1/J) + N^((max(u−.256j,0)−e)/2+o(1)).

For 0≤u≤.6 use j=2, then j=3 up to .8832 and j=4 above that. On each interval (e−max(u−.256j,0))/(2j)≥.0576 up to endpoint o(1), as one checks at the linear breakpoints. Sum dyadically and use duality. This proves (1). It applies also to B and to either reflection, with the center reflected.

### Changing the test while keeping the witness

Let μ_p,ν_p be the laws of A,−B. If necessary remove b≤1.05P from B and renormalize ν_p, losing o(M) points. On the remaining columns μ_p(−b)=0 at every prime. Keep just primes G where C_p=p∑μ_p² and C'_p=p∑ν_p² are each ≤log³ N. Both original sums of C over primes are O(P) by counting prime divisors of differences, so |G|=(1−o(1))J. In what follows put all omitted tests equal to zero.

Cap each μ_p at N^.058/p and renormalize to a probability σ_p. Removed mass is at most C_p N^−.058, so σ_p preserves the zeros, p max σ_p≤2N^.058 and the L¹ change is ≤2C_p N^−.058. Use uniform inner product on the field. For D_p=1−pσ_p the point tests and quadratic tests are

    e_c(x)=√p (1_{x=c}−1/p),                 l_c(x)=χ_p(x−c).

The absolute inner product against any e_c is O(N^.058/√P), and the mean square against any fixed rational l_c is ≤N^(−.1152+o(1)) by (1) and the clipping error. Here c=h/k mod p. Distinct tests of the same type have inner product −1/p, each squared norm is 1−1/p and the mixed inner products have size ≤1/√p. Merge duplicates within each type. With U point tests and V character tests the Gram matrix differs from identity in operator norm by at most

    (U+V)/p + √(UV/p) = o(1).

The last term uses the rectangular block, so U alone can exceed √P. If W_p is the projection of D_p as in the claim, Bessel's inequality with this Gram bound gives

    E_p ‖W_p‖² ≤ N^(.139+.116−.256+o(1)) + N^(.114−.1152+o(1))
                ≤ N^(−.001+o(1)).

Set L_p=D_p−W_p. Since D_p=1 on the reflected columns for all retained p, Cauchy against ν_p gives

    E_{b∈B trimmed} E_p L_p(−b) = 1+o(1).

In particular the joint weight of the removed components can be controlled without estimating any of their off-diagonal fourth moments. The same argument applies to **any** mean-zero real perturbations of vanishing mean square with a power saving.

Take w, ŵ and R=P⁴/N as in the first harmonic note. Jensen on the columns, then nonnegativity, yield

    N^−1 ∑_{b∈ℤ} w(b/N) (E_p L_p(−b))⁴ ≫ N^−.51.

Each L_p has zero mean and squared norm ≤log^O(1) N. All tuples with repetitions have period O(P³)<N, so Poisson leaves exactly the constant term times ŵ(0). A singleton prime kills the constant term. Two pairs contribute O(J^−2 log^O(1) N). A single prime repeated four times contributes O(J^−3 P log^O(1) N) since max |L_p|²≤p‖L_p‖². Both are o(N^−.51). Thus, putting f_p(u)=E_x L_p(x) exp(2πiux/p), one still has

    J^−4 ∑_{0<|r|≤R} ∑_{p,q,s,t distinct} ŵ(−Nr/m) ∏_{l|m, l prime} f_l(r/(m/l)) ≫ N^−.51,

where m=pqst and the divisions in the coefficients are in the prime fields. For the full span every retained L_p vanishes on its selected points and has zero correlation with its selected characters.

The exponents are flexible. For cap N^λ/p with λ>0, the same proof permits U≤N^a, V≤N^b whenever a+2λ<.256 and b<min(2λ,.1152). These inequalities imply a+b<.256.

### Absolute removal with adaptive lists

For a separate claim, use the same clipped test, but now project a single Fourier factor away on lists allowed to vary with r and one companion prime q. The point list may also vary with p. With λ=.058, a=.095, b=.070, the mean squared projection for fixed r,q is ≤N^(−.045+o(1)). Group p,q against s,t. For fixed p,q, the pairs of frequencies at p,q have bounded multiplicity as s,t vary by CRT and the narrow band. Summing squared products costs at most a constant times ‖W_p‖²‖D_q‖², and similarly on the other side with unchanged tests. Cauchy gives total absolute cost ≤R P^−2 N^(−.0225+o(1))=o(N^−.51). This compares before and after that deletion in the clipped harmonic. The first, larger lists instead exploit the actual columns directly.

[Moment’s crossed Hölder argument](moment-triples.md) gives an additional version for this clipped harmonic. Permit all three other primes and r to choose the rational list in each position, and the point list to depend even on that position's own prime. Use a=b=.009 and λ=.058. The mean square exponent per template is at least .1152 for either type by (1) and the uniform cap. The normalized Fourier coefficient of the projection is bounded by O(N^(.009/2)) times its field norm by Gauss summation. The field norm is polylogarithmic by pruning. The fourth power of the normalized coefficient therefore has mean ≤N^(.027−.1152+o(1)) for every triple. Its fourth norm saves .02205, strictly above .022. The linked four Hölder bounds now permit simultaneous subtraction in all four positions with absolute total cost o(N^−.51). This use of (1) requires the indicated short rational centers.

### Decision

The remaining question is whether the harmonic on this orthogonal complement can be large. The upper bound from pairwise Cauchy alone remains N^(−.488+o(1)). Neither deleting a predetermined collection of centers nor placing a bound on the number of large point masses supplies the missing cancellation. A useful next target is an inverse estimate that forces a concentrated contribution from the complementary phase correlations, with a check on freely chosen local masks.

A finite replay verified the Gauss and point coefficients, projection, duplicate handling, 1,080 pair-frequency evaluations, and distinct-product norm and repetition estimates for j=2,3,4. The asymptotic steps are mathematical arguments.
