# Certificate proof for the larger lower gap

For each d from 3 to 8 put D=d(d−1)/2. [The verifier](certificate.py) reads span3.json.gz through span8.json.gz. It checks the entire required list of (a,c) with 1≤c<a and a+c≤d. Each rational polynomial is a list of terms [s exponent, z exponent, numerator, denominator]. Uncompressed data need no external trust. Only identities and inequalities checked using integers and fractions enter the proof. The [generator](generate.py) uses the auxiliary construction in [fold.md](fold.md) but neither the geometry nor the symbolic computation needs to be assumed correct to replay the proof.

Write X=j, Y=n−j+d, s=1/X and z=Y/X. For a relevant solution X≥d and 1≤z≤3. Normalize the Pascal equation as

    G(s,z)=P₀+P_d−P_c−P_{d−a},
    P_k=∏_{i<k}(1−is) ∏_{i<d−k}(z−is),

where products begin at 0. Then G=0. For a polynomial R use the norm ∥R∥=∑ |R_{ij}|4^j and write R₀(z)=R(0,z). On 0≤s≤1, |z|≤4, the polynomial is bounded in absolute value by this norm. If R₀=0, the bound improves to s∥R∥.

Each record supplies e with d<e<N and five polynomials L,b,U,A,B. Suppose X>N. The verifier checks ∥G_{zs}∥+∥G_{zz}∥<e. As G_z(0,1)=c−a≤−1, throughout 0≤s≤1/e and 1≤z≤1+1/e the derivative G_z is strictly negative. Here G(s,1)<0 for positive s in this range. At X=Y, each mixed product (X)_k (X)_{d−k} strictly exceeds (X)_d, since 0<k<d and X≥d. Hence any solution has z>1+1/e. Moreover L₀=1 and 2e∥L−1∥<N, giving |z−L|>1/(2e).

The first identity and norm bound are

    bG+(L−z)U = s^(D+1) V,
    2e (N∥V₀∥+∥V∥) < N².

The verifier derives V by exact division by the monomial s^(D+1). It checks that U has integral coefficients and degree at most D. Hence X^D U(1/X,Y/X) is an integer and at a solution its absolute value is at most 2e(∥V₀∥+∥V∥/N)/N<1. Therefore U=0, forcing V=0 as well.

The second identity is even simpler. Form P=AG+BV and check

    P₀ ∈ {1,1+z},     ∥P∥<N.

At an admissible point P₀≥1 and |P−P₀|≤s∥P∥<1. This contradicts G=V=0. The polynomials A,B can be found by a univariate extended gcd on G₀ and V₀. This completes the direct certification of the large-X exclusion only.
