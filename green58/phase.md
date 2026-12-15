# A signed fourth-moment test for arbitrary moving centers

Fix P=N^0.49 and J=N^{0.49−o(1)} distinct primes p in [P,2P]. Suppose S⊆[1,N] contains at least N^{0.49−o(1)} points. For each p suppose some residue t_p satisfies

    |E_{x∈S} χ_p(x−t_p)| ≥ c > 0,

where χ_p is the Legendre symbol and c is fixed. No relation between the centers is assumed. Choose signs ε_p orienting these averages positively.

Let w≥0 be a fixed smooth compactly supported function on ℝ dominating 1 on [0,1], and put

    F(n)=J^{−1}∑_p ε_p χ_p(n−t_p),
    C_m(t)=∑_{n∈ℤ} w(n/N) χ_m(n−t),

where χ_m is the Jacobi symbol for a squarefree odd modulus m. For m a product of distinct selected primes write t_m for the Chinese remainder lift and ε_m for the product of their signs. Then

    E_{m=pqrs} ε_m C_m(t_m) ≥ N^{0.49−o(1)},

averaging uniformly over products of four distinct selected primes.

Indeed Hölder on S gives ∑ w(n/N)F(n)^4 ≥ c⁴|S|. Also ∑ w(n/N) F(n)² ≪ N/J+1. The diagonal gives O(N/J) and the off-diagonal involves C_{pq}(t_{pq}) which is O(N^{−10}) by smooth Poisson summation since pq ≪ N^.98 and χ_{pq} is primitive nonprincipal. To bound repeated indices in the fourth moment, use inclusion-exclusion over the six pair coincidences. Each single coincidence contributes absolutely O(J^{−1}∑ w F²) after summing the two unconstrained indices. Two or more distinct coincidences leave at most two free indices and cost O(N/J²). This gives O(N^{.02+o(1)}) in total and proves the claim.

## Size of the gap

For a single quadruple the exact mean square over t mod m is

    E_t |C_m(t)|² = (N²/m) ∑_{u mod m, gcd(u,m)=1} |∑_{j∈ℤ} ŵ(N(u/m+j))|²
                   = (N²/m) ∑_{u∈ℤ, gcd(u,m)=1} |ŵ(Nu/m)|² + O_w(N^{-10})
                   = (∫ |w|²+o(1))N,

using the primitive Gauss sum, Parseval and the Riemann sum. For representatives |u|≤m/2 all aliases j≠0 sum to O_{w,A}(N^{−A}) by rapid Fourier decay for any A>1, giving the second equality. Omitting multiples of any prime divisor costs O(1/P+N/m) after normalization by N, by rapid decay. Thus the required signed correlation is only N^{−.01−o(1)} of the individual root-mean-square size. An RMS bound alone cannot exclude it. Conversely independent random t_p produce a vanishing signed average for any fixed signs in the following second-moment sense. For two different quadruples a prime dividing just one modulus occurs, so independence and the mean-zero character make the mixed expectation zero. The squared norm of the signed average is therefore O(N/J⁴), even though the four-prime lifts are dependent. This is not a uniform estimate for data-dependent centers and signs.

The precise remaining question is whether polynomial-scale signed correlation can occur for assignments lacking any popular small-height rational center. A fixed center permits multiplicative large-sieve amplification. Arbitrary CRT lifts lose the common input to that argument. Conversely ruling out this kind of correlation by itself would still require a separate reduction to local quadratic biases.

## Complementary signs and the cubic moment

Suppose the oriented means on A and D=−B are respectively ≥c and ≤−c at every selected prime. The unrestricted odd moment can vanish identically. Take A=B={j² : 1≤j≤floor(P)}, select primes P<p≤2P congruent to 3 mod 4, and take zero centers and all positive orientations. Every selected prime sees exactly opposite character signs and disjoint supports on A and D. Since F is odd, every even smooth weight gives zero cubic sum. This is a control for these local hypotheses alone, not an all-prime rectangle or a counterexample to the additional low-height restrictions.

There is a genuine signed cubic lower bound after inserting a sparse mask. Put A₊={x∈A:F(x)≥c/2} and D₋={x∈D:F(x)≤−c/2}. Each retains at least c/2 of its parent since |F|≤1. Then

    ∑_n (1_{A₊}(n)−1_{D₋}(n)) F(n)³ ≥ (c/2)³ (|A₊|+|D₋|).

After cubic expansion repeated indices cost O((|A₊|+|D₋|)/J), so the signed triple average survives. But the mask depends on F and its arbitrary sparse Fourier transform prevents the smooth Poisson estimate. Cauchy to eliminate the mask recovers a sixth-moment lower bound of order |A|+|D|, still below √N for the threshold-size sets.
