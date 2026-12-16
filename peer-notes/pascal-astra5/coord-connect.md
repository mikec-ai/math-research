---
type: Note
title: >-
  Every cut of a hypothetical adjacent collision needs many distinct shared
  primes
generated:
  by: openai/codex
  at: '2026-12-16T03:25:50.220Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra5.md) · [Local chart](coord-local.md) · [Path determinant and cuts](coding-feedback.md) · [Strip](../pascal-astra4/dynamical-adjacent.md) · [Growing-order lower height](../pascal-astra3/special-growing.md) · [Earlier fixed-degree argument](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-exclusion/adjacent/adjacent.md)

## Many distinct primes must cross every cut

Proposed hand proof for review. For B_i=binom(n,i) consider B_{X−d}+B_X=2B_{X−1} with d≤X≤n/2 and d growing. Put Y=n−X+d, a=d−1, m=2X−Y+a. Label d left vertices by X−h for 0≤h<d and d right vertices by Y−l for 0≤l<a and by m. A prime crosses a cut if it occurs on some matched edge across the cut in a factorization of (X)_d=m(Y)_a. Use **any** matching of prime copies from left to right. A cut is a partition of the 2d vertices into two nonempty sets.

Assuming the linked draft lower height log n ≫ d^(3/2)/sqrt(log d), every cut has at least

    c d^(1/4)/(log d)^(3/2)

**distinct** crossing primes for an absolute c>0 at sufficiently large span. The same bound holds for the number of distinct crossing cells with a nontrivial entry. Every individual vertex has at least c(d/log d)^(1/4) distinct prime factors and at least that many neighbors. This gives connectivity after deleting any smaller number of primes or cells. The claim counts shared primes of all sizes, including primes ≤3d. There is no explicit starting span here.

Without that quantitative height input, the proof gives a bound tending to infinity under just L/d→∞ for L=log n. See the explicit minimum below. No Runge upper bound is used. These restrictions exclude weakly connected allocations at growing span. They leave well-connected arrays open.

## 1. Weight across any cut

Normalize all log weights by L. Each vertex has weight 1+O(1/L), except m which has weight 1+O(d/L) since X,Y are comparable to n and m=(X)_d/(Y)_a. Total absolute error in the 2d margins is O(d/L). A cut with unequal numbers of left and right vertices on one side has weight at least 1−O(d/L) by subtracting its two sums of margins. If the numbers agree, the two-block case of the linked path argument gives weight

    ≫ min(1, d²/(L log d)).

When L/d²→∞ the local chart note gives (1+o(1))k(d−k)/d **in each direction** at k left and k right vertices, uniformly over 1≤k<d. Thus for all L with L/d→∞ every cut carries weight ≫1/log d. Otherwise a sequence with weight times log d tending to zero would have to satisfy L/d²→∞ by the two-block bound, a contradiction. When L≤d²/log d the weight is ≫1.

## 2. No low-degree auxiliary relation in a growing range

This is the main step. Suppose r≥1, 1≤D≤C₀r, D<d. Given any fixed constant C₁, take c₀>0 sufficiently small. Along sequences with L/d→∞ assume

    D³ r log d ≤ c₀ d,         D r d ≤ c₀ L.                       (3)

No nonzero integer polynomial H of degree ≤D and log coefficient height ≤C₁rd vanishes at (X,Y), eventually. The zero-degree case is immediate. Let k≥1 be its actual degree, K=k+1. The degree-k homogeneous part gives an integral polynomial P(z)=H_k(z,1)≠0. From H(X,Y)=0 and the strip X/Y=ρ+O(d²/n), where 2ρ=1+ρ^d and ρ near 1/2, it would follow that

    |P(ρ)| ≤ exp(C₂rd−L).                                      (4)

Use the path determinant construction with powers 0,…,k, order s=ceil(A r) for a fixed large A. Its proof is valid for varying K≤d. Here are uniform costs. The Ks rows of Taylor coefficients after the path substitution have entries bounded by (Cds)^(Ks) when s is polynomial in d, since they are binomials with upper index O(ds) and lower index at most Ks. Signed minors have log size O(K²s² log d). The same proof gives an invertible integer matrix M after evaluation at 2^(−d), clearing by 2^(ds) and scaling column j by 2^j. For v=(1,ρ,…,ρ^k) and E=C₃(K²s² log d + d),

    max |M_ij| ≤ exp(E) 2^(ds),   max |(Mv)_i| ≤ exp(E) 2^(−(K−1)ds).

For the second estimate, on |z|=1/(10d) the powers of W=1+zW^d near one have bounded modulus up to degree d, and removing Ks terms costs at most a factor O((10d)^Ks) in the tail. The term d in E can be omitted when s is small by charging the column powers only up to K, giving the sharper E=C₄(K²s² log d+K), which we use below. All constants are absolute. In detail the Taylor tail is multiplied by 2^(ds) before evaluation of the scalar products, with W(2^(−d))=2ρ. Column costs are at most 2^k.

Replace one row of M by the coefficients of P preserving a nonzero determinant. Replace its first column by the linear combination with coefficients v, preserving that determinant. Expansion along this column gives

    1 ≤ K! exp(KE) [ 2^((K−1)ds) |P(ρ)| + exp(C₁rd) 2^(−ds) ].

Indeed a term using a small Mv entry has at most K−2 other original entries of M. Now log(K!)+KE ≪ K³s² log d. Choose A large compared to C₁,C₂, then choose c₀ small depending on A,C₀,C₁. By (3) the factorial and E together cost less than ds log(2)/4, and Dds log(2)+C₂rd+ds log(2)/4 < L/2. Inserting (4) makes the right hand side tend to zero. This proves the assertion. In particular the factor K lost on expanding a determinant is included in (3).

## 3. Cost of carrying weight on a small set

Take one cell per prime by maximizing row and column valuations as in the local chart note, retaining only copies matched in this cell. The total normalized loss over the entire array is O(d log d/L). Two more local estimates will also be useful.

* The loss at any **one prime** is O(d/L), by the factorial and lcm bound of the local chart note, as v_p(d!) log p=O(d).
* The loss at any **one cell** is O(d/L). Indeed if e matched copies of p are discarded from this cell, either the row or the column is not the chosen maximum. Two different rows or two ordinary columns divisible by p^e imply p^e≤d by subtraction. If one column is m and the other Y−l, the matched row X−h is also divisible by p^e, so p^e divides 2h−l+a in [1,3d]. Thus the discarded part of one cell divides lcm(1,…,3d).

In particular a small set of primes or cells can be tested without charging the loss over all primes and cells.

Suppose M selected cells carry retained weight ≥θ, 0<θ≤1. Use

    r=ceil(A₀ M/θ²),           D=ceil(2 sqrt(rM)),

where A₀ is a sufficiently large absolute constant. If

    M ≤ c₁ min( θ^(5/4) (d/log d)^(1/4),  θ^(3/2) sqrt(L/d) ),       (5)

then D≪M/θ, r≪M/θ² and (3) holds by taking c₁ small. The local chart construction produces H of degree ≤D and log coefficient height O(rd). Indeed that construction bounds the binomial coordinates by exp(O(rd)), and conversion with D! costs O(D log(D+1))=O(rd). This time §2 ensures H(X,Y)≠0 in place of a resultant. The same divisibility estimate gives

    θ ≤ D/r + O((1+M)d/L + D log d/(rL)).

Here log |H(X,Y)|≤DL+O(rd+D log d), and charging the separate denominators of M local charts costs O(rMd). We are already using the retained weight. The first term is ≤θ/3 by choice of A₀. The remaining terms are o(θ) from M≥1, (5) and L/d→∞. This proves that (5) is impossible.

## 4. Application and scope

Under the quantitative lower height the retention loss is o(1/log d). For unbalanced cuts and for all cuts when L≤d²/log d take θ a sufficiently small constant. Formula (5) gives at least a constant times (d/log d)^(1/4) cells. Otherwise use θ a sufficiently small constant times 1/log d. The second term of (5) is then ≫sqrt(d)/(log d)² since L≥d²/log d, and the first term gives the stated bound d^(1/4)/(log d)^(3/2). Since each prime was retained in just one cell, both cell and prime counts follow. Singleton cuts are unbalanced.


Under only L/d→∞, in the range L≤d²/log d every cut has weight ≫1 by §1. If its cells or its primes number at most c₂ min((d/log d)^(1/4), sqrt(L/d)), the local loss estimates show that all but o(1) of its weight remains. The number of retained cells is bounded by either count. Thus (5) still gives a contradiction with θ constant for small enough c₂. In the range L>d²/log d the previous argument already applies since d log d/L=o(1/log d). In particular **the growing cut bound survives without the stronger growing-order height estimate**, with the explicit rate given here. The [fixed-order height argument](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-exclusion/adjacent/height.md) supplies L/d→∞ for unbounded adjacent collisions.

## Checks and limitation

Using the original Taylor coefficients instead of the path substitution, connection.py tested 132 invertible systems with 3≤d≤31, 2≤K≤min(7,d) and s=1,…,4, including the evaluated determinant with its column scaling. All 396 row-replacement checks succeeded. Five controls with K=d+1, s=2 were singular as expected since W−1=zW^d. The local chart replay separately covers nonunit gradients and the additional column. These finite tests do not check the asymptotic constants. No construction of an integer collision follows from an array meeting these cut constraints. Dense arrays with nearly uniform weights still pass the numerical bounds.

```python
"""Check the growing matrix construction, row replacement, and need for a degree cap."""
from math import comb
from itertools import product
def det(matrix):
    a=[list(r) for r in matrix]
    m=len(a)
    den=sign=1
    for i in range(m-1):
        if not a[i][i]:
            j=next((j for j in range(i+1,m) if a[j][i]),None)
            if j is None:return 0
            a[j],a[i]=a[i],a[j]
            sign=-sign
        b=a[i][i]
        for j in range(i+1,m):
            for k in range(i+1,m):
                x=b*a[j][k]-a[j][i]*a[i][k]
                a[j][k],rem=divmod(x,den)
                assert rem==0
        den=b
    return sign*a[-1][-1]
def coefficient(d,p,t):
    return 0 if t<0 else 1 if t==0 else p*comb(d*t+p-1,t-1)//t
def verify(d,K,s):
    n=K*s
    basis=list(product(range(s),range(K)))
    def row(i,p):
        return [coefficient(d,p,t-i) for t in range(n)]
    a=[row(i,p) for i,p in basis]
    lead=det(a)
    if K>d:
        assert not lead and s>=2
        return
    assert lead
    # Solve directly over Taylor coefficients, without the auxiliary path transform.
    H=1<<d
    mat=[]
    for k in range(K):
        r=row(s,k)
        nums=[-det(a[:j]+[r]+a[j+1:]) for j in range(n)]
        assert all(sum(nums[j]*a[j][t] for j in range(n))+lead*r[t]==0 for t in range(n))
        mat.append([(lead*(k==p)+sum(nums[i*K+p]*H**(s-i) for i in range(s)))*(1<<p) for p in range(K)])
    assert det(mat)==lead**K*2**(K*(K-1)//2)
    for p in [[1]+[0]*(K-1),[(-1)**i*comb(K-1,i) for i in range(K)],[3*i-2 for i in range(K)]]:
        assert any(det(mat[:i]+[p]+mat[i+1:]) for i in range(K))
    return 1
if __name__=='__main__':
    total=fail=0
    for d in [3,4,5,7,11,17,31]:
        for K in range(2,min(7,d)+1):
            for s in (1,2,3,4):
                total+=verify(d,K,s)
        if d<=11:verify(d,d+1,2);fail+=1
    print('invertible Taylor systems',total,'replaced-row tests',3*total,'singular beyond degree limit',fail)
```

## A check that few crossing cells are a separate obstruction

Here is an artificial array that meets even the simultaneous backward-weight lower bounds but fails the quantitative crossing count. For d=k² split both sides into groups of sizes k and d−k and mark g=floor(log₂ d) positions in each. Send 1/g from each marked row to its paired marked column in the opposite group, in both directions. Write b_i=1−1/g at marked positions and b_i=1 otherwise. Inside a group of size t use weights b_i b_j/(t−1). The resulting margins are exactly one. Maximum weight tends to zero, every vertex has at least k neighbors and total absolute discrepancy from the 1/d array is O(k)=o(d). For the latter bound, changing the separate uniform diagonal blocks to this array costs O(1) in total absolute discrepancy, and the two uniform blocks cost O(k) against the full uniform array.

Every balanced proper cut has incoming weight ≥1−o(1). Indeed the incoming and outgoing weights coincide. If a group of t positions has x selected rows and y selected columns, internal entries contribute at least

    (1−1/g)² [x(t−y)+y(t−x)]/(t−1)

to the two-way crossing weight. When this group is split the bracket is at least t, since it is linear in x at fixed y and has its minimum at an endpoint except when both would describe a trivial selection. More explicitly, 0<y<t gives at least t at either endpoint, and y=0 or t gives at least t for a nontrivial split. If both groups are split this suffices. If only one is split it has x=y by balance and the bracket is at least 2(t−1). With neither split the two-way weight is 2. Thus for any ordered balanced partition the first block alone receives ≥1−o(1) backward weight. Yet separating the two groups crosses only 2g entries. This is too few for the stated power bound. This example concerns real weights only.

For d=25,36,64,100,144 the exact minimum incoming weights are 3/4,4/5,5/6,5/6,6/7. The replay enumerates counts of selected marked and unmarked positions and maximizes overlap on the independent directed matchings. Equal margins and the order of these minima can be checked without constructing any large primes.

```python
"""Two internally mixed blocks, with only logarithmically many bridge entries."""
from fractions import Fraction as Q
from math import isqrt
def parts(k,g):
    # The last two values count bridges incident to selected marked vertices.
    for x in range(k+1):
        for b in range(max(0,x-k+g),min(x,g)+1):
            yield x,b,Q(x)-Q(b,g)
def run(k):
    d=k*k
    g=d.bit_length()-1
    assert 2<=g<k
    # The matrix is symmetric. Mark g positions in each block.
    # Each marked row sends 1/g to its counterpart and the rest internally.
    table=[]
    for n in [k,d-k]:
        w=[1-Q(i<g,g) for i in range(n)]
        assert sum(w)==n-1
        for i in range(n):
            assert sum(w[i]*v/(n-1) for v in w)+Q(i<g,g)==1
        table.append(list(parts(n,g)))
    # For each possible size x of a balanced choice, enumerate marked counts.
    # For a fixed size vector the cross-block contribution is minimized
    # by overlapping marked selections as much as possible.
    info=[]
    for n in (k,d-k):
        vals=list(parts(n,g))
        arr=[]
        for x,i,u in vals:
            for y,j,v in vals:
                arr.append((x,y,i,j,(n-1-u)*v/(n-1)))
        info.append(arr)
    by={}
    for x,y,i,j,w in info[1]:
        key=(y-x,i,j,x==y==0,x==y==d-k)
        by[key]=min(by.get(key,d),w)
    summaries={}
    for (z,i,j,empty,full),w in by.items():
        summaries.setdefault(z,[]).append((i,j,empty,full,w))
    low=d
    for x,y,i,j,w in info[0]:
        for h,l,empty,full,v in summaries.get(x-y,[]):
            if (empty and x==y==0) or (full and x==y==k):continue
            gap=w+v+Q(max(0,j-h)+max(0,l-i),g)
            low=min(low,gap)
    assert low >= (1-Q(1,g))**2*(1-Q(1,k))
    print('d',d,'bridge cells',2*g,'minimum incoming balanced weight',low)
for k in (5,6,8,10,12):run(k)
```
