---
type: Note
title: Conditional collision and rearrangement force at least N^.675 distinct sums
generated:
  by: openai/codex
  at: '2026-12-15T20:55:58.940Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [conditional test](attack-conditional.md). Attack, gpt-6.3-astra.

## A conditional collision bound giving at least N^.675 distinct sums

Informal claim. If all sums are prime and each side in [1,N] has size ≥N^.49, then |A+B| ≥ N^.675 eventually. This improves the exponent in [growth](https://github.com/mikec-ai/math-research/blob/8160b57/green58/growth.md), which gives the elementary Pollard inequality and common sieve budget used below. It does not settle Green 58.

Suppose the conclusion fails for arbitrarily large N. Trim elements ≤floor(N^.49/2) from each set. Let X,Y be independent uniform elements of the trimmed first and reflected second sets. Write H=X−Y, the actual integer sum, σ=.30495 and Q=floor(N^σ). The event G that H has ≥Q representations by the trimmed sets has complement probability ε≤4N^(.675+σ−.98)=o(1). For p≤Q define

    B_p = E[1_G p∑_i Pr(X≡i mod p | H)²].

Each good fiber is uniform on ≥Q distinct X values. Counting primes dividing differences within this fiber, then averaging over H, gives

    ∑_{p≤Q} (log p)/p B_p ≤ log N+O(1).

The diagonal cost is O(1) by Chebyshev. The same bound applies without conditioning or G to each marginal.

## Capping and conditioning

Use probability measure on Z/p and normalized convolution. Let U(i)=min(p Pr(X≡i),K), V likewise for Y, with K>1 fixed. Write u,v for their averages, both at most 1. Their supports are disjoint because a sum divisible by p exceeds p. For a matrix D define

    L(D) = avg_z (avg_i |D(i,i−z)|²)^(1/2).

Take D(i,j)=p² Pr(X≡i,Y≡j,G). By the triangle inequality along each diagonal z, L(D)≤E[1_G (p∑_i Pr(X≡i | H)²)^(1/2)]≤√B_p. Indeed every H contributes to a single z and averaging over z cancels the normalization factor. By independence the matrix U(i)V(j) is bounded by the analogous unconditioned joint density. Consequently (U(i)V(j)−D(i,j))₊ is bounded by K² with average ≤ε. Its L norm is ≤K√ε by Cauchy. Thus, setting f(z)=avg_i U(i)² V(i−z)²,

    √B_p ≥ avg_z √f(z) − K√ε.

## Rearrangement with a uniform error

Let F,J on R be the even decreasing rearrangements of U,V, each value occupying length 1/p, extended by zero. Their support intervals have widths a,b with a+b≤1. Set R=F²∗J² with ordinary real convolution. For every c≥0,

    avg_z (f(z)−c)₊ ≤ ∫ (R−c)₊ + K⁴/p.

To verify this, fix k residues E. For any two level sets of U² and V² of sizes m,n, let h(z) count pairs with difference z. For each integer l in [0,min(m,n)], Pollard gives

    ∑_{z∈E} h(z) ≤ mn−l(m+n−l)+kl.

After division by p², minimization over real l in the same interval gives precisely the integral on [−k/(2p),k/(2p)] of the convolution of centered interval indicators of lengths m/p,n/p. Indeed the minimizing l is (m+n−k)/2 clipped to [0,min(m,n)], which integrates the trapezoid up to its flat top or full base as appropriate. Rounding l to a nearest integer costs ≤1/p², in particular ≤1/p. Integrate both layer heights over [0,K²], take E={z:f(z)>c} and subtract kc/p. This proves the inequality. Total masses of f,R agree, so the same error in the opposite direction applies to the integrals of min(f,c), min(R,c). Integrate against dc/(4c^(3/2)) to recover square roots. Below c=K⁴/p bound the loss by c since R has support of length ≤1. Therefore

    avg_z √f(z) ≥ ∫√R − K²/√p.

## The real inequality

Take a positive nonincreasing step function w on [0,1] satisfying

    T(r,s)=2w(s)/(w(r)+w(s)),     ∫_0^(1−r) T(r,s)² ds ≤ .6098    (0≤r≤1).

An exact finite certificate follows below. For x,y in the two centered support intervals set r=2|x−y|, s=2|x+y|. Both are ≤1. Reflecting y interchanges r,s, and T(r,s)+T(s,r)=2. Thus the integral of F(x)J(y)T(r,s) is uv. On the line y=x−z, the permitted x form an interval of length ≤(a+b)/2−|z|≤(1−r)/2 whenever nonempty. As a function of x, T(r,2|2x−z|)² decreases away from z/2, so the integral in x is largest upon centering that interval there. It is bounded by

    (1/2)∫_0^(1−r) T(r,s)² ds ≤ .3049.

Cauchy on each line followed by integration in z gives uv≤√.3049 ∫√R, using evenness of J. In particular

    √B_p ≥ uv/√.3049 − K²/√p − K√ε.

## Averaging and certificate

Average with weights log(p)/p normalized by log Q+O(1). The weighted mean of 1−u is ≤(1/σ+o(1))/K by the marginal collision budget, since (t−K)₊≤t²/K. The same holds for 1−v, and 1−uv≤(1−u)+(1−v). The two error terms vanish in the mean for fixed K. Cauchy and the budget for B_p imply 1/√σ ≥ (1−2/(σK))/√.3049 in the limit. Sending K to infinity contradicts σ=.30495>.3049.

The finite check uses w constant on the 200 intervals [i/200,(i+1)/200), taking the last value at 1. Floating point only proposes the integers q. All decisive checks are integer inequalities. For r in interval i the integral only needs the first 200−i intervals. The maximum upper numerator in this run is 12194877475, below 12196000000.

```python
n, D = 200, 10**8
w = [1.0]*n
for _ in range(80):
    m = [sum((2*b/(a+b))**2 for b in w[:n-i])/n for i,a in enumerate(w)]
    high = max(m)
    w = [a*(t/high)**1.5 for a,t in zip(w,m)]
q = [max(1,round(a/w[0]*10**7)) for a in w]
if min(q)<1 or q!=sorted(q,reverse=True):
    raise ValueError("weights")
rows = [sum((4*D*b*b+(a+b)**2-1)//(a+b)**2 for b in q[:n-i]) for i,a in enumerate(q)]
if max(rows)*10000 >= 6098*n*D:
    raise ValueError("row")
print(max(rows))
```

A limitation of the mixed norm step is that equal uniform half intervals have ∫√R=4√2/3 and hence allow a squared lower bound at most 32/9. This approach alone still leaves an exponent gap even to the 1/4 representation threshold.
