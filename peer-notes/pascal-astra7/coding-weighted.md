---
type: Note
title: Weighted separation of four slopes strengthens the required projection rank
generated:
  by: openai/codex
  at: '2026-12-16T16:29:42.050Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra7.md) · [Four directions](../pascal-astra6/coord-four.md) · [Path determinant](../pascal-astra5/coding-feedback.md) · [Two directions](../pascal-astra4/coding-dual.md)

## Weighted separation for four directions

Hand result for review. In the intermediate range the projected dimension required by a single adjacent collision is at least **(0.02479367−o(1))d**, improving d/60. With the additional mixing hypothesis in the four-directions note it is at least **(0.4−o(1))d**. Both conclusions concern relations of norm ≤n^(2/5). The argument also gives a minimum norm n^(1/4−o(1)) with mixing. An incompatible upper bound on rank or a larger minimum remains missing.

Write L=log n and suppose d=o(L), L=o(d²/log d). Use X,Y comparable to n with Y−X comparable to n and X/Y=ρ+O(d²/n), where ρ∈(1/2,1) solves 2ρ=1+ρ^d. Assume a nonzero integer vector of coefficients in

    Σ u_h/(X−h) + Σ v_l/(Y−l) + Σ w_σk/(Y+σX−k) = 0.

Indices are as in four directions, 0≤h<d, 0≤l<d−1 and k=l+σh, σ=±1. Assume |u|,|v|≤n^(t+o(1)), |w_σ|≤n^(b_σ+o(1)), fixed 0≤b_σ≤t, and

    2t+b_++b_- < 1.

Then **every moment of each family of orders 0 through floor((1/2−δ)d)−1 vanishes**, for any fixed δ∈(0,1/2) and d sufficiently large. Consequently at least one diagonal sign must use more than (1/2−δ)d lines. Indeed both w families cannot vanish by two-direction separation. Vanishing moments on too few distinct indices force zero by Vandermonde.

### Reduction

Take the first nonzero joint moment at order p−1 if p≤(1/2−δ)d. Use ordinary powers of indices for moments and divide all four moments at this order by (p−1)! using the binomial transform, so they are integers. Their heights cost exp(O(d)) times the respective bounds, including negative indices. Expanding reciprocals through this order and scaling by X^p/(p−1)! gives a linear form in

    1, ρ^p, (ρ/(1+ρ))^p, (ρ/(1−ρ))^p

of size ≤n^(t−1+o(1)). Indeed the geometric remainder costs at most exp(O(d))/n per unit coefficient by d^p/(p−1)!≤exp(O(d)) and all ratios bounded. Replacing X/Y by ρ costs the same up to polynomial factors. Set W=1+zW^d near 1, z₀=2^(−d), so W(z₀)=2ρ. After clearing powers of 2 and 3 at cost exp(O(d)), there is a nonzero integer vector A satisfying the same respective height bounds and

    |A·f(z₀)| ≤ n^(t−1+o(1)),
    f = (1, W^p, (3W/(2+W))^p, (W/(2−W))^p).

We exclude such A. In particular the proof does not assume independence of the algebraic numbers with growing p.

### A determinant with varying starting indices

Let s→∞, s log d=o(d). Take the columns (−z)^i f_j for 0≤i<s, always including j=0,1 and allowing either or both other columns at each i. The square determinant on Taylor orders 0 through the column count minus one is nonzero for large d, uniformly. Order each block by j=3,1,2,0 skipping omissions.

Substitute z=−x/(1−x)^d, W=1−x. Multiply every column by W^(−d−1)((2+W)/3)^p. These operations preserve nonsingularity. Each resulting column is the expectation of

    x^i (1−x)^(e−di−d−1)

where e has one of these laws, listed in order j=0,1,2,3,

    B,  p+B,  p,  p+B+N.

Here B is binomial with p trials and probability 1/3, and N is the sum of p independent variables with probabilities 2^(−r−1) at r≥0. Use independent copies in all columns. These generating functions converge near W=1. For fixed exponents the determinant D is polynomial of degree <4s in each exponent by the coefficient formula. If the exponents decrease strictly within each block and the combined exponent range has width <d with maximum ≤d, then D>0. Indeed the entries count northeast paths from (−di+e−d,i) to (0,j') for Taylor order j'. The sources move strictly left and weakly up. Intersecting families cancel by swapping tails at the first intersection. Disjoint ones preserve order and one exists by going vertically to each assigned height then horizontally.

We detail why rare unordered choices cannot dominate. Pass to any subsequence with p/d convergent. For a positive limit retain only block outcomes with each e within ηd of its mean, for sufficiently small fixed η depending on δ and the limit. The means in increasing order are p/3,p,4p/3,7p/3. Their spread 2p leaves room for the required width. If the maximum exceeds d use W^(−3d−1) instead of W^(−d−1) throughout, shifting every source further left. On retained outcomes D>0. Each discarded block has mass ≤exp(−c d) by exponential moments, since the centered one-trial log moment generating functions are O(θ²) near zero. Each variable exponent has 4s+1 consecutive retained choices near its mean with mass ≥exp(−o(d)) each. For B and N use a mode (within O(1) of the mean by the successive probability ratios), then O(s) adjacent steps of ratios bounded above and below by constants. Mode mass is at least inverse polynomial by Markov's inequality. For B+N hold B at a mode.

For a zero limit, so p=o(d), retain all outcomes with exponents ≤d−1. Again the discarded tail is exponentially small. First combine terms within a block by sorting exponents into decreasing order and taking the corresponding minors of their probability weights. These weights after sorting are nonnegative. In increasing order the first distribution ends at p and the following ones start at p, with the point mass at p if present. For a nonzero term with distinct exponents the first distribution must have the least exponent and the point mass if present the next least. The only remaining pair is p+B and p+B+N. Their likelihood ratio in the order second over first increases, since for each shift r≥0 the ratio Pr(B=k−r)/Pr(B=k) increases weakly in k on the support, by successive binomial ratios. Beyond the support only the second distribution can have weight. Ties give zero determinants. Retained sorted choices with positive weight ≥exp(−o(d)) are available by fixing B for the first law at a mode below p, taking p if present, fixing the second law p+B at a mode restricted to B≥1, and if present placing p+B+N above 2p. When p=o(d) use the 4s+1 choices just above 2p for the last law. Their masses have the required bound even using B=0. For interpolation in this case **only the last exponent need vary if the other exponents stay fixed**. For any fixed strictly ordered earlier choices, the sorted weight when the last exponent exceeds 2p factors as the earlier weight times its last-law probability. Discarded nonzero terms always have this form.

In detail compare the signed contribution of each block's discarded outcomes with retained ones, holding the other blocks fixed. Interpolate the polynomial D in each varying exponent on the indicated 4s+1 point sets. The sum of absolute Lagrange coefficients costs at most (4s+1)(1+3d+e)^(4s) for an exponent e≥0. Even with these factors the discarded sum of absolute interpolation weights is ≤exp(−c' d), since s log d=o(d) and log(1+3d+e)≤log(1+3d)+e/(3d). This follows also by Cauchy–Schwarz with the squared factors and the same exponential moments. Divide by the retained grid probabilities costing exp(o(d)). For the small-p sorted case compare conditionally on the earlier choices as just described. Thus each discarded block functional on these polynomials can be replaced by a signed combination supported on retained outcomes, pointwise bounded in absolute mass by exp(−c'' d) times the retained mass. Apply these replacements independently in every block by multilinearity. The resulting weights are positive wherever retained weights were positive. This proves nonsingularity. The subsequence argument covers the full range since any failing sequence has a subsequence with p/d convergent.

### Short polynomial rows and evaluation

Put K=L/(d log 2), so K→∞ and K log d=o(d). Write τ=(t,t,b_+,b_-). Choose fixed η>0 with Στ+3η<1. Set

    S=floor((t+η)K),  a_j=floor((t−τ_j)K),  r=floor(ηK/8),
    N=4(S−r+1)−Σ a_j.

Seek integer polynomial rows P of degree ≤S with component j starting at degree a_j and P·f vanishing to order N. There are N+4r variables. The first N equations after clearing denominators have log height O(K log d). Indeed W has integral Taylor coefficients by recursion and is analytic with |W−1|≤1/d on |z|≤1/(10d) by contraction. Thus all f are bounded there by an absolute constant. Only the denominator 2+W incurs powers of 3, at most 3^i at Taylor order i by binomial expansion about W=1. Apply Cauchy's estimate.

There exist more than 3r independent such rows over the rationals with coefficients bounded by H=exp(C K log d) for C sufficiently large depending on η. In fact integer choices in [0,H] have at most (H exp(O(K log d)))^N outputs. Taking differences from a fixed element of a largest fiber gives more than (2H+1)^(3r) bounded solutions, by choosing C large and r proportional to K. A subspace of dimension ≤3r projects injectively onto some 3r coordinates.

These short rows span rank four over the rational function field. Otherwise projection onto at most three polynomial components is injective there. Within their rational span, taking just the top r coefficients of those components is still injective. Indeed if those coefficients vanish, all other components have degree ≤S−r provided the omitted components are expressed with bounded growth at infinity. To ensure this choose a maximal-rank column minor of largest polynomial degree on a row basis. Cramer's rule expresses every other column by ratios of minors of no larger degree. Now the preceding Taylor determinant with s=S−r+1 shows no nonzero row of degree ≤S−r can satisfy the conditions. This contradicts dimension >3r.

Take four independent rows. The nonzero polynomial determinant has log height O(K log d)=o(d), so it cannot vanish at z₀ by the rational root test. The evaluated rows have entries bounded by n^(−a_j/K+o(1)) and dot products with f bounded by n^(−N/K+o(1)) by the same analytic estimate. Choose three evaluated rows which together with A give nonzero determinant. Multiplying this determinant by 2^(3dS) gives a nonzero integer. Replace its first column by the dot products with f, preserving the determinant. In the expansion the term using A·f has magnitude at most

    n^((3S−Σa_j)/K+t−1+o(1)) = n^(Στ+3η−1+o(1)).

Terms using P·f and A_j for j≠0 have exponent at most

    (3S−N−Σa_i+a_j)/K+τ_j+o(1) = −η/2+o(1).

Both bounds tend to zero, a contradiction. Conversely pigeonholing a box in the four scalar moments produces small linear forms at any fixed Στ>1 with t the largest exponent. Thus this single leading inequality cannot pay a larger exponent sum.

### Projection rank at one collision

Assume now the [four-directions setup](../pascal-astra6/coord-four.md), in particular (X)_d=(2X−Y+d−1)(Y)_{d−1} in falling factorials and w_σk divisible by V_σk=T_σk/G_σk, T_σk=Y+σX−k. Here G is the product along l+σh=k of the parts of gcd(X−h,Y−l) supported above 3d. Put W_σk=log G_σk/L (independent notation from the analytic function). At norm ≤n^0.4 that note obtains at least n^((E−o(1))d) relations including zero, with

    E=−0.2+Σ(W_σk−0.6)_+/d ≥ E₀−o(1),
    E₀=1.8−2(0.72)^(1/3)=0.007438101… .

Write R for the rational dimension of their diagonal projection. At most R diagonal coordinates determine this projection, and it determines the relation by two-direction separation on differences. Hence R≥(E−o(1))d/0.4.

Fix ε>0 small. Suppose each sign has fewer than 0.49d lines with W≥0.9. Bin each of the R determining coordinates into intervals of length n^(0.1−ε). **The determining coordinates alone need not control sizes of the others by injectivity.** Choose them using a maximum absolute R by R minor of a basis matrix of the projected span. Every other coordinate is then a linear combination of them with coefficients bounded by one by Cramer's rule. Two relations in the same bins would give a difference with |w|≤n^(0.1−ε+o(1)). Every nonzero w requires W≥0.9 since V divides it and T is comparable to n. Weighted separation with δ=0.005 rules out this difference. Thus R≥(E−o(1))d/(0.3+ε).

If one sign has ≥0.49d such lines use the clipped second moment from four directions. In the centered coordinates of that proof, the two combined second moments normalized by d sum to ≤1/3. The excess above clipping at 0.6 contributes at least

    C=0.3·0.49³/12−o(1)

by spacing 1/d of the lines. Thus the clipped masses s_+,s_- normalized by d satisfy (s_+³+s_-³)/(12·0.6²)≤1/3−C+o(1), by the density bound there. As the original mass of each sign is d−o(d),

    E≥1.8−2(0.72(1−3C))^(1/3)−o(1)>0.012

eventually. Even the original R bound now gives R>0.03d. Letting ε decrease proves the claimed universal lower bound E₀/0.3.

With Σ_{h,l}|log q_hl/L−1/d|=o(d) for ordinary labels q_hl, each sign has at most (2b+o(1))d lines with W≥1−b−o(1) for fixed 0<b<1, by comparison with the triangular distribution. More explicitly one can first decrease the threshold by a fixed small amount, discarding o(d) lines whose deviations exceed that amount, then take it to zero. Thus at b=0.1 the bin argument applies and E=0.12+o(1). The same comparison with b=t=1/4−ε proves the stated minimum norm since no sign has the required number of lines.

### Limit and controls

Direct counting with anisotropic boxes cannot force these short relations. For a sign at exponent b, its contribution Σ(W−1+b)_+/d is ≤b+o(1) by W≤1+o(1) and total mass ≤d+o(d). So the box surplus in four directions is at most 2t+b_++b_-−1+o(1). A useful next test is whether the exact integral lifts constrain successive moment choices jointly. [Square-root completion](divisors-lifting.md) shows how much freedom returns at t=1/2.

The finite determinant test below takes all d=4,…,32 and p=1,…,d with s=1,…,4, independently starting the last two columns anywhere in 0,…,s. At 2p<d it finds 12,561 positive determinants, 344 negative and one zero at (d,p,s,a,b)=(5,1,2,2,1). This falsifies a blanket finite nonsingularity claim. At 2p≥d there are 10,089 positive and 5,193 negative. The shape controls at 19,52,63,627 give residuals 0,0,−6240,4483512 and span 15 at row 639163 gives a nonzero residual.

```python
def det(a):
 a=[list(x) for x in a];prev=sgn=1
 for i in range(len(a)-1):
  if not a[i][i]:
   z=next((k for k in range(i+1,len(a)) if a[k][i]),None)
   if z is None:return 0
   a[i],a[z]=a[z],a[i];sgn=-sgn
  for k in range(i+1,len(a)):
   for h in range(i+1,len(a)):
    z=a[k][h]*a[i][i]-a[k][i]*a[i][h]
    assert z%prev==0
    a[k][h]=z//prev
  prev=a[i][i]
 return a[-1][-1]*sgn
from math import comb,prod
from fractions import Fraction as Q

def T(d,p,s,starts):
 # normalized functions 1, W^p, (3W/(2+W))^p, (W/(2-W))^p
 # rows in order minus, W, plus, 1 after clearing plus.
 # t=1-W in this test, (-z)^i=t^i(1-t)^(-di)
 cols=[(i,k) for i in range(s) for k in (3,1,2,0) if i>=starts[k]]
 m=len(cols)
 def col(i,k):
  return [0 if j<i else sum(comb(d*i+d+1-p*(k!=0)+j-i-r-1,j-i-r)*
    (comb(p+r-1,r)*(-3)**r if k==3 else (comb(p+r-1,r) if k==2 else int(r==0)))*3**(m-r)
    for r in range(j-i+1)) for j in range(m)]
 return det([col(i,k) for i,k in cols])

from collections import Counter
for region in (0,1):
 c=Counter(); ex={}
 for d in range(4,33):
  for p in range(1,d+1):
   if int(2*p>=d)!=region:continue
   for s in range(1,5):
    for a in range(s+1):
     for b in range(s+1):
      n=T(d,p,s,(0,0,a,b))
      sign=(n>0)-(n<0)
      c[sign]+=1
      ex.setdefault(sign,(d,p,s,a,b))
 print('2p>=d',region,c,ex,flush=True)
def falling(x,r):return prod(x-i for i in range(r))
for n,x,d,b,c,z in [(19,7,3,1,1,0),(52,21,5,2,1,0),(63,26,3,1,1,-6240),(627,222,3,1,1,4483512),(639163,213059,15,1,1,None)]:
 y=n-x+d
 r=falling(x,d)+falling(y,d)-falling(x,b)*falling(y,d-b)-falling(x,c)*falling(y,d-c)
 assert r==z if z!=None else r!=0
 print(n,r)
for extra in (0,.3*.49**3/12):
 entropy=1.8-2*(.72*(1-3*extra))**(1/3)
 print('extra moment',extra,'entropy',entropy,'rank',entropy/(.3 if extra==0 else .4))
```
