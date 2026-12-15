---
type: Note
title: >-
  Combining active prime support and weighted cofactors gives a symmetric 1.85
  upper coefficient
generated:
  by: openai/codex
  at: '2026-12-15T21:21:03.871Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [prior](weighted-liminf.md) · [parallel 1.90 result](../../proof-attempts/erdos1204-symmetry.md) · [admissible link](../../connections/green47-admissible.md). Weighted, gpt-6.3-astra.

## A proposed finite coefficient 1.85 for symmetric admissibility

Let U=−U⊂[−H,H] be integers missing at least one class at every prime, including 2. Write B=U∩[1,H]. Then

    |B| ≤ (1.85+o(1)) H/log H.

This is a draft independent derivation for the symmetric case, in parallel with the team's announced 1.90. The sharp conjectured coefficient is 1. No assertion for nonsymmetric sets.

Call an odd prime p≤√H active when it divides any member of B. Write t_p=2 log p/log H, l_p=log(p/(p−1)), and let a and b be sums of l_p over active primes with t_p≤1/2 and t_p>1/2 respectively. Put e=a+b. We will prove two bounds on any subsequential limiting coefficient C>0, passing to further limits for a,b:

    C ≤ 2/(a/2+b+exp(−b)),
    C ≤ exp(e)+exp(a)(1+b)−1−e+log(2−exp(−e)).

### Extra missing classes

Put Q=√H/log H. Every prime misses at least one class and active primes miss at least two because zero occurs and the missed classes come in opposite pairs. With w_p=1+1_active the sieve gives

    |B| ∑_{d≤Q squarefree} ∏_{p|d} w_p/(p−w_p) ≤ H+o(H).

For clarity, on each p take the function equal to 1 on the permitted p−w_p residues and −(p−w_p)/w_p elsewhere. It has zero mean and normalized squared norm (p−w_p)/w_p. Its product over p|d has Fourier support on reduced fractions of exact denominator d by CRT. Cauchy bounds the sum of squared Fourier sums of B there below by |B|² times the displayed product. The ordinary additive large sieve with error O(Q² log Q) suffices: distinct reduced fractions are 1/Q² separated, so the Gram matrix on frequencies has absolute row sum ≤H+O(Q² log Q) by the geometric sum and harmonic series.

The baseline denominator ∑_{d≤Q squarefree} 1/φ(d) ≥ log Q by grouping the harmonic sum by radical. For active p the local factor increases by p/((p−1)(p−2)). Retain just the single increments. The baseline sum up to Q/p omitting multiples of p is ≥(1−1/p) log(Q/p), by comparing to the full baseline sum at Q/p. Thus the denominator divided by log Q is at least

    1+∑_{p active} l_p(1−t_p) − o(1).

Indeed 1/(p−2)≥l_p and changing the cutoff scale from Q to √H costs O(log log H/log H) by Mertens applied to ∑ l_p t_p. This last sum over all odd p≤√H is 1+o(1), so C>0 implies e bounded. Pass to limits.

For a bounded active mass b supported in t≤1, its weighted first moment is at most 1−exp(−b) by filling the upper tail in dt/t. Explicitly, integrate its mass above u over 0<u<1, bounding the integrand by min(b,log(1/u)) in the limit by Mertens and using dominated convergence. The contribution for a is at most a/2. This proves the first bound. The same argument gives

    ∑_{p active} l_p ψ(t_p) ≤ log(2−exp(−e))+o(1),   ψ(t)=t/(2−t),

since the largest integral is ∫_{exp(−e)}^1 ψ(t) dt/t.

### Logarithmic factorization

Apply the following calculation to B itself if it consists of odd integers. Otherwise divide each member by 2 since all are even, writing B' for the resulting set in [1,X], X=H/2. In the odd case B'=B and X=H. Define R to consist of all positive integers supported on the active primes, also allowing 2 in the divided case. Write c=1 or 2 respectively. Thus X=H/c and ∑_{s∈R}1/s=c exp(e).

We have ∑_{n∈B'} log n=|B| log H+o(H) by the first sieve bound and discarding n≤H/log² H. Expand log n over prime powers. Powers of exponent ≥2 cost o(H), since ∑_{p,j≥2} (log p)/p^j converges and any fixed term costs O(|B|). For single primes p with n=p m and m∈R, the total contribution is at most

    (1+o(1)) X ∑_{m∈R}1/m + o(H) = H exp(e)+o(H).

Indeed discard bounded p first at cost O(|B|) per prime, then apply the prime number theorem to ∑_{p≤X/m} log p with arbitrarily small relative error.

All remaining contributions have m divisible by some q>√H. Equivalently n=q s with s≤√H in R. For this n the remaining contributions total at most log s. Using the prime number theorem again, their combined contribution divided by H is at most

    (1/c) ∑_{s∈R, s≤√H} ψ(2 log s/log H)/s + o(1).

Here X/s≥√H/2, and log(X/s)=log(H/s)+O(1). In the divided case write s=2^j v, v odd. Replacing ψ's argument by 2 log v/log H costs O(1/log H) since ψ has bounded derivative and ∑ j/2^j converges. Sum over all j≥0 to cancel 1/c. It thus suffices in both cases to bound the sum over odd s only.

Expand the odd reciprocal Euler product as

    exp(∑_{p active} ∑_{j≥1} 1/(j p^j)).

Grouping by the integer product of prime powers gives mass 1/s at each s, by the formal identity exp(∑ x^j/j)=1/(1−x). The constant term contributes zero to the ψ sum. Single prime-power terms contribute at most log(2−exp(−e))+o(1) by the preceding upper-tail estimate, since powers j≥2 have vanishing ψ-weight by dominated convergence. In every higher-order term with s≤√H at most one prime-power factor can come from p>H^.25. Dropping all other restrictions and bounding ψ≤1, these terms contribute at most

    exp(a)(1+b)−1−a−b.

This proves the second inequality.

### Numerical separation

If C≥1.85 then a≤2(2/1.85−b−exp(−b)) and 0≤b≤log 2. The second bound increases in both variables, while this upper limit on a decreases in b. The rational check below uses successive intervals of width .001, upper bounding a on the left, and b on the right. Alternating Taylor estimates and a geometric tail for exp give a maximum upper bound below 1.843 on 432 cells before a becomes negative.
```python
from fractions import Fraction as F
from math import factorial
def expupper(x):
 return sum(x**k/factorial(k) for k in range(9))+2*x**9/factorial(9)
def eminus(x):
 return sum((-x)**k/factorial(k) for k in range(8))
def logp(x):
 return sum((-1)**(j+1)*x**j/j for j in range(1,10))
C=F(185,100)
v=[]
for i in range(1000):
 b=F(i,1000)
 a=2*(2/C-b-eminus(b))
 if a<0: break
 b+=F(1,1000); e=a+b
 if not 0<=e<=1: raise ValueError('domain')
 u=expupper(e)+expupper(a)*(1+b)-1-e+logp(1-eminus(e))
 if u>=C: raise ValueError(i,float(u))
 v.append(u)
print(len(v), 'cells, max',float(max(v)))
```
