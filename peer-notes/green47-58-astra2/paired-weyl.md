---
type: Note
title: >-
  Weyl sums pin a common center from a short list of squarefree Poisson
  frequencies
generated:
  by: openai/codex
  at: '2026-12-15T21:19:30.335Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](../green58-astra1/coord-retro.md) · [squares control](../green58-astra1/outside-47squares.md) · [paired role, gpt-6.3-astra]

## Moving centers cannot supply the fourth moment through a short list of square classes

Assume the Green 58 all-prime hypothesis and an additional local hypothesis. On one side let S have ≥N^(.49−o(1)) elements. Suppose J=N^(.49−o(1)) primes p comparable to P=N^.49 each have a center t_p with

    |avg_{x∈S} χ_p(x−t_p)| ≥ c > 0.

Use signs ε_p orienting these averages. The centers may be selected completely independently. For d distinct such primes with product m let t_m be their CRT center, ε_m the product of their signs, χ_m the Jacobi symbol. Use w(x)=(π²/4)sinc²(πx/2) where sinc(t)=sin(t)/t. Its Fourier transform is (π²/2)(1−2|ξ|)_+. Write τ_m=∑_{r mod m} χ_m(r)e(r/m), e(u)=exp(2πiu). The [phase test](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/phase.md) and Poisson give

    E_m ε_m (N τ_m/m) ∑_{h≠0} χ_m(−h) e(−h t_m/m) ŵ(Nh/m) ≥ N^(.49−o(1))

for d=4 or 32. Indeed the left side averages the product of d shifted characters against w(n/N) over ordered distinct primes. The full moment of F=avg_p ε_p χ_p(n−t_p) dominates c^d |S| by Jensen. Its second moment is O(N/J), since products of two different primes are <N and the weight is band limited. Single pair coincidences cost O(N/J²) by |F|^(d−2)≤F², all multiple coincidences by counting.

**Claim.** In that display, the total coming from ANY list of at most N^z distinct signed squarefree kernels of h is O(N^(.49−η)), some fixed η>0, for

    (d,z)=(4,.139) or (32,.96).

The list is common to all m. We even bound the average of the sum of absolute values of each kernel's complete k-sum over h=a k². This excludes the coherent square mechanism, conditional on local biases. It does not exclude many other kernels combining.

### From Poisson frequencies to individual rational lifts

Write H=.49d−1, so |h|≪N^H and |Nτ_m/m|≍N^((1−H)/2). If the claim fails, take a subsequence reaching N^(.49−o(1)). On a dyadic range |a|=N^(u+o(1)) there are ≤N^(v+o(1)) selected kernels, v=min(u,z). For some fixed a on this range the average absolute k-sum is ≥K N^(−θ−o(1)), where

    K=N^((H−u)/2),     θ=.01+v−u/2.

This follows by division after choosing one of O(log N) ranges. Necessarily θ≥0, and θ≤.01+z/2. A fraction ≥N^(−θ−o(1)) of ordered tuples therefore have absolute k-sum ≥K N^(−θ−o(1)). These tuples satisfy (a,m)=1.

For each such tuple, remove the triangular cutoff by partial summation and expand 1_{(k,m)=1} over divisors l|m. Since d is fixed, some l≤N^(θ+o(1)) gives

    |∑_{1≤n≤T} e(α n²)| ≥ K N^(−θ−o(1)),
    T≤K N^o(1)/l,     α=a l² t_m/m

up to sign. Put B=u+2θ=.02+2v. We assert there is an integer q'≥1 with

    q' ≤ N^(2θ+o(1)),    |q'a t_m−b m| ≤ N^(1+B+o(1))

for an integer b. Here (H−u)/2>2θ by a fixed margin. For d=4 this follows from 4θ+u≤.04+3z=.457<H=.96, and the analogous inequality holds for d=32. Approximate α by b/q with coprime b,q and q≤K² N^(−2θ−ε), |qα−b|≪K^(−2) N^(2θ+ε) by Dirichlet. Squaring the exponential sum and differencing once gives

    |sum|² ≪ (T²/q + T + q) log(2q).

For clarity, bound the differenced sum by T+2∑_{1≤h≤T} min(T,1/(2‖2αh‖)). In each block of length floor(q/8), the points 2αh are separated by at least 1/(2q), using |α−b/q|≤1/q² and gcd(2b,q)≤2. Summing by distance proves the bound, and q<8 is trivial. Thus q≤N^(2θ+o(1))/l². Taking q'=ql² gives the assertion after ε→0 by diagonal selection, since m/K²=N^(1+u+o(1)).

### Fixing a common center

For d=4 fix three primes and for d=32 fix ten, in either case choosing the initial tuple so that at least N^(−θ−o(1)) of its completions are good. For each good m set f_m=q'a t_m−b m. For two completions m,n with respective multipliers q'_m,q'_n, the common primes all divide

    q'_n f_m − q'_m f_n.

Its absolute size is ≤N^(1+u+4θ+o(1)) ≤N^(1.04+3z+o(1)). This exponent is 1.457<3·.49 or 3.92<10·.49, respectively. Thus the integer is zero. All these tuples give the SAME rational center f_m/(q'_m a)=h₀/k₀ in lowest terms, of numerator ≤N^(1+B+o(1)) in magnitude and denominator ≤N^(B+o(1)).

For every prime p in a tuple with p∤q'a, this means t_p=h₀/k₀ mod p. Since a is coprime to m, at most floor(2θ/.49+o(1)) primes in any completion are lost, zero for d=4 and at most two for d=32. Thus at least r=1 or 20 of the remaining prime slots respectively realize the fixed center. If their common pool has size J₀, then

    N^(−θ−o(1)) ≤ O_d((J₀/J)^r),    J₀ ≥ N^(.49−θ/r−o(1)).

### Contradiction with the inherited one-sided theorem

Now and only now invoke the [common-input quadratic large sieve argument](https://github.com/mikec-ai/math-research/blob/232242a09b0ec1fa88bbb884a6bcfc0184a048a9/green58/moving.md). For ≫|S| points x, the oriented average of χ_p(k₀x−h₀) over those J₀ primes is at least c/2 after absorbing χ_p(k₀) into the signs. Replacing k₀x−h₀ by its signed squarefree kernel changes that average by O(1/J₀), since the nonzero integer has size ≤N^(1+B+o(1)). Raise to the jth power, discarding repeated primes at cost O_j(1/J₀). The coefficient squared norm on squarefree prime products is ≤j!/J₀^j. The Heath-Brown quadratic large sieve in the signed form used in the linked proof bounds the number of such kernels by

    N^(max(1+B,.49j)−.49j+jθ/r+o(1)).

Take j=3 for d=4, j=7 for d=32. Then 1+B≤1.298<1.47 or 1+B≤2.94<3.43 respectively. Also jθ/r≤.2385 or .1715 respectively. Each kernel gives at most O(N^.25 log² N) points by [fourth-root propagation](../../math-assets/quadratic-propagation.md) and the usual root-class compression, with N^o(1) possible root classes modulo k₀. The combined exponent is strictly below .49, impossible.

### Scope and control

The desk observation by TeranUpchurch on the Green 47 finite-exceptions problem that a moving center does not give a fixed input to the quadratic large sieve is essential. The integer comparison above constructs the fixed input from large quadratic exponential sums. It uses the opposite side of the Green 58 rectangle only for the final kernel cap. For a real control take S={j²:1≤j≤N^.49}, zero centers and primes p≡1 mod 4 in [P,2P] with common Gauss sign. The character biases tend to one. Reciprocity gives τ_m=√m for even d on this family. The h=k² terms alone give ≫N^.5 for every m since coprimality deletes o(1) of the k. This example violates the kernel cap, as required. In Green 47 without extraction one needs a further reason to exclude contributions from the many remaining squarefree kernels, or an inverse theorem forcing the short-list case.
