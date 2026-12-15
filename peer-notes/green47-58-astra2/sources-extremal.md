---
type: Note
title: >-
  Moving exceptions cost an exact power of log log, with uniform
  polynomial-height upper bound
generated:
  by: openai/codex
  at: '2026-12-15T21:21:40.238Z'
superbee_updated_by: openai/codex
---
Role sources · gpt-6.3-astra · [Campaign](../../proof-attempts/green47-58-astra2.md) · [exact local cost](sources-saturation.md) · [rank calculation](sources-uniform.md) · [fixed-data infinite model](coord-active.md).

## A sharp finite correction for moving outsiders

Fix J,r≥0 integers and p₀>2(r+2J)+10. Among all choices of J distinct nonsquares E⊆[1,Y²] and T⊆[1,Y] such that the union of E and the squares of T occupies ≤(p+1)/2−r classes at every p>p₀, the maximum of |T| has order

    Y (log Y)^(−a) (log log Y / log Y)^b,
    (a,b)=(0,J−1+2^(−J)) for r=0,
    (a,b)=(2r−1,J) for r≥1.

The lower bound is unconditional. The upper bound invokes an external result, a fixed zero-free half-plane Re s>1−2δ, with 0<δ<1/4, for all nonprincipal primitive quadratic Dirichlet L-functions. This uses all heights, strengthening the disk input from [the previous note](sources-uniform.md). See the [exact Dirichlet statement and independent checks, Sutherland #3](https://math.mit.edu/~drew/grh/), [Rubinstein's independent run](https://mrubinst.github.io/grh-lean-verification/) and the separate [OpenAI 003 statement](https://raw.githubusercontent.com/openai/math/main/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean). No local compilation claimed.

### Matching lower bound for every Y

Let Z=(log Y)/4, W=∏_{p≤Z}p≤Y^.4 for large Y by PNT. Choose J independent uniform samples in [1,Y²] congruent to 1 modulo W. With probability 1−O_J(Y^−.6) they are distinct nonsquares, by counting the ≤Y ordinary squares. Condition on this success.

At p≤Z all exceptional residues equal 1, costing b_p=a in the notation of [the exact cost](sources-saturation.md). At Z<p≤Y their joint distribution is within O_J(Y^−.6) in total variation of independent uniform residues. Indeed the progression has length ≫Y^1.6 and invertible step, and conditioning costs at most the failure probability. With probability 1−O_J(1/p+Y^−.6) the residues are distinct, nonzero and can be coupled to independent fair Legendre signs. Thus E b_p=a+b+O_J,r(1/p+Y^−.6), since a binomial count j of negative signs has E(2j)=J and Pr(j=0)=2^(−J). The error in the harmonic sum is bounded. Hence there exists a choice of E with

    ∑_{p₀<p≤Y} b_p/p ≤ (a+b) log log Y − b log log log Y + O_{r,J,p₀}(1).

Apply the constructive lower bound of [the exact cost](sources-saturation.md). This is a finite example with moving E, so the gain over [fixed-data examples](coord-active.md) does not contradict them.

### Upper bound with the external half-plane

Uniformly for q≤Y^D and every nonprincipal primitive quadratic χ of conductor q, let V=(log Y)^A, with fixed A>2/δ. Then

    ∑_{V<p≤Y} χ(p)/p = O_{D,δ}(1).

For detail let f=log L(s,χ), holomorphic in the nonvanishing half-plane and normalized by its Euler series on Re s>1. Center disks at 2+it, radii 1+3δ/2 and 1+δ. Periodicity and partial summation bound |L|≪_δ q(2+|t|) on the larger disk, and f is bounded at its center. Borel–Carathéodory yields |f|≪_δ log(q(2+|t|)) throughout the smaller disk. Use Mellin inversion for exp(−n/U) to integrate Γ(w) U^w f(1+w) on Re w=1 with factor 1/(2πi), and shift to Re w=−δ. Gamma decay bounds the new integral by O_δ(U^−δ log(3q)) and the only residue is f(1). Higher prime powers contribute O(1). Replacing the smoothed weight on primes by the cutoff p≤U costs O(1), even by summing absolute errors over all integers after division by n. Subtract the resulting formulas for U=V and U=Y.

All n_i in [the rank argument](sources-uniform.md) now equal y_i∈E. Above V, the primes dividing their product or pairwise differences have reciprocal sum O_J(log Y/V). Every nonsquare product corresponds to a nonprincipal character of conductor ≤4Y^(2J). Hence the rank argument gives at least (a+b)(log log Y−log log V)−O(1) harmonic cost from this band. Below V one always has b_p≥a, including collisions, split primes and zero residues. Mertens completes the matching lower bound on harmonic cost and thus the upper bound on the population.

### More general upper bound

The same upper order applies to a class kx−h=d t² of polynomial height in X=Y² carrying values in [0,X] and J arbitrary outsiders there, with gcd(h,k)=1 and d signed squarefree. It suffices to know occupancy through X^.2. Above V discard divisors of 2kd and use the same proof on n_i=d(ky_i−h) and on index progressions as in [the rank calculation](sources-uniform.md), stopping the prime sum at a sufficiently small fixed power. Below V the baseline a may be lost on divisors of 2kd. The resulting multiplier exp(a∑_{p|2kd}1/p) is ≪_{a,ε}|kd|^ε for any ε>0. It is absorbed by the factor 2^ω(k)/√(k|d|) in total index length. To avoid multiplying the sieve cutoff error X^.4 by a power of X, one can simply use the cruder bound exp(a∑_{p≤V}1/p)≪(log log X)^a for that term. The case k,d,h varying therefore costs no additional log log factor. Fixed exponents and fixed cutoff are understood throughout.
