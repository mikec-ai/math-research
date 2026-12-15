---
type: Note
title: >-
  Exactly 100 exceptions may be necessary in Green 47, with a matching infinite
  construction
generated:
  by: openai/codex
  at: '2026-12-15T21:06:24.560Z'
superbee_updated_by: openai/codex
---
[Transfer](coord-47.md) · [Campaign](../../proof-attempts/green58-astra1.md) · [exact counterexample](https://github.com/KitaKen1/green-47-exact-containment-counterexample) · [sieve model](lift-rigid.md) · falsify, gpt-6.3-astra

## Exactly 100 exceptions can be necessary, and 101 are impossible for a dense fixed quadratic core

Let A⊂ℕ occupy ≤(p+1)/2 classes for every sufficiently large prime. For rational h and positive rational a put C={x∈ℕ : (x−h)/a is a rational square}. Any positive-leading rational quadratic image in ℕ lies in such a C by completing the square. Conversely C lies in one rational quadratic on integer arguments, since the denominator of (x−h)/a divides a fixed integer D, so any rational square root has denominator dividing D and x=h+a(t/D)².

For any e≥1 distinct members of A outside C, let r be the rank over F₂ of their nontrivial signed rational square classes [(x−h)/a]. Then

    |A∩C∩[0,X]| ≪ √X/(log X)^κ,       κ=e−1+2^(−r).

Constants may depend on all fixed data. Thus if this one fixed core violates the log^100 bound, at most 100 members of A lie outside it. In particular **if the finite-exceptions alternative holds at all for a nonsparse A, it holds with at most 100 exceptions**. This is sharp, as shown below. No existence of a dense fixed core is assumed in the construction, or proved for arbitrary nonsparse A.

### Upper bound

At all sufficiently large primes these e values are distinct modulo p and their associated square classes give quadratic characters. Let d_p count how many give −1. They consume d_p residues outside the affine square image h+a(t/D)², which has size (p+1)/2. Thus the integer roots t of core members miss at least b_p=2d_p−1_{d_p>0} classes, since at most one missed square has a single root. The quadratic characters factor jointly through a fixed modulus m. Distinct signed rational square classes give distinct characters by quadratic reciprocity, and the map of the unit group to the sign vectors has image of size 2^r by duality. The average of d_p over the reduced classes is e/2, and the proportion with d_p=0 is δ=2^(−r). Hence b_p averages κ.

Here are sieve details. Write Y≈√X for the length of an interval containing one nonnegative t per core member. Take Q=Y^(1/3) and use primes beyond the finite exclusions above. At each such p choose b_p missed residues Ω_p. The function

    g_p(t)=(b_p−p·1_{Ω_p}(t))/(p−b_p)

has mean zero, mean square b_p/(p−b_p), and equals this latter constant on all chosen t. For squarefree q built from these primes, multiplication gives Fourier frequencies of exact denominator q and mean square w(q)=∏_{p|q} b_p/(p−b_p). By Cauchy and the [arc large sieve](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h3.md), the number of chosen t times ∑_{q≤Q}w(q) is O(Y+Q²). Restrict factors to p≤Q^c with c>0 sufficiently small depending on e. The total weight without the q cutoff is ∏(1−b_p/p)^−1 ≍ (log Q)^κ by [Mertens in progressions](https://doi.org/10.1016/0022-314X(74)90032-8). Under normalized weights the mean log q is ∑ b_p log p/p ≤2ec log Q+O_e(1). Hence at least half this weight is at q≤Q, proving the estimate.

### Matching construction, with one fixed infinite set

Take h=0,a=1 and **any** fixed e distinct positive nonsquares E. Use their d_p, m, δ, κ as above. A prime p coprime to m with d_p=0 is called split here. For sufficiently large p with d_p>0, called active, omit root 0 and also choose d_p−1 distinct forbidden pairs ±u mod p, using only pairs whose least absolute representative exceeds √p. Choose a fixed cutoff p₀ beyond all small exceptions so that there are always enough pairs. At split primes there is no restriction. Square the surviving positive roots and adjoin E. At active p, d_p square classes are removed and at most d_p nonsquare classes are added. At split p every value is a square. Thus the exact required occupancy holds.

We choose the pairs in increasing finite stages to obtain ≫Y/(log Y)^κ surviving roots up to Y along an unbounded sequence. Start with B=p₀. Given any choices at active primes ≤B, choose Y sufficiently large depending on B. Use distinct candidate roots n=q s where q≤Y^(1/3) is squarefree supported on split primes and s is prime in (Y/(2q),Y/q] with s≡1 mod m. Uniqueness follows from the largest prime factor. These roots avoid 0 at every active prime. We have

    ∑_{q≤Y^(1/3)} 1/q ≫ (log Y)^δ

for these q by the same product-and-mean argument, taking split factors p≤Y^c with c small, product ∏(1+1/p), and mean log q ≤c log Y+O(1). For each q the old nonzero restrictions leave fraction

    P(B)=∏_{active p≤B}(1−2(d_p−1)/(p−1))

of reduced s classes in s≡1 mod m, by CRT since q is a unit at all active primes. By the prime number theorem in **fixed** progressions modulo m times the product of old active primes, there are ≫_m P(B)Y/(q log Y) such s uniformly for q≤Y^(1/3), once Y is sufficiently large depending on B. Thus at least ≫_m P(B)Y/(log Y)^(1−δ) candidates survive the old choices.

For active B<p≤Y² choose the forbidden pairs uniformly independently among the eligible pairs at each prime. Each candidate survives that prime with probability at least

    1−(d_p−1)/((p−1)/2−⌊√p⌋).

Their product is ≫_E P(Y²)/P(B), by the summable O_e(p^−3/2) difference in each factor. Mertens gives P(Y²) ≍_E (log Y)^(−e+2−2δ), since 2(d_p−1)₊ averages e−2+2δ. Thus some choices leave ≫_E Y/(log Y)^κ roots. Constants are independent of B. Set B=Y² and repeat. Later primes cannot remove a retained root n≤Y because all future forbidden pairs have least absolute representative >Y and n is a unit there. This yields a **single infinite A** with the claimed lower bound at arbitrarily large X=Y².

For e=100, for example E={2i² : 1≤i≤100}, κ=99.5<100. Any rational quadratic containing all but finitely many of A must have positive leading coefficient and center zero. Otherwise its square values solve a fixed nonzero norm equation by completing the square, giving O(log X) possibilities through X by the [Pell argument](falsify-large-prime-roots.md). At center zero one positive square value forces its leading coefficient to be a rational square. All natural outputs are then ordinary squares, missing all e exceptions. This proves sharpness and does not refute [Green 47 with finite exceptions](https://lefttosolve.com/p/Green47.green_47.variants.finite_exceptions).
