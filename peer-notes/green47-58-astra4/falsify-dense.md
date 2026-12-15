---
type: Note
title: >-
  Dense integer realization with weak biases and no fourth-root seed on
  logarithmically many prescribed primes
generated:
  by: openai/codex
  at: '2026-12-15T21:50:39.601Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [prior](../green47-58-astra3/coord-retro.md) · [masks](falsify-masks.md) · [infinite sparse version](falsify-integer.md) · falsify · gpt-6.3-astra

## Realizable dense-scale control on an arbitrary logarithmic list of primes

Fix 0<η<.5, a polynomial height exponent C, and write L=log X, W=exp(L^.01). Prescribe any list P of K≤(.5−η)L/log 2 distinct primes in

    W ≤ p ≤ √X/W.

These may include the widely separated §3 and §7 giant scales simultaneously. For all sufficiently large X there exist A⊆[1,X]∩ℤ of size ceil(√X) and half masks S_p for all p∈P satisfying

1. A mod p⊆S_p with |S_p|=(p+1)/2. For the actual law μ_p of A,

       p ∑_r |μ_p(r)−1_{S_p}(r)/|S_p||² ≤ W^(−.5).

2. With the notation of [masks](falsify-masks.md), γ_p≤exp(−.49(log p)^.99). All nonconstant additive and translated nonprincipal multiplicative character means on S_p have absolute value p^(−1/2+o(1)) or smaller. On A itself they are O(W^(−.25)).
3. For all coprime h,m with |h|,m≤X^C, m>0, and signed nonzero squarefree d, the class mx−h=d r² contains O_C(X^(.5−η)) points of A. Thus η>.25 rules out every polynomial-height fourth-root seed in this range.

The restriction to a logarithmic number of primes is essential for this independent model. With K≥(.5+η)L/log 2 primes in this range, independent uniformly translated masks have probability o(1) of leaving √X survivors, by the first moment on just the first ceiling of that many primes. This does not give an upper bound for deliberately coordinated masks. It is not a Green 47 counterexample.

### Random masks and intervals on progressions

For each prime q independently take the paired-block mask in [masks](falsify-masks.md) of block length H_q=floor(exp((log q)^.99)), including the singleton. Make the independent fair paired choices **without conditioning** and translate independently uniformly modulo q. The character estimates hold for every selected prime with probability 1−o(1), using a large constant in Hoeffding so the failure probability at q is O(q^−5). The Fourier L¹ estimate there is deterministic.

For two integers distance d apart, put E_q(d)=1 when d modulo q has least absolute residue ≤H_q, and zero otherwise. Their joint survival probability at q is at most

    σ_q² (1+O(1/q))(1+E_q(d)),       σ_q=(q+1)/(2q).

Indeed the singleton touches either point with probability ≤2/q. Else distinct block pairs give independent choices, opposing blocks give zero, and a shared block requires E_q=1. Each single survival probability is exactly σ_q.

Fix p∈P and a residue r. The corresponding progression in [1,X] has length M=X/p+O(1). Let V be its survivor count for all q≠p, and a=∏_{q≠p}σ_q. We claim

    E |V/(Ma)−1|² ≪ W^(−.8).

For two independent uniform progression indices i,j, it suffices to bound the mean of ∏_{q≠p}(1+E_q(p(i−j))). For any subset of primes with product Q, the probability they all meet their E conditions is at most

    (1/Q + 1/M) ∏_{q|Q}(2H_q+1)

by CRT, fixing j and using the invertibility of p. Expand the product. Terms with 1<Q≤M contribute in total at most

    2(∏_{q≠p}(1+(2H_q+1)/q)−1) ≪ W^(−.9).

For any successful subset with Q>M, some initial subproduct in a fixed ordering first crosses M. Each such subproduct Q₀ has M<Q₀≤M√X and at most 1+L^.99 factors. There are X^o(1) possibilities since K=O(L). Also ∏_{q|Q₀}(2H_q+1)=X^o(1) uniformly, since log H_q/log q≤(log W)^−.01 and log Q₀=O(L). Thus any crossing occurs with probability at most X^o(1)/M. Even counting 2^K remaining terms this costs ≤X^(−η+o(1)) since M≥√X up to rounding. This includes coincident indices. The factors 1+O(1/q) have product 1+O(K/W). Together with E V=Ma these bounds prove the claim.

### Normalizing and sampling

Markov applied to the squared errors averaged over r and summed over p yields, with probability 1−o(1), an average over r at most W^(−.7) for every p. For each p discard the r outside S_p, which only improves the squared error sum. The full surviving set T then has size (1+o(1)) X ∏σ_p by Cauchy and M=X/p+O(1). In each selected class the counts before normalization are (X/p)a times 1 plus relative errors of mean square O(W^(−.7)). Consequently the law of T has normalized squared error O(W^(−.7)) in (1) by rescaling by their mean. For K=0 take T=[1,X]∩ℤ.

In particular |T|≥(1−o(1))X^(.5+η). Sample ceil(√X) distinct elements uniformly from T. The expected normalized squared distance of each projected law to that of T is at most p/ceil(√X)≤1/W by the hypergeometric variance. A union bound gives (1) with probability 1−o(1), and Cauchy gives the empirical character estimates.

Each class in (3) has O_C(√X) distinct integers in [1,X]. Indeed (d,m)=1 when solutions exist, and nonnegative roots r lie in at most 4·2^ω(m) classes modulo m by the unit square congruence. Their total span is ≤√(mX/|d|), hence the count is O(2^ω(m)(1+√(X/m)))=O_C(√X) by the divisor bound. Classes with nonzero root have |d|≤X^(C+2), so only polynomially many need testing apart from singletons. The expected intersection of a class with the random sample is O_C(X^(.5−η)). For t above twice e times this upper bound, the upper tail is ≤2^−t by counting t-subsets contained in the sample. A union bound proves (3).

The control separates the volume of a prime family from the difficulty of small-height realization. Only the specified p∈P have guaranteed half occupancy. At these primes the completion S_p is part of the construction, and exact prefix saturation is not asserted.
