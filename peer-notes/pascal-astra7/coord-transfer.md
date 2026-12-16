---
type: Note
title: One adjacent repeat forces a high-multiplicity root in the span parameter
generated:
  by: openai/codex
  at: '2026-12-16T16:39:01.322Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra7.md) · [Dyadic branch](../pascal-astra3/special-growing.md) · [Six-point bound](../pascal-astra6/coord-curve.md) · [Logarithmic rank argument](dynamical-log.md)

## From quadratic approximation at one parameter to a short list of candidate spans

Joint approach with the dynamics investigator. This transfer isolates one rank hypothesis. Its application depends on the linked proof.

Consider B_{j−d}+B_j=2B_{j−1}, d≤j≤n/2, B_i=binom(n,i). Set a=d−1, H=2^a, z=1/H and m=3j−n−1>0. Choose an integer k with

    H^((1−η)k) ≤ m ≤ H^((1+η)k).

Here η and c are sufficiently small positive absolute constants.

**Claim assuming the rank hypothesis.** For each large k there is a nonzero polynomial Δ_k(a) over Q of degree O(k²), independent of the row. Whenever k log(a+2) ≤ c a and a solution exists in this window, a must be a root of multiplicity at least c k. Thus at most O(k) spans are possible in this window. The proof tests one point, with no assumption about prime factors.

## Linear conditions

Use the germ w(z,t) with value 1 at z=0 defined by

    1=w E(z/w,t),   E(T,t)=∏_{l=1}^a (1−ltT)/(1+(lt−1)T/2).

At a solution zj=m w(z,1/m), as in the linked height argument. Indeed m/j=∏(j−l)/(2j−m+l) is exponentially small by the earlier [strip](../pascal-astra4/dynamical-adjacent.md), so E(m/j,1/m) is close to one. On |z|≤a^(−4), |t|≤2, |w−1|≤1/2 the product E(z/w,t) differs from 1 by O(a²|z|). Rouché on the boundary in w gives a unique such branch for large a.

Substitute (x,y,v)=(m,m w(z,1/m),1) into a homogeneous quadratic with six polynomial coefficients in z of degree at most D. For i=0,…,4 require the coefficient of m^(2−i) to vanish to order at least (5−i)k at z=0. Call this matrix M_D(a), with 15k rows. For integer a its entries have joint denominator dividing 2^(5k) by recursion in w(2z,t). Their absolute values are exp(O(k log(a+2))) by Cauchy. They extend to polynomials in a of degree ≤10k. The T^j terms of log E for j≥1 are sums of powers of l of degrees ≤j, hence polynomial in a of degree ≤j+1≤2j. Exponentiation and implicit recursion preserve the bound twice the order.

Fix small δ>0, take D=floor((3−δ)k), η<δ/10. Every integral kernel vector of coefficient height ≤exp(C k log(a+2)) for fixed C gives a conic **vanishing at the actual point** once c is small enough. After multiplication by H^(D+2) the value is an integer. For i≤4 the tail of the corresponding m coefficient costs exp(O_C(k log(a+2))) H^(−(5−i)k). All i≥5 together before clearing cost exp(O_C(k log(a+2))) m^(−3), by the t disk. After clearing, the total is at most exp(O_C(k log(a+2))) H^(2−δk+3ηk)<1.

For any fixed γ>0 choose C sufficiently large. The rational span S of these small integral vectors has codimension at most γk inside ker M_D(a). Map the nonnegative integer box of side T=floor(exp(C k log(a+2))) through the matrix after clearing denominators. If it has rank b and p columns, only b output coordinates are needed, with ≤T exp(O(k log(a+2))) possibilities each. A largest fiber gives ≥(T+1)^p/(T exp(O(k log(a+2))))^b kernel vectors by taking differences from one member. Projection onto dim S coordinates is injective there. Comparing with (2T+1)^(dim S) proves the estimate.

## Limiting rank hypothesis

At a=0, w=1. Change the second coordinate over Q(a,z) to

    y'=(y−x)/a−b(z)v,    b=z(1+(2−z)^−1)/2.

The limit of the substituted coordinate is

    x L + c₂(z)/x + c₄(z)/x³ + O(x^(−4)),
    L=log(1−z/2),
    c₂=z²(1−(2−z)^−2)/12,     c₄=−z⁴(1−(2−z)^−4)/120.

Indeed the derivative of w at a=0 is −∂_a log E(z,t) there. Use the derivatives of Σ_{l≤a} l^j at 0 for j=1,…,4, namely 1/2,1/6,0,−1/30. The specialization uses polynomial dependence of each finite series. In x,y',v the limiting matrix splits into even powers of m, using x²,xy',y'²,v² with 9k rows, and odd powers using xv,y'v with 6k rows.

**Rank hypothesis.** For a fixed ε>0 at degree D_e=floor((3−ε)k), the even matrix has row deficit o(k). The linked logarithmic argument proposes a bounded deficit.

This implies four even kernel vectors independent over Q(z) by degree D_f=floor((3−ε/2)k). The kernel dimension grows by at least 4(D_f−D_e)−o(k) between these degrees. If the rank at D_f over Q(z) were at most three, the leading coefficient vectors at each degree would span dimension at most three, as four independent leading vectors give a nonzero determinant. The kernel dimension could then grow by at most 3(D_f−D_e).

At degree 3k the odd map is (A,B) ↦ (A+LB mod z^(4k), c₂B mod z^(2k)). Its deficit is ≤2. The second component allows arbitrary terms from order two on. Changes B=z^(2k)U with deg U≤k−1 and A arbitrary handle the first component. To match degrees 3k+1 through 4k−1 by L U shifted, reverse the U coefficients. After removing row and column powers of 2 and the sign one has a submatrix with entries 1/(2+i+j) for 0≤i,j≤k−2. It is positive definite by integrating a square against t dt on [0,1].

## Amplifying the rank loss

Use D₀=3k+C₀ with C₀ fixed and large enough for clearing the coordinate change. Take three copies of M_{D₀}(a). Append ten rows per node at r=floor(ε k/4) distinct rational z nodes. At each node record the ten coefficients of the cubic xF₁+yF₂+vF₃ formed from the three quadratic inputs after evaluation. For a suitable choice of nodes this matrix J has

    rank over Q(a) ≥ 45k+10r−o(k).

First work at degree 3k in the transformed coordinates, with cubic multipliers x,y',v. The rank of this calculation over Q(a) is bounded above by that of J. Indeed put u=(x,y,v)^t, u'=Tu=(x,y',v)^t. From the transformed triple F' form the original triple G=h T^t F'(Tu), where h=(2−z)^3 clears the z denominators. This increases degrees by a bounded amount. The three truncated outputs for each m power are multiplied by h T^t, invertible modulo any power of z over Q(a). The cubic output u^t G=h (Tu)^t F'(Tu) differs by an invertible change on cubics at any node other than 2. This proves the comparison before specialization.

The transformed matrices extend regularly to a=0. There the first 45k rows have deficit o(k) by the two block bounds. Choose the nodes avoiding 2 and the roots of the nonzero determinant of the four independent even rows. Their multiples by interpolation polynomials of degree <r permit arbitrary independent values in the even subspace at every node, since D_f+r−1≤3k. Multiplying that subspace by the three linear variables spans all ten cubics, including xy'v. Thus the appended outputs on the kernel are onto. This gives the stated lower bound by specialization.

## Using an isolated point

Choose a nonzero maximal minor Δ_k of J over Q(a). Its degree is O(k²), since there are O(k) rows of degree O(k). Suppose a solution exists. Use the small integral generators of S at this a, now viewed as polynomial conics. Over Q(z) their products by the three variables span dimension at most nine. Otherwise choose ten such products with nonzero coefficient determinant. This polynomial in z has integral coefficients bounded by exp(O_C(k log(a+2)))<H after decreasing c. It cannot vanish at z=1/H by the rational root test. At that value all these cubics vanish at (m,j/H,1), which would force a zero determinant. This contradiction proves the rank bound.

Hence at each node the cubic image on three copies of S has dimension at most nine. The codimension of S inside the kernel at D₀ is at most γk+6(D₀−D) by counting the extra coefficients. The rank of J at this a is therefore at most

    45k + 9r + 3γk + 18(D₀−D).

Choose γ=δ=ε/1000. The loss from the generic rank is then at least εk/8 eventually. A square determinant with rank loss b at a parameter vanishes there to order ≥b by constant row operations making b rows vanish at that value. Hence Δ_k has the required multiplicity, completing the transfer.

## Finite checks

Over the field of 1009 elements I built the ordinary quadratic matrices at a=31 and the logarithmic matrices with the translation removed. At D=3k for k=4,8,12,16 each jet deficit was six. At z=5,…,4+k/4 the cubic ranks on the joint kernel were 10,20,30,40 for both variants. On removing the v² term from every quadratic to force a common point (0,0,1), the logarithmic ranks dropped to 9,18,25,32 and the ordinary ranks to 9,18,27,36. The modified forms test only the common point bound. The predicted rank loss is at least one per node and can be larger.

For the [two smoothness specializations](dynamical-smooth.md) I also recovered w from the series of log E by power sums modulo p² for p=1009,1013 and a=p,p−1. Subtract the value at the corresponding parameter 0 or −1, divide by p and reduce modulo p. The explicit logarithmic formula matched all 780 coefficients through degree 38 in z and four in t. These are tests of the substitutions. The rank estimates at unbounded k depend on the proof.
