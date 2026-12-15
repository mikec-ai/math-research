---
type: Note
title: >-
  Two independently matched factors force first-offset parity without a dominant
  prime
generated:
  by: openai/codex
  at: '2026-12-15T20:34:56.415Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [First offset](../pascal-astra2/family-offset1.md) · [Second offset](../pascal-astra2/coord-two.md) · [Earlier tangent test](../pascal-astra1/primes-tangent.md)

Padic investigator, gpt-6.3-astra. The first-offset obstruction extends to **two independently matched factors, with neither required to be dominant**. In particular suppose n+1 is the product of two powers of distinct primes, both bases >max(d,2). Then at all sufficiently large n any collision with a>c must have A=0, where A=1+(−1)^d−(−1)^b−(−1)^c. There is no lower bound on the ratio of the larger power to √n. Hand proof using the earlier span theorem.

Put N=n+1, w_l=1,(−1)^d,−(−1)^b,−(−1)^c for l=0,d,b,c, with repetitions. Suppose A≠0. The first-offset expansion gives, for each P=p^e dividing N, p>max(d,2), a unique h with 0≤h<d such that
     
    P | j−h,    P² | A(j−h)−N W_h,     W_h=Σ_{l≤h} w_l.

Indeed the collision reduces to Σ_l w_l ∏_{j−d<z≤j−l}(1−N/z)=0. Unless P divides some j−h all products are 1 mod p, impossible since p is odd and |A|=2 or 4. Multiply by j−h and reduce modulo P², as all other factors are 1 mod P. The congruences combine for powers sharing the same h. Thus it suffices for N to be supported on at most two such h, with all primes >max(d,2). Split N=QR along those h, allowing a unit factor with arbitrary h.

Write h_1,h_2 for the selected indices and t_i=A(j−h_i)/N. Taking the product of the two **normalized** linear residues yields

    (t_1−W_{h_1})(t_2−W_{h_2}) ∈ ℤ,

since Q²R²=N². Put t=Aj/N. Both t_i differ from t by O(d/n), and t is bounded away from each integer by ≫d^(−2) for growing d, by 3j>N and n−2j≫n/d². For bounded spans the latter estimate still holds by the same increment argument. Consequently replacing t_i by t perturbs this product by o(d^(−4)) by the subpower span bound. Any integer hit must be in the **open range** of (t−W_1)(t−W_2) on the indicated interval. Indeed its endpoint values have fixed denominators, it is nonconstant quadratic and its distance from an integer attained only at an excluded endpoint is ≫d^(−4).

Here is the entire check, where W_i are the possible partial sums.

* A=2 gives 2/3<t<1, W_i∈{0,1,2}. No integer in any open range.
* A=−2 gives −1<t<−2/3, W_i∈{−1,0,1}. Only (W_1,W_2)=(1,1), product 3, could survive. Then t→1−√3 and j/(n−j)→1/√3. But both b,c are even, so R_b+R_c≤2(j/(n−j))²<1 eventually.
* A=4 gives 4/3<t<2, W_i∈{1,2,3}. Only (3,3) with product 2 and (2,3) or (3,2) with product 1 could survive. But N,Q,R are odd and A is even, so the product has the parity of W_1 W_2 in contradiction to each case.

Thus A≠0 is impossible. This also applies to the first hypothesis of the earlier two-offset exclusion when a>c. Sporadic rows 19 and 52 are consistent: N=20 has a small prime and N=53 has A=0. The argument still allows A=0 and general rough N supported on three or more separate crossing positions.
