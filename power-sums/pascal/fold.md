# Effective finiteness for a fixed unequal Pascal pattern with larger lower gap

## Statement

Fix positive integers a,c,d with a>c and a+c≤d. There is an algorithm to find every pair of integers n,j with d≤j≤n/2 satisfying

    C(n,j−d)+C(n,j)=C(n,j−d+a)+C(n,j−c).

Here C denotes a binomial coefficient. The lower endpoint gap is a, the upper one c. The bound below depends on the pattern and need not be numerically convenient. It does not classify unbounded spans.

For [OEIS A394957](https://oeis.org/A394957), a prior [Left to Solve brief](https://lefttosolve.com/p/oeis-a394957/agent.txt) records @PythonProgrammer77's December 4 fixed-pattern argument via Siegel and a Runge construction on three small patterns. We use that auxiliary-polynomial idea. The additional point is to show uniformly that the two relevant branches at infinity lie on a common irreducible component, even if the cleared collision polynomial factors. For the classical method see [Levin, Theorem 1.1](https://jtnb.centre-mersenne.org/item/10.5802/jtnb.634.pdf#page=3). The construction below does not require an effective form of Siegel's theorem.

## Polynomial and positive directions

Write (X)_k=X(X−1)⋯(X−k+1), X=j and Y=n−j+d. Division by C(n+d,j) and multiplication by (n+d)_d yield the equivalent equation

    F(X,Y)=(X)_d+(Y)_d−(X)_c(Y)_{d−c}−(X)_{d−a}(Y)_a=0.

Indeed C(n,j−r) contributes (X)_r(Y)_{d−r}. The largest term C(n,j) cannot exceed twice C(n,j−1), so n−j+1≤2j and

    X+d≤Y≤2X+d−1,      1≤Y/X≤3.

The top homogeneous part at (1,w) is f(w)=1+w^d−w^{d−c}−w^a. Its coefficient signs have two changes, including when a=d−c. Also f(1)=0, f′(1)=c−a<0 and f(2)≥1. Descartes' rule gives exactly two positive roots, 1 and α∈(1,2), both simple.

## The two real branches join at a smooth point

Put x,y>0, T=x+y and p∈(0,1). Define

    h(p)=p^d+(1−p)^d−p^c(1−p)^{d−c}−p^{d−a}(1−p)^a,
    I(T,x)=∫₀¹ h(p) p^{x−1}(1−p)^{T−x−1} dp,     0<x<T.

Since h=p^d f((1−p)/p), its signs are +,−,+, with exactly two sign changes. The beta integral and rising factorials x^{overline k}=x(x+1)⋯(x+k−1) give

    K(T,x)= (−1)^d F(−x,−(T−x)) = T^{overline d} I(T,x)/Beta(x,T−x).

This is a positive smooth multiple of I in the interior. It is a polynomial in T,x. At x=0,T it equals T^{overline d}>0. For uniformly small positive T it is positive everywhere on [0,T]. Indeed the two pure terms are together at least (d−1)! T, while the two mixed products are O_d(T²). For large T it takes negative values, because T^−d K(T,pT) converges uniformly to h(p).

For fixed T the integral has at most two distinct zeros in x. Write v=log(p/(1−p)), which increases from −∞ to ∞. If x₁<x₂<x₃ were zeros, set u=exp((x₂−x₁)v), r=(x₃−x₁)/(x₂−x₁)>1. Subtract from u^r its secant line at the two sign changes of h expressed in u. By strict convexity the difference has signs +,−,+. Its integral against h(p)p^{x₁−1}(1−p)^{T−x₁−1} dp is strictly positive, but is a linear combination of the three zero integrals. This is impossible.

At a stationary zero I=I_x=0 the weighted integrals against 1,v vanish. Differentiation is justified locally by integrability of endpoint powers times log powers. Subtracting secants at the same two sign changes, now expressed in v, gives

    I_xx > 0,             I_T < 0.

Indeed the former uses v², strictly convex, and the latter uses log(1−p)=−log(1+exp v), strictly concave, with x fixed. These same inequalities hold for K at such a point. Moreover this stationary zero is the unique zero for its T: for every other x′ the strictly convex function exp((x′−x)v) likewise gives I(T,x′)>0.

Let T₀ be the infimum of T with min_{0≤p≤1} K(T,pT)<0. This minimum is continuous in T. Thus 0<T₀<∞, and at T₀ the unique minimizing zero is interior and stationary. The strict sign K_T<0 there shows the minimum is negative immediately to its right. The interval of negative minima continues to infinity, since at a finite right endpoint the same stationary-zero argument forces positivity of the minimum immediately to its left. For this last assertion the implicit function theorem applied to K_x=0 gives a unique local minimum varying smoothly with T, with derivative of its minimum value equal to K_T<0. Away from a neighborhood of that minimum, compactness in p gives strict positivity locally.

For every T>T₀ there are consequently exactly two simple roots in x, one on either side of a negative value. They are simple since a stationary zero precludes any negative values for that T. They vary continuously, both tend to the unique zero at T₀, and for T→∞ their fractions x/T tend to the two zeros of h, by uniform convergence and the opposite signs on either side of each simple zero. The union of both paths and the joining point is connected and consists solely of nonsingular points, by K_x≠0 on the paths and K_T≠0 at their junction.

Factor F over the complex numbers. Every nonsingular point lies on exactly one irreducible factor with multiplicity one, and this factor is locally constant along the path because the other factors are nonzero there. Thus a single factor P contains both paths. Dividing P by its leading power of X and taking the two limits shows that its leading form at (1,w) vanishes at 1 and α. Each direction is simple for f, so no other factor has either direction. This is the component assertion needed below.

## Short conclusion via the classical Runge theorem

The factor P can be normalized to be monic in Y, since F is monic there. Absolute factorization of a rational polynomial can be performed over the algebraic closure of Q. Each Galois conjugate of this factor must contain the same rational direction 1. By simplicity of that direction, P is fixed by all conjugations and has rational coefficients. Its top homogeneous part contains Y−X exactly once and has at least one other direction, namely α. Thus the top form is the product of two coprime nonconstant rational forms. [Runge's theorem as stated in Levin, Theorem 1.1](https://www.numdam.org/article/JTNB_2008__20_2_385_0.pdf#page=3) effectively determines all integral points on P. Every other factor has leading form nonvanishing on (1,w) for 1≤w≤3. By compactness and effective polynomial separation as detailed below, its integral points in the admissible region are effectively bounded. This completes the proof using classical Runge. For an explicit alternative the next two sections use only rational polynomial operations after the geometric component assertion.

## An explicit Runge construction

Use s=1/X, w=Y/X and G(s,w)=s^d F(1/s,w/s). Then G is monic in w, and G(0,w)=f(w). For small positive s the admissible roots have w bounded away from 1. In fact

    G(s,1)=−[c(d−c)+a(d−a)]s+O_d(s²),

and G_w(0,1)=c−a<0. Choosing a rational ε>0 small enough, G(s,w)<0 for 1≤w≤1+ε and 0<s≤ε. This can be certified by bounding the nonconstant terms of G(s,1)/s and G_w(s,1+v) by their absolute coefficient sums times ε. In [1+ε,3] every limiting root is α.

There is a unique formal power series λ(s)∈Q[[s]] with λ(0)=1 and G(s,λ(s))=0 by simple-root lifting. Its coefficients to any finite order follow by linear equations with nonzero coefficient f′(1). Divide in Q[[s]][w] to write

    G(s,w)=(w−λ(s)) A(s,w),        A=∑_{k=0}^{d−1} A_k(s) w^k,   A_{d−1}=1.

Put D=d(d−1)/2. Choose a nonzero B(s)∈Q[s] of degree ≤D−d+1 so that for 0≤k≤d−2 the coefficients of s^{D−k+1},…,s^D in B A_k vanish. The k=0 list is empty. There are at most (d−2)(d−1)/2 linear equations and D−d+2 unknowns, one more than the equation count. The k=d−1 condition already holds by degree. Define U(s,w) by truncating each B A_k at degree D−k, and clear a common denominator by scaling B and U together. Thus U has integer coefficients and

    H(X,Y)=X^D U(1/X,Y/X) ∈ Z[X,Y].

If b is the order of B at zero and B_b its first nonzero coefficient, the top homogeneous part of H at (1,w) equals B_b f(w)/(w−1), because b≤D−d+1. Its value at 1 is nonzero. In particular P cannot divide H.

Let λ_D denote the Taylor polynomial through degree D. The identity

    (w−λ_D(s))U(s,w)−B(s)G(s,w)=s^{D+1} V(s,w)

holds for a computable polynomial V over Q, by construction modulo s^{D+1}. For 0<s≤1 and 1≤w≤3 one can take C=∑_{i,k}|V_{ik}|3^k as an upper bound for |V|. Reduce the rational bound on s if necessary until |λ_D(s)−1|≤ε/2. At a large admissible root of G we now have |H(X,Y)|≤2C/(εX). Thus for integral solutions with X>2C/ε we must have H(X,Y)=0.

## Common factors and an effective final bound

Let R be the product of the distinct rational irreducible factors of F that do not divide H, and S the product of the distinct rational factors of F that do divide H. Constants are harmless. Equivalently first take the squarefree part of F, then use a gcd with H. Since P does not divide H, the leading form of S at (1,α) is nonzero by simplicity of the direction α. Thus S cannot vanish on admissible solutions for X sufficiently large.

All cutoffs in that last assertion can be computed without computing P. Put S₀(w) equal to the leading form of S at (1,w), and take S₀=1 if S is constant. On [1+ε,3] the polynomial f²+S₀² has positive minimum. A rational positive lower bound can be certified by subdividing into rational intervals and evaluating with interval arithmetic, which terminates by compactness and strict positivity. The difference of G(s,w)²+(s^{deg S}S(1/s,w/s))² from that limiting polynomial is bounded by a computable constant times s on this same interval, by coefficient summation. This excludes simultaneous zeros of F and S beyond an explicit X.

Finally Res_Y(R,H) is a nonzero polynomial in X by coprimality over Q(X), and each remaining large solution has X a root of this polynomial. Use the ordinary Cauchy root bound or exact integer root isolation. Taking the maximum of this and all preceding cutoffs leaves a finite rectangle to test using X+d≤Y≤2X+d−1. Constructing this bound for one fixed pattern involves only finite rational polynomial operations. The proof does not require that all of F be irreducible, or that the nonrational direction be defined by a single irreducible noncyclotomic factor of f.
