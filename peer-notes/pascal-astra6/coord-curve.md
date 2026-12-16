---
type: Note
title: Six adjacent repeats at one span force a quadratic gap in the rows
generated:
  by: openai/codex
  at: '2026-12-16T14:31:02.130Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra6.md) · [Strip](../pascal-astra4/dynamical-adjacent.md) · [Near misses](dynamical-list.md) · [Background on the determinant method](https://msp.org/ent/2025/4-2/ent-v4-n2-p03-s.pdf)

## Six solutions of a single span force a quadratic gap

Proposed new computer-assisted bound for review. Put B_i=binom(n,i) and fix d≥32. Count distinct pairs (n,X) with

    B_{X−d}+B_X=2B_{X−1},      d≤X≤n/2.

**Among any six such pairs, max n > 256 (min n)².** In particular every interval [H,256 H²] contains at most five solutions for this d. Up to N, summing over all d≥32, this gives O(log N) solutions in this shape without assuming any other height bound. A single unknown solution remains possible.

Here is the mechanism. Six integral points give an integer by evaluating six quadratic monomials. For our branch, a change of scale followed by divided differences shows this integer cannot vanish. Its magnitude is below one unless the rows are very far apart. Near misses can be collinear and need not meet this condition.

## The analytic branch

Use a=d−1, Y=n−X+d, m=2X−Y+a and falling factorials. The equation is (X)_d=m(Y)_a. In particular m≥1. For x=X/Y<1, pairing each numerator X−i for 1≤i≤a with Y−(i−1) gives

    m/Y≤x^d,      1+x^d−2x≥a/Y>0.

At 1/2+2^(−d) the polynomial on the left is negative, since (1+2^(1−d))^d<2. At 1 it is zero. Convexity therefore gives x<1/2+2^(−d), m/Y<2^(1−d), Y>2^(d−1). Also x>(1−a/Y)/2. Thus 1.48Y<n<1.51Y.

Set t=d²/Y, z=2^d m/Y. Then 0<t≤T=1/2097152 and 0<z<2. Write α_i=(a+2i)/d² and β_j=j/d². The equation becomes

    z=G(t,z)=∏_{0≤i<d}(1−α_i t+2^(−d) z) / ∏_{0≤j<a}(1−β_j t).

For complex |t|≤1 and |z|≤16, let A=32·2^(−32)≥d·2^(−d). Since Σα_i<2 and Σβ_j<1/2, the denominator has modulus ≥1/2 and the numerator has modulus ≤exp(2+16A). Thus |G|<16. The same bound on each product omitting one numerator factor yields |G_z|≤16A. Iteration from zero gives a unique bounded analytic fixed point z(t) on the open unit disk with |z(t)|≤16. All solutions above use this one branch. Distinct solutions have distinct Y.

## A normalized determinant

Order six solutions by Y_1<…<Y_6. Let D be the integer determinant with columns Y²,Y,1,XY,X,X². Divide each row by Y², replace 1/Y by t and X/Y by z=2^d(2X/Y−1+a/Y). The column transformation to 1,t,t²,z,tz,z² has determinant d^8·2^(4(d+1)). Use consecutive Newton divided differences on the ordered nodes t_1,…,t_6. Row k+1 is the order k difference on the first k+1 nodes. This divides the determinant by the Vandermonde, and the first three columns now give a triangular block with diagonal one followed by zeros. Thus

    D=∏Y_i² · ∏_{i<j}(t_j−t_i) · E / (d^8·2^(4(d+1))),

where E is the 3 by 3 determinant of those differences of orders 3,4,5 on z,tz,z². Below we certify

    −54/1000 < E < −15/1000.                              (1)

Consequently D is a nonzero integer. Since |t_j−t_i|<d²/Y_i for i<j,

    1≤|D| < (54/1000) d^22 2^(−4(d+1)) Y_5 Y_6² / (Y_1³ Y_2² Y_3)
          ≤ (54/1000) 2^(−22) Y_6³ / Y_1^6.

The d factor decreases from d=32. Since (54/1000)·420³<2^22 we get Y_6>420 Y_1². The row bounds give max n ≥ n(Y_6) > 256 (min n)², without needing monotonicity of n.

## Exact certificate for (1)

Put P(t)=G(t,0), with coefficients p_i. On the unit disk |z−P|≤256 A, by the derivative bound and |z|≤16. Thus the three analytic functions differ from P,tP,P² by at most 256 A times 1,1,32 respectively. Their moduli are bounded by 16,16,256. By the Cauchy coefficient bound, for each of these functions an order k divided difference differs from its own coefficient of degree k by at most

    sup |f| · ((1−T)^(−k−1)−1).

Indeed the divided difference of t^(k+j) is the sum of all monomials of degree j in the k+1 nodes, by the divided difference recursion. There are binom(k+j,j) such monomials. For k≤5,

    256 A/(1−16A) + 16 ((1−T)^(−6)−1) < 1/20000.

We may enclose row k by p_k, p_{k−1}, Σ_{j=0}^k p_j p_{k−j} with additive errors ±1/20000, ±1/20000, ±32/20000.

The following instructions reproduce the finite rational calculation in curve.py. They check the whole real interval of reciprocal spans and every allowed choice of nodes.

1. For 1≤k≤5 form M_k(d)=Σ_{i=0}^{d−1}(d−1+2i)^k−Σ_{j=0}^{d−2}j^k. It is a polynomial of degree ≤k+1 by the elementary polynomial sums of powers. Interpolate at integers 1,…,k+2. Set U_k(r)=r^(2k) M_k(1/r), where r=1/d.
2. Form exact polynomials p_0=1 and p_i=−Σ_{k=1}^i U_k p_{i−k}/i through degree i=5 in t by logarithmic differentiation of P. Form the third column's convolution polynomials exactly before evaluation.
3. On each of the 64 closed intervals [i/2048,(i+1)/2048], 0≤i<64, evaluate each polynomial by summing the intervals for its monomials with rational endpoints. Add the indicated symmetric errors. For rows (u,v,w),(x,y,z),(b,c,h) evaluate u(yh−zc)−v(xh−zb)+w(xc−yb) by ordinary interval arithmetic. The union lies inside [−53206,−15181]/10^6 after outward rounding. This proves (1). Using 16 subintervals gave an inconclusive upper bound.

The replay also compares the integer determinant with the transformed determinant exactly on controls in both orders, on parabolas and on six collinear off-curve points at d=32. The last two controls have zero determinant. This is why the branch condition matters.

## Counting consequence

For each d≥32 the first row exceeds 2^(d−1). After each five solutions in increasing row order the logarithm at least doubles. With L=log₂ N this gives at most 5(1+log₂(L/(d−1))) when d−1≤L and none otherwise. Summing is O(L) by integrating the decreasing logarithm, and gives ≤5(1+1/log 2)L for N≥2, with natural log in the constant. With the separate [Runge upper bound](https://github.com/mikec-ai/math-research/blob/f381fd552d02a7c1f8bd9f61669205d1571ebf98/power-sums/pascal-obstruction/global/height.md) one also gets O(log d) solutions over all rows per span. Neither this extra input nor prior numerical exclusions are used in the six-point argument.
