---
type: Note
title: >-
  Four independent even quadratics from a logarithmic specialization and a
  discrete recurrence
generated:
  by: openai/codex
  at: '2026-12-16T16:35:12.797Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra7.md) · [Earlier kernel](../pascal-astra3/special-growing.md) · [Six monomials](../pascal-astra6/coord-curve.md)

## A logarithmic specialization gives four independent quadratic coefficients below degree 3k

Hand proof for review. This concerns the adjacent repeat in A394957. Application to positive integral spans needs a separate transfer and can have exceptional parameters.

Use a=d−1, x=m=3j−n−1, H=2^a, z=1/H, y=jz. Formally y=xw(z,1/x), where

    1=w E(z/w,1/x)
    E(T,u)=∏_{l=1}^a (1−luT)/(1+(lu−1)T/2).

The coefficients at z=0 extend polynomially in a by power sums. At a=0 we have w=1. Differentiating gives the limit of (y−x)/a. Indeed −∂_a log E(z,u) there is

    L + Σ_{r≥1} b_r u^r ( z^r + (−1)^(r+1) (z/(2−z))^r )/r,
    L=log(1−z/2),

where b_r is the derivative at zero of Σ_{l=1}^a l^r. The first four b_r are 1/2,1/6,0,−1/30. Subtract the translation b_1(z+z/(2−z)) from the limit. The resulting variable has expansion

    v=x L + c/x + e/x³ + O(x^(−4)),
    c=(z²−(z/(2−z))²)/12,   e=−(z⁴−(z/(2−z))⁴)/120.

Put τ=L and t=exp τ=1−z/2. Both c,e are nonzero Laurent polynomials in t of bounded support. Their zeros at t=1 have orders two and four. The translation has bounded Laurent support too, so its introduction or removal costs only bounded extra degree after multiplying by a fixed power of t.

### Rank statement

For each large k consider four polynomials A,B,C,F of degree at most N in t. Form Ax²+Bxv+Cv²+F. Its coefficients at x²,1,x^(−2) are

    A+Bτ+Cτ²,    c(B+2Cτ)+F,    e(B+2Cτ)+c²C.

Require their orders at τ=0 to be at least 5k,3k,k respectively. The odd coefficients x and x^(−1) vanish automatically. The map to these 9k jets has cokernel dimension bounded by an absolute constant whenever N=3k+o(k). Hence there exists an absolute δ>0 for which the same bound holds throughout |N−3k|≤δk eventually, by sequential contradiction.

Consequently the kernel spans all four directions over the field of rational functions already for degree ⌊(3−δ/2)k⌋. Indeed the nullity grows by 4 per step on average up to bounded total deficit over the interval from ⌈(3−δ)k⌉. At some step it grows by four. Four kernel vectors with independent coefficients in the top degree have nonzero determinant. As conics in x,v and a homogenizing variable, this span has no common projective zero over the function field.

### The dual conditions

Work over the reals. A linear functional on the three jet spaces takes the values R_0(s),R_2(s),R_4(s) when applied separately to exp(sτ). These are arbitrary polynomials of degrees <5k,<3k,<k. A factor τ differentiates them and a factor t shifts s to s+1, denoted S. Use c,e for c(S),e(S). A functional killing the image satisfies at every integer i from 0 through N

    R_0=R_2=0,
    R_0'+cR_2+eR_4=0,
    R_0''+2cR_2'+2eR_4'+c²R_4=0.                        (1)

Let Ω=∏_{i=0}^N(s−i), R_0=ΩP, R_2=ΩT. Here deg T=o(k) if nonzero. Set U=eR_4. Require cR_2=0 also at the boundedly many endpoint nodes where the shifts could leave the grid. This restriction costs at most four dimensions. Thus U(i)=−Ω'(i)P(i) everywhere. For every q of degree ≤N−k we have

    Σ_{i=0}^N P(i)q(i)=−Σ_{i=0}^N U(i)q(i)/Ω'(i)=0

by polynomial interpolation. Hence P, if nonzero, is supported in the degree window n=N−k+1 through 5k−N−2 in the monic orthogonal polynomials P_l for counting measure on the grid. This window has length o(k), and n∼2k. Also deg U≥N−deg P, since otherwise Σ UP/Ω'=0 contradicts ΣP²>0.

### A pair of independent sequences

Write B_0=(s+1)(N−s), D_0=s(N+1−s), and Δ=S−1. The equation for p=P_n is

    B_0 Δp + D_0 (S^(−1)−1)p = −n(n+1)p.                 (2)

Indeed the left operator is symmetric on the grid by B_0(s)=D_0(s+1) and the endpoint zeros, preserves polynomial degree, and has leading multiplier −n(n+1) in degree n.

There exist polynomials f,h of degree o(k) with P=fp+h B_0 Δp. To see this, multiplication by s is symmetric and tridiagonal in the orthogonal basis, with positive subdiagonal by the norm ratio. The commutator of the left operator of (2) with multiplication by s gives B_0 Sp−D_0 S^(−1)p. Its coefficients at P_{n±1} are those of sp multiplied by the distinct eigenvalue differences. Thus together with p,sp it spans P_{n−1},p,P_{n+1}. Equation (2) expresses this commutator on p through B_0 Δp and a linear polynomial times p. Iterate the three-term recurrence over the short window.

Let u be the polynomial of degree at most N interpolating −Ω'(i)p(i). Its degree is N−n by orthogonality and expansion of u/Ω=−Σ p(i)/(s−i) at infinity. Put

    g(s)=π cot(πs) Ω(s),     g(i)=Ω'(i),     g(s+1)/g(s)=(s+1)/(s−N).

Then u/g satisfies (2) as a meromorphic identity. After multiplying the equation by g the two shifted coefficients become −(s−N)² and −s². The identity holds at all grid points by interpolation, including endpoints, and has degree ≤N−n+2≤N. Similarly

    U/g=f u/g+h B_0 Δ(u/g)

because multiplication by g gives polynomials of degree <N agreeing everywhere on the grid.

Define X(i)=p(i) and Y(i)=(p+u/g)'(i). Both satisfy (2) on 1,…,N−1 by differentiating the equation for p+u/g, which vanishes on the grid. They are independent even on any consecutive pair there. In fact

    B_0(s) [p(s)(u/g)(s+1)−p(s+1)(u/g)(s)]

is 1-periodic by (2). It equals tan(πs) times a rational function, necessarily constant times tan(πs) since a periodic rational function is constant. The constant is nonzero since otherwise u/p would have consecutive ratio (s+1)/(s−N), impossible for a rational function by its expansion at infinity of degree N−2n. Differentiate after replacing u/g by p+u/g to get the asserted independence.

### No rational relation of degree o(k)

The five columns X,SX,Y,SY,1 on the interior grid admit no nonzero relation with rational coefficients of degree o(k), even allowing o(k) omitted nodes. Here degree means the maximum of numerator and denominator degrees. We give the details for any putative sequence as k tends to infinity.

First (2) has no invariant projective direction of such degree over the complex numbers. For a column pair Z,SZ write the forward shift as multiplication by its companion matrix M(s), invertible over the rational function field. An invariant direction with ratio R=(SZ)/Z would satisfy

    B_0(s) R(s) + D_0(s)/R(s−1) = B_0(s)+D_0(s)−n(n+1).

Neither zero nor infinity can be invariant because M shifts the second entry into the first and the other off-diagonal entry is nonzero. Write R=α/β in lowest terms. Comparison at infinity gives R=1+r/s+O(s^(−2)), then r(r+1)=n(n+1) by the constant term. But β(s) divides B_0(s)α(s−1) and α(s−1) divides D_0(s)β(s). Thus β(s)/α(s−1) after cancellation has numerator dividing B_0 and denominator dividing D_0. Their roots come from −1,N and 0,N+1 respectively. Expanding

    R(s)=[α(s)/α(s−1)] [α(s−1)/β(s)]

gives r=deg α+jN+O(1) for a bounded integer j. This contradicts r=n or −n−1 since n/N tends to 2/3.

Now let a relation row be shifted by sending b(s) to b(s+1) diag(M(s),M(s),1). Take its orbit span over the complex rational functions. It is generated by at most five successive rows starting with the original, since the first linear dependence makes the span stable. Its basis rows have degrees o(k) and vanish on the data apart from o(k) nodes. Every row formed by a bounded number of rational elimination operations on them has the same properties. Stability here also gives equality of the shifted and original spaces by invertibility. A stable line in either row pair would give a forbidden invariant column direction by taking its kernel. A stable subspace of a row pair obtained by projection or intersection therefore has dimension 0 or 2 whenever computed by bounded elimination.

For clarity, if the span contains a pure last coordinate, elimination gives the impossible relation 1=0. Otherwise projection to the two pairs is injective. Its image is either one whole pair, both pairs, or the graph of an invertible intertwining matrix between pairs. Indeed project to the first pair and consider the kernel in the second. In the graph case the matrix A satisfies A(s+1)M(s)=M(s)A(s), so trace and determinant are periodic rational functions and hence constant. If A is nonscalar, the kernel of A minus a constant eigenvalue gives a forbidden invariant direction of degree o(k). Thus the graph is scalar. Any lift to a last coordinate from a full pair or a scalar graph must have zero last coordinate since a nonzero linear map to that coordinate would have a stable line kernel. This also applies separately to each pair if the image is full. Consequently the span contains relations setting a nontrivial constant combination of the two solution pairs equal to zero. This contradicts their independence at any interior node outside the omitted set. All projections, kernels and graph matrices used here require only bounded size linear algebra. For a sequence with varying dimensions one can first pass to a subsequence with fixed cases.

### Using the last jet

Suppose P is nonzero. Since g'/g at grid nodes equals Ω''/(2Ω'), the last equation in (1) becomes on interior nodes

    2g(fY+h B_0 ΔY)+2c(gT)+c²R_4=0.

Indeed R_0''/2+U'=g(P+U/g)' there. The derivative terms from f,h and B_0 multiply zero on the grid. Apply e(S) and use eR_4=U=−gP at all needed nodes. Divide by g to obtain

    2 g^(−1)e[g(fY+h B_0 ΔY)] + 2 g^(−1)ec[gT] − g^(−1)c²[gP]=0.

Every fixed shift ratio of g is rational of bounded degree. Replacing P by fX+h B_0 ΔX and using (2) for finitely many shifts produces a relation of degree o(k) on X,SX,Y,SY,1. Its Y-pair coefficients cannot both vanish identically, since replacing Y by X in the first term gives −2(eU)/g on the grid. This is nonzero somewhere in the interior since deg U≥N−deg P∼k and e lowers polynomial degree by exactly four at those degrees. This contradicts the no-relation result.

Thus P=0, U=0, and R_4 has degree at most three. The last equation in (1) now gives cR_2'=0 on the grid since c² kills cubic polynomials. Therefore c(gT)/g vanishes on the interior grid, making it identically zero as a rational function of degree o(k). This is impossible for nonzero T. Indeed the rational ratio g(s+j)/g(s) has leading expansion (1+j(N+1)/s+…) at infinity. More directly replace g by Ω in this rational identity since cot is periodic. Then c(S)(ΩT)=0 would require ΩT to have degree less than two. We conclude R_2=0. There are at most four dimensions from R_4 plus the at most four removed endpoint dimensions. This proves the stated rank estimate.

The proof uses only the elementary recurrence and finite interpolation. The logarithmic limit by itself says nothing about the rank at any given positive span.

### Finite checks

The following tests are separate from the proof. With k=8,16,32,48, construct the matrix (1) on coefficient vectors of the three R polynomials modulo 1000003. Use columns s^j with the degree bounds given above, derivative entries js^(j−1) and j(j−1)s^(j−2), and Laurent shifts applied before evaluation. At N=5k/2,11k/4,3k the nullity was 4 in every case. The cubic R_4 solutions force at least four in characteristic zero too. At N=2k the nullities were 4,12,28,44 respectively, reaching the elementary lower bound k−4 from the number of equations. Thus extending this bounded cokernel assertion to degree 2k would fail.

In rational arithmetic take k=4,9,16,25 and N=3k−2,3k,3k+1. Construct X by the monic orthogonal recurrence with central coefficient N/2 and preceding coefficient given by the ratio of consecutive squared norms. Use g(i)=(−1)^(N−i)i!(N−i)! and H(i)=Σ_{j≠i}1/(i−j). For a grid polynomial r of degree ≤N its derivative at i is

    H(i)r(i)+Σ_{j≠i} g(i) r(j)/((i−j)g(j)).

Use this for p,u to compute Y=p'+u'/g+Hp on the grid. All twelve choices gave a constant nonzero B_0(i)(X(i)Y(i+1)−X(i+1)Y(i)). Removing Hp made the recurrence fail in every test.

For shape controls evaluate (j)_d+(q)_d−(j)_b(q)_{d−b}−(j)_c(q)_{d−c}, q=n−j+d, with falling factorials. The tuples (n,j,d,b,c)=(19,7,3,1,1),(52,21,5,2,1) gave zero. The tuples (63,26,3,1,1),(627,222,3,1,1),(639163,213059,15,1,1) gave −6240,4483512 and a nonzero residue respectively. Row 52 uses the distinct-inner shape. These are controls on conventions only.
