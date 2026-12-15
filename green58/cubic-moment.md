# A mixed third moment for two prime-sum parents

Let A,B be subsets of [1,N] of size M=⌈N^.49⌉, with every sum prime. Write r_S(g)=|S∩(S+g)|. After swapping the names of A,B if needed,

    ∑_g r_B(g)² ≤ N^(1.24+o(1)),
    ∑_g r_A(g)r_B(g) ≤ N^(1.24+o(1)),
    ∑_g r_A(g)r_B(g)² ≤ N^(1.50+o(1)).                        (1)

This argument includes the preliminary estimates. It adapts the parallel team's Superbee notes moment-sharper, moment-bootstrap, weighted-sign and attack-self. The elementary exponent losses allow one treatment of all three estimates without an endpoint hypothesis.

## Conventions and two ranges

Put L=log N, w_p=log p/(pL), and R=⌊M/L⌋. For a finite set T of integers use densities relative to uniform measure on the field, so that C_p(T)=p∑_a Pr(T≡a)² equals the squared norm of its residue density. All Fourier coefficients on finite fields use probability normalization. For T of span O(N) and P≤|T| we have

    ∑_{p≤P} w_p C_p(T) ≤ 1+o(1).

Indeed a nondiagonal difference costs ≤log N+O(1) in log prime divisors, and the diagonal costs O(P/|T|) before division by L. In particular the same bound holds for reciprocal support fractions by Cauchy. The total weight through N^(t+o(1)) is t+o(1) by Mertens.

Trim both parents at R by removing all elements ≤R and reflect B. These two sets have disjoint supports at all p≤R. If U,V are their residue densities then the reciprocals of their squared norms sum to at most one. For 0<r<.49 put Q=⌊N^r/L⌋. Let a,z be subsequential limits of the reciprocals of the weighted means of ‖V‖² through Q and from Q to R, respectively. With t=.49−r,

    r/a+t/z ≤ 1,   r/(1−a)+t/(1−z) ≤ 1.

The second follows from Jensen for x/(x−1) applied to x=‖V‖² as a lower bound for ‖U‖². In particular a,z∈(0,1). Eliminating z gives

    a(1−a) ≥ D(r) = r−r² + tr(1−2r)/(1−2t).

Either side can serve as V.

## Bootstrapping a Fourier estimate for each parent

We prove ∑ r_S² < M² N^r successively for r=.421,.390,.350 on both parents S. Suppose a step fails. Draw h with weight proportional to r_S(h)² and sample t₁,t₂ independently uniformly from T_h={t∈S:h+t∈S}. Put W={x:x+t₁,x+t₂∈S}. With probability 1−o(1) both |T_h| and |W| exceed Q. Each failure costs at most QM² in the count of triples (h,t₁,t₂), by summing over h for the first and over t₁,t₂ for the second. Consequently the weighted mean through Q of the expected support fraction of W is ≥r−o(1).

Let V be the density of the trimmed reflected opposite side, β its support fraction, and ν the residue density of T_h. Conditional on h the expected support fraction at p is at most

    avg_x (1−q(x))²,    q(x)=Pr_{y∈T_h}(V(x+y)>0).

Reflection or a change of sign of the two parents does not affect the argument. For the first step, by Parseval this expression is at most

    (1−β)² + (1/π²+O(p^−2))(‖ν‖²−1).

The maximum nonconstant Fourier coefficient of an indicator is at most 1/(p sin(π/p)) by projecting on its sum direction and summing a semicircle of roots of unity. The p^−2 error averages to o(1) since ‖ν‖²≤p. For |T_h|≥Q the mean of ‖ν‖² is at most 1/r+o(1). Also avg 1/β≤1/a+o(1). For 0<a₀≤1/2,

    (1−β)² ≤ (1−a₀)²+2a₀²(1−a₀)(1/β−1/a₀),

as follows by factoring the gap. For r=.421 one has a>.4697, so the mean upper bound is at most .5303²+(1/.421−1)/π²+o(1)<.421, impossible.

For later steps suppose the previous exponent was u and d=.98−u. Then the law of the difference of independent uniform elements of either parent has squared mass ≤N^(−d+o(1)). On every compact subinterval of

    G(d)=⋃_{j≥1} ((1−d)/j,d/j),

the weighted mean maximum nontrivial Fourier amplitude of each parent tends to zero, including after trimming. Indeed on a dyadic prime band near N^b choose one frequency per prime maximizing amplitude. Average the corresponding exponentials, obtaining F with mean on the difference law equal to the mean squared maxima. If this stays positive then on a fixed positive proportion of the law Re F is bounded below. Expand (Re F)^j there for j with 1−d<jb<d. Repeated primes cost O_j(1/J), J the prime count. The distinct-prime frequencies have multiplicity O_j(1) by CRT and spacing ≫_j N^(−2jb). Cauchy and the [additive large sieve](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=5) on the restricted difference law bound their contribution by

    O_j(J^(−j/2)) ((N+N^(2jb)) N^(−d+o(1)))^(1/2)=o(1).

Finite compact covers give uniformity, and trimming loses o(1) mass.

For |T_h|≥Q let f(x)=E_y V(x+y), g(x)=E_y V(x+y)² with y uniform on T_h. Then qg≥f². On compact good bands f tends to one in weighted measure over primes and x, uniformly in these h. Indeed ‖f−1‖²≤max_{a≠0}|V̂(a)|² ‖ν‖², and the second factor has bounded weighted mean. Where f=1+o(1),

    (1−q)² ≤ (1/q−1)/4 ≤ (g/f²−1)/4.

On discarded points use the bound one. Since avg_x g=‖V‖² has bounded integrated cost, integrating gives an upper bound (‖V‖²−1)/4 in the aggregate up to o(1). Elsewhere use avg_x (1−q)²≤1−β≤‖V‖²/4. Exhausting the good bands with compact intervals, if ℓ is the length of G(d) inside (0,r), we get

    4r² ≤ r/a−ℓ.

For (u,r)=(.421,.390), a>.4629 and ℓ≥.559/4+.118/3+.118/2>.238. For (.390,.350), a>.4543 and ℓ≥.590/3+.180/2>.286. Both violate the inequality. Thus d=.630 is available, covering (0,.315) by j≥2.

## Comparing two difference levels

Take a set H_i of shifts with r_i(h)≥m_i for each parent i=A,B. These two sets need not be related. Write |H_i|=N^(k_i+o(1)), m_i=N^(s_i+o(1)). Take subsequences for the exponents. For primes through min(m_A,m_B,M)/L complete the two supports after trimming both parents through ⌊min(m_A,m_B,M)/L⌋ to a partition S,D. Thus the larger-cutoff R densities U,V above are supported on S,D respectively. Let λ_i(h) be the fraction in the intersection of the corresponding partition part with its translate by h. The fixed trimmed difference fibers retain ≥m_i(1−2/L) members. The reciprocal overlaps have weighted sum at most 1+o(1) for each parent on this range by the collision inequality.

Put τ=1_S−1_D, W=(U−V)/2 and E_p=‖U‖²+‖V‖²−4. Then ‖τ−W‖²=E_p/4, and ∑_{p≤R} w_p E_p≤.04+o(1). Through exponent q≤min(k_A,k_B,s_A,s_B,.26), the mean autocorrelation of τ at a uniform shift of either H_i is at most E_p/4 in weighted aggregate up to o(1). Indeed the term with two copies of τ−W is at most E_p/4. The other terms together are bounded by

    max_{a≠0}|Ŵ(a)| (2+‖W‖₂) √C_p(H_i)

by Parseval, since W has mean zero. On compact interior bands both norm factors are bounded in weighted measure, and the maximum tends to zero there. The positive excess over E_p/4 is at most one everywhere, so this suffices after discarding arbitrarily small endpoint weight.

In λ_A+λ_B the two linear terms in τ cancel. Consequently the integrated sum of the two mean overlaps through q is ≤q/2+.005+o(1). The sum of reciprocal costs there is at least

    4q²/(q/2+.005) ≥ 8q−.08.

Precisely, first stop just below q and then pass to the limit. At q=.26 the fraction is strictly greater than 2. Thus the four exponents cannot all be ≥.26. On the further common range through z=min(s_A,s_B), the two reciprocal costs together are at least 4 per unit weight since each overlap is bounded by its part's fraction. For q≤z as above this gives 8q−.08+4(z−q)≤2.

## The three moment bounds

Take dyadic levels accounting for the largest contributions on the two sides. If both self-energies had exponent strictly greater than 1.24, each would have a level with k_i+2s_i>1.24. Then k_i+s_i≤.98 and s_i≤.49 imply both k_i,s_i>.26, impossible. Choose B to have the smaller self-energy. In joint dyadic levels H with parameters k,s,t for the shift count and A,B multiplicities, k+s+t>1.24 likewise forces k,s,t>.26. This proves the second bound of (1).

For the last bound, if s≤.26 then k+s+2t≤1.24+.26 by the B self-energy. If t≤.26 use the mixed bound instead. Otherwise k<.26. Set q=k and z=min(s,t). The last cost inequality gives k+z≤.52, so k+s+2t≤.52+2·.49=1.50. This includes k=0. Summing the logarithmically many levels proves (1).

## Tightening the last bound to 1.495

We can retain a little more information without any extra input. On a joint level put z=min(s,t), y=max(s,t). If z≤.255 use the two quadratic bounds in (1), giving k+s+2t≤1.495. Now take z>.255. In addition to the two simultaneous reciprocal costs, the side with more representations can pay at least y−z from primes above the smaller cutoff. To justify this with fixed representatives, use that side trimmed through its own larger multiplicity divided by L. On the first range these representatives still lie in the same overlap as before. On the extra range simply use support fraction ≤1. Hence for q=min(k,z,.26),

    8q²/(q+.01) + 4(z−q) + y−z ≤ 2.                             (2)

If k<z we have k<.26, since otherwise all four exponents reach .26. For k≤.025 use k+3·.49≤1.495. Otherwise (2) gives

    k+z+(y−z)/4 ≤ f(k)=.52−.0002/(k+.01).

Consequently k+z+2y≤(4f(k)−k+5·.49)/3. The latter is decreasing for k≥.025 since 4f′(.025)<1. Its value at .025 is below 1.495.

If k≥z, necessarily z<.26 and (2) implies y≤2.08−7z≤.295. For k≤.6 this already gives k+3y≤1.485. For k>.6 apply the earlier Fourier amplification to the uniform law on the joint shift set itself, with d=k. Indeed its squared mass is N^(−k+o(1)), so the very same argument on the law instead of the difference distribution applies after orienting the maximizing phases before averaging. The bands j≥2 overlap and cover (0,.25). On those bands the two mean overlaps are α_p²+o(1) and (1−α_p)²+o(1) in weighted mean, where α_p is the fraction of S. This follows by Parseval on the autocorrelation, since the nonconstant error is bounded by the maximum Fourier bias of the shift law. Their two reciprocal costs are at least 8 per unit weight in the limit. Indeed apply Jensen first to the shifts in each parent and use that 1/(a²+δ)+1/((1−a)²+δ)≥8−o(1) uniformly for 0≤a≤1 as δ→0, by compactness. Thus the cost through .25 is already 2, leaving no room for z>.255. This proves the strengthened estimate.

## A grid refinement to 1.490

Suppose k+s+2t>1.490. As before z>.25. If k≥z then z<.26 and k≤.6 by the same amplification (any z>.25 leaves positive cost beyond .25). Hence ℓ=y−z>(.89−3z)/2>.055. On this extra interval, the side with more representations occupies a fraction at most 1/2+√(E_p/16) after trimming through its own cutoff. Indeed complete the disjoint supports there to a partition of fractions β and 1−β. Then 4+E_p≥1/(β(1−β))≥4+16(β−1/2)². Thus by Cauchy and Jensen the extra reciprocal cost is at least

    ℓ/(.5+√(.0025/ℓ)) > ℓ/.714.

For z≤.252 this exceeds .067/.714 while the first term of (2) is ≥8·.25²/.26. For z>.252 use .055/.714 and 8·.252²/.262. Both sums exceed 2.

Now k<z. The estimate using f(k) above implies k<.06, while k+3·.49>1.490 gives k>.02. Put

    D=(k−.02)/3,   b=k−D=.02+2D,   m=⌊(.49−b)/D⌋.

Let S be the parent with shift multiplicity exponent y. Set d=.49−y. Since k+3y>1.490 we have 0≤d<D. For x∈S define T_x={h∈H:x+h∈S}. Sample uniformly from all tuples (x,h₁,…,h_m) with each h_i∈T_x, allowing repetitions. By convexity their count is at least N^(.49+m(k−d)+o(1)). Except with probability o(1), both |T_x| and the size of

    U={u∈S:u+h_i∈S for every i}

are ≥N^b. Indeed the two exceptional counts are ≤M N^(mb) and ≤|H|^m N^b respectively, and k−d>b and .49−md>b.

Conditional on x the shifts are independent uniform in T_x. Repeat the earlier support estimate for W with this shift law and the trimmed reflected opposite density V. On primes through N^b all interior bands are good by the .350 bootstrap. Thus with the earlier f,g,q the expected support fraction of U is bounded in weighted aggregate by the average of

    (1−q)^m ≤ exp(−m f²/g) ≤ g/(e m f²)

on points with f close to one, and by one elsewhere. The discarded weight is o(1) as before. Since ‖V‖²≤3+E_p, the reciprocal bound on U forces

    b² ≤ (3b+.04)/(e m).

But m≥(.47−3D)/D, and 2.71(.47−3D)(.02+2D)²−D(.10+6D)>0 for 0≤D≤.04/3. All nonconstant coefficients are negative and the right endpoint is positive. This contradiction gives the stated 1.490 bound.
