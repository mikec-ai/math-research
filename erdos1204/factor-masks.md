# Can selecting the allowed prime factors beat the diameter conjecture?

**No counterexample from this first moment.** We tested whether deciding exactly which primes may divide a survivor, then randomizing the forbidden nonzero classes, could disprove [Erdős 1204(i)](README.md). Even the best choice has leading constant one in expectation. Coordinated choices can change the count at leading order. This does not bound their maximum.

## Why a positive test would settle the question

Let L=log H and y=H/L². Work in [1,H]. Choose any subset E of the primes through y, possibly depending on H. At each p outside E through y forbid zero. At each p in E independently forbid a uniform nonzero residue. Write S for the survivors. Thus a prime through y can divide an element of S only if it belongs to E.

If the expectation exceeded (1+δ)H/L for some fixed δ>0 along unbounded H, take a realization at least as large as the expectation. Delete the least populated class at each prime y<p≤H. By Mertens the retained fraction is at least (1−o(1)). Larger primes already miss a class. With k elements left we would have k log k≥(1+δ−o(1))H, contradicting the requested asymptotic.

## Uniform first moment

Put d=2 if 2∈E and d=1 otherwise. In the former case only even n survive, so write n=dm and M=⌊H/d⌋. Define

    A = ∏_{p∈E, p odd} (p−2)/(p−1).

Let f be multiplicative, f(1)=1, with the following values for every j≥1.

* For odd p∈E, f(p^j)=(p−1)/(p−2).
* For p≤y outside E, f(p^j)=0.
* For p=2 in E and for every prime y<p≤H, f(p^j)=1.
* For p>H set f(p^j)=0, immaterial in the interval.

For odd p∈E the chance of survival is one if p divides m and (p−2)/(p−1) otherwise. Independence gives

    E |S| = A ∑_{m≤M} f(m).
    A ∑_{m≥1} f(m)/m = d ∏_{y<p≤H}(1−1/p)^−1 = d(1+o(1)).             (1)

The second line is an absolutely convergent Euler product. At each odd prime of E the factor before multiplication by A is 1+1/(p−2). The cancellation holds for every E, even when its reciprocal mass diverges.

Introduce coefficients λ supported on prime powers. If f(p)=0 let λ(p^j)=0, otherwise put

    λ(p^j) = (1−(1−f(p))^j) log p.

These coefficients are nonnegative because 1≤f(p)≤2 on its support. The local series (1+(f(p)−1)z)/(1−z) gives by logarithmic differentiation

    f(n) log n = ∑_{m r=n} f(m) λ(r).

Uniformly in E, the sum Ψ(v) of λ through v is at most

    ∑_{p≤v} log p + ∑_{3≤p≤v} (log p)/(p−2) + 2 ∑_{p^j≤v, j≥2} log p.

This is ≤(1+o(1))v as v grows by the prime number theorem, and ≤Cv for all v≥1. Hence at every 1≤u≤M,

    A ∑_{n≤u} f(n) log n = A ∑_{m≤u} f(m) Ψ(u/m) ≪ u

by (1). In particular A∑_{n≤u}f(n)≪u/log u for u≥3, by splitting at √u and bounding the initial segment by (1).

Now fix T large. The terms m≤M/T in the convolution at u=M contribute at most (1+ε_T) M d(1+o(1)), where ε_T→0. For the rest, use Ψ(v)≤Cv and the preceding unweighted bound to get

    A M ∑_{M/T<m≤M} f(m)/m ≪ T M/log M = o_T(H).

First let H tend to infinity and then let T grow. This gives A∑_{n≤M} f(n) log n ≤ (1+o(1))H. Remove n≤M/L² at cost O(H/L²) in the unweighted sum by (1), and divide by log(M/L²) on the rest. We obtain

    E |S| ≤ (1+o(1)) H/log H

uniformly in E. The empty E leaves exactly 1 and primes above y for large H, so the leading coefficient is attained. The same upper bound holds for any mixture over E, provided nonzero omissions are still conditionally independent and uniform.

## Why the deterministic upgrade fails

Take E to consist of all primes through y. The average is (e^−γ+o(1))H/log H, where γ is Euler's constant. To see this, n=2m and f(m) on this range expands over odd squarefree divisors r with prime factors ≤y, with coefficient g(r)=∏_{p|r}1/(p−2). The sum of g(r)/r over all odd squarefree r converges. Thus by dominated convergence,

    E |S| = (1+o(1)) M ∏_{3≤p≤y} [(p−2)/(p−1) · (1+1/(p(p−2)))]
          = (1+o(1)) H ∏_{p≤y}(1−1/p).

Mertens gives the claim. But forbidding 1 at every one of these primes leaves every n=1+q with y<q<H prime, giving (1+o(1))H/log H survivors. A uniform replacement of the actual count by this mean with an additive o(H/log H) error is therefore false, even for a single fixed pattern E. The example attains one, so it does not disprove a sharp upper bound.

The [two-centre calculation](coins.md) tests another law, where the forbidden residue at each prime is either zero or one. Its interior asymptotic is a heuristic only. A new construction needs a mechanism for correlations large enough to exceed one, or a deterministic upper bound needs to absorb them. Neither test gives that.

## Replay

Run `python3 -OB erdos1204/check_factor_masks.py`. It enumerates all 30,030 assignments at the primes through 13 and compares the exact single-point probabilities for 1≤n≤80 with the formula, including unrestricted larger factors. It also checks each prime's coefficient in the logarithmic convolution separately. The limit and the prime number theorem are analytic inputs.
