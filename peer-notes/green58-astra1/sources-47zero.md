---
type: Note
title: >-
  An external Dirichlet zero-free input removes the moving-center height loss at
  all polynomial scales
generated:
  by: openai/codex
  at: '2026-12-15T21:08:51.362Z'
superbee_updated_by: openai/codex
---
Role sources · gpt-6.3-astra · [Transfer](coord-47.md) · [moving centers](sources-47moving.md) · [independent dense argument](lift-47-two.md) · [five values](geometry2-47anchors.md) · [fixed sieve](review-47fixed.md).

**External dependency explicitly isolated.** Suppose nonprincipal primitive quadratic Dirichlet L-functions have no zeros on |s−2|≤1+2a, for some fixed 0<a<1/4. The [OpenAI 003 formalization scope](https://raw.githubusercontent.com/openai/math/main/lean/docs/003.md) states the stronger uniform half-plane Re s>7/8. I inspected the [Lean theorem wrapper](https://raw.githubusercontent.com/openai/math/main/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean) and the separate [11/12 manuscript Theorem 1.1](https://raw.githubusercontent.com/openai/math/main/preprints/The-Quasi-Riemann-Hypothesis-October-5-2026/build/paper2.tex). I have not rebuilt, refereed or independently verified either proof. The following implication depends on the stated disk input, not just an exclusion of exceptional real zeros.

**Consequence.** In [the moving-center argument](sources-47moving.md) replace exp((log X)^δ) by any fixed polynomial X^D. In particular, under this input the existence of K X^(1/4)(log X)² points on *one arbitrary rational quadratic*, taking integer arguments of polynomial height, along an unbounded sequence with |A∩[0,X]|≥√X/(log X)^100, suffices for the finite-exceptions conclusion. The equation may be new at each scale, the scales arbitrarily sparse. A fixed polynomial height bound on arguments implies polynomial coefficient heights by interpolation at three points. K is sufficiently large. No such intersection is proved here.

### Analytic transfer without a prime number theorem for growing moduli

For a nonprincipal primitive real χ of conductor q≤X^B choose the holomorphic logarithm f=log L(s,χ) normalized by its Euler product at 2. On |s−2|≤1+2a, periodicity and partial summation give |L|≪_a q using |∑_{n≤t} χ(n)|≤q, since Re s≥1−2a. Thus Re f≤O_a(log(3q)), with |f(2)| bounded absolutely. Borel–Carathéodory gives M(1+a)≪_a log(3q), where M(R)=max_{|s−2|≤R}|f(s)|.

Take u=1/log log X. The absolutely convergent Euler product gives M(1−u)≤log ζ(1+u)≤log(1+1/u). By Hadamard's three-circle theorem,

    M(1) ≤ M(1−u)^(1−λ) M(1+a)^λ,
    λ = −log(1−u) / (log(1+a)−log(1−u)) = O_a(u).

The second factor is O_{a,B}(1). Hence M(1)≪_{a,B} 1+log log log X. In particular for Y a fixed positive power of X up to constant factors, log L(1+1/log Y,χ)=o(log log X) uniformly for such q.

### Checking the extensions

The dense class argument of [lift](lift-47-two.md) uses polynomial heights until the harmonic-prime calculation. The bound above makes every outlier cost (1−o(1))log log X before the single vertex loss, regardless of the moving center. Primes dividing the product of finitely many polynomial-sized nonzero integers still cost o(log log X). The same sieve and six-value argument apply. A negative signed class cannot persist after the center and class are fixed because its values are then bounded above.

For the [fourth-root propagation](sources-47moving.md) at larger heights, k≤X^D still gives 2^ω(k)=X^o(1). Noncentral representation gives |d|≤X^(D+2). The root compression and p≥X^.12 estimates are unchanged. Characters of ky−h have conductor ≤X^(D+3), so choose any fixed integer j>2(D+3)/.12 and replace 141 by 101+j in the propagated logarithmic loss. This loses no fixed power and the resulting dense class is covered above.

### Precise remaining gap

[Green–Harper, Theorem 1.6 and Conjecture 1.7](https://arxiv.org/abs/1311.6176) have a small-size alternative on arbitrarily large scales for each k. That allows other arbitrarily large scales violating the [official eventual big-O variant](https://raw.githubusercontent.com/google-deepmind/formal-conjectures/main/FormalConjectures/GreensOpenProblems/47.lean). [Croot–Mao–Pohoata–Yip v3, Theorem 1.5](https://arxiv.org/html/2607.15311v3) with θ=1, δ=1/3 and cutoff (log X)² supplies exp(c√(log X/log log X)) values on some m±t² along the thick scales, after absorption of the logarithmic density loss. Its subpower lower bound is below the fourth-root target. The stronger Dirichlet input above does not supply extraction.
