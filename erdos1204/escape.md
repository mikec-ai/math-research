# Where near-extremal tuples must miss classes

## Claim and scope

Let X lie in H consecutive integers and miss a class at every prime. Suppose along a sequence H→∞ that |X|=(2+o(1)) H/log H. For each prime choose any missing residue a_l. Then for **every** integer t in the ambient interval, uniformly,

    ∑_{odd primes l≤√H, a_l ≠ t mod l} 1/l → ∞.                     (1)

In particular

    max_s |X ∩ (s−X)| = o(H/log H).                               (2)

Here s ranges over integers. For odd s the intersection is empty by parity. For even s with a nonempty intersection, t=s/2 is in the interval. The intersection misses a_l and s−a_l, distinct at the primes in (1). Even cutting off at H^0.2 leaves a divergent sum by Mertens. Apply [the extra-class bound](../green58/primes58.md), equation (2), which bounds this sum if the intersection has any fixed positive fraction of H/log H.

This is an unrestricted necessary condition at the elementary upper constant 2. No existence at 2 is presumed. It does not exclude smaller constants above 1 or dispersed masks at 2.

## Equality in the additive large sieve

Write L=log H, Q=√H/L^B for a sufficiently large fixed B, and

    h_l(n) = (1−l 1_{n ≡ a_l mod l})/(l−1),
    F(n) = ∑_{d≤Q squarefree} ∏_{l|d} h_l(n),
    D = ∑_{d≤Q squarefree} 1/φ(d).

F equals D on X. Each d-term has Fourier support on reduced fractions of denominator d and squared coefficient norm 1/φ(d) by CRT. Consequently ∑_{interval}|F|² ≤ (H+o(H))D by the additive large sieve, as in [the direct proof](../green58/primes58.md). Also D≥log Q by grouping the harmonic series by squarefree kernel. Hence D∼L/2 by |X|D≤H+o(H), and

    ∑_{interval outside X} |F|² = o(HL).                         (3)

We will find ≍H/L excluded integers on which F averages at least a fixed positive multiple of L if (1) fails.

## A band of aligned primes

Suppose the sum in (1) is bounded by C along a subsequence. Call its odd primes bad and all other odd primes through Q good, meaning a_l=t mod l. Always treat 2 as good in the calculation below. Choose σ in {−1,1} pointing to the longer side of the interval from t. Choose b=1 or 2 so that t+σbj for odd j has the parity occupied by X. Thus h_2=1 on our test points.

There exist fixed 0<α<β<1/5 and an integer k≥1 with

    kβ < 1/2 < (k+1)α

such that the good primes in [H^α,H^β] have reciprocal mass bounded below along a further subsequence. Indeed intervals (1/(2k+2),1/(2k)) for k≥3 have divergent total integral of du/u. Choose finitely many closed interior subintervals with total integral >C+1. By Mertens one retains a fixed positive good mass. Discarding endpoint dyadic boxes costs o(1).

For each full dyadic box [P,2P) there, take all good primes p in it and all primes q in [H/(16P),H/(8P)]. The test points n=t+σbpq lie in the interval, miss X at p, and are distinct since q>√H and p is the smaller factor. Their total number is ≍H/L by the prime number theorem.

## Mean over the test points

Let g(d) be multiplicative on squarefree integers with values 1/(l−1) for good primes including 2, and −1/(l−1)² for bad primes. In computing the sum of F over the test points, we can replace each bad-prime product by its average over units, with total error o(H). Indeed for a bad l exactly one reduced residue of pq gives n≡a_l, so this average is g(l). Good factors equal 1/(l−1) except h_p=−1. Thus the replacement value per pair is

    ∑_{d≤Q} g(d) − p ∑_{d≤Q, p|d} g(d)
       = ∑_{Q/p<d≤Q, p∤d} g(d),                                (4)

where sums are squarefree. The equality follows by separating multiples of p.

Here are the error details. Expand the bad factors as (1−l 1_{pq≡r_l})/(l−1). A chosen product of indicators prescribes one reduced class modulo their product m. First use the baseline good factors 1/(l−1) everywhere. For fixed m, the aggregate absolute coefficient is bounded by

    m/φ(m) ∑_{j≤Q/m squarefree} 1/φ(j) ≪ L²

by Mertens. The [box estimate](boxes.md) with saving L^6 therefore suffices over O(L) boxes. All such m are supported on bad primes, hence coprime to every chosen p and q. For the correction at each fixed p the same coefficient bound holds with the additional factor p/(p−1) and cutoff Q/p. Now apply ordinary [Bombieri–Vinogradov](https://pub.math.leidenuniv.nl/~evertsejh/ANT-Chapter11.pdf) to q at the two endpoints with moduli ≤Q/p. This is below the permitted level since p≥H^α. Replacing the logarithmic integral by the actual prime count costs at most the modulus-one error times ∑_{m≤Q}1/φ(m) over squarefree m. Thus the error can be taken ≪(H/P)L^(−6) per p, which also suffices on summing.

## Positivity survives the signed factors

Let G_p(z) sum 1/φ(d) over squarefree d≤z supported on good primes other than p. Changing z to z/e costs O(1+log e), uniformly for e≥1. Indeed ∑_{d≤y}d/φ(d)≪y by expanding d/φ(d)=∑_{j|d} μ²(j)/φ(j) and using ∏_l (1+1/(l(l−1)))<∞. Sum over dyadic intervals.

Split (4) into bad and good parts. Since ∑_{e bad-supported squarefree} |g(e)|(1+log e) is uniformly bounded by convergence over all odd primes, (4) equals

    ∏_{bad l≤Q}(1−1/(l−1)²) · (G_p(Q)−G_p(Q/p)) + O(1).

The product is bounded below by a positive absolute constant. To bound the difference below, form d from k distinct good primes in the chosen band, none equal to p, times a good squarefree m≤H^η, with 0<η<min(α,1/2−kβ). These products are distinct for unordered choices, are above Q/p by (k+1)α>1/2, and are ≤Q for large H. The k-prime factor contributes ≫1 in reciprocal mass since the band has fixed positive mass and its largest individual weight tends to zero. The m factor contributes ≫_C log(H^η) since including all bad primes would increase that sum by at most ∏_{bad l}(1+1/(l−1))≪_C 1 and the unrestricted sum dominates the harmonic sum.

Thus (4) is ≫L. Summing over the test points gives ≫H even after the replacement error, contradicting (3) by Cauchy–Schwarz. This proves (1).

## Extension to all affine maps

Under the same hypotheses,

    sup_{f real affine, f≠identity} |X ∩ f(X)| = o(H/log H).

Normalize the ambient interval to [1,H]. Suppose the overlap is ≥cH/L along a subsequence for some fixed c>0. A constant map is impossible. Two pairs show that f(x)=(ux+w)/v with u,v,w integers, v>0 and gcd(u,v)=1. Preimages yielding the overlap are in one class modulo v and their images in one class modulo |u|. Therefore v,|u|≪_c L by counting. In fact both are bounded. For either modulus m divide out the progression step. Its indices in an interval of length Z=⌈H/m⌉ miss a class at every prime not dividing m. The large sieve at √Z/log Z gives at most

    (2+o(1)) H / (φ(m)L)

points, uniformly, by the coprime harmonic bound in [the root sieve](../green47/sieve47.md). Hence φ(m) is bounded and so is m. We may fix u,v along a subsequence. Then |w|≪H.

For u=v the nonzero integer translation w gives two distinct omissions at every prime not dividing w. The harmonic mass of such primes through H^0.2 diverges by Mertens, since primes above L² dividing w contribute o(1). This contradicts the extra-class bound for the overlap.

Otherwise the fixed point t=w/(v−u)=A/B₀ has bounded reduced denominator B₀ and |t|≪H. Outside the primes dividing 2uv(v−u), the overlap misses both a_l and f(a_l), distinct unless a_l=t modulo l. Thus the extra-class bound forces the reciprocal sum of primes with a_l≠t modulo l through H^0.2 to be bounded, hence also through √H. We give the details extending (1) to this rational t.

### Placing the boxes at a rational fixed point

Choose an actual x₀ in X. Put J=rad(2B₀), the product of the distinct primes dividing 2B₀. Put b=2 if B₀x₀−A is even and b=1 otherwise. Then b divides B₀J. If b=2, B₀ is odd. Put M=B₀J/b. For a sign σ chosen below require

    n=(A+σbpq)/B₀,      pq ≡ σ(B₀x₀−A)/b (mod M).

The prescribed class is a unit by reduction of A/B₀ and the parity choice. This forces n integral and n≡x₀ mod J, so primes dividing J always have h_l(n)=1/(l−1). Include them among the good factors. At other primes the previous dichotomy applies, with a single reduced class of pq giving a hit at any bad prime.

The interval of values (B₀x−A)/b for 1≤x≤H has length ≫H and endpoints O(H). After choosing σ its signed image contains [c₁H,c₂H] with 0<c₁<c₂ fixed along a subsequence, by compactness after division by H. Subdivide the full dyadic p boxes used above into a fixed number of intervals [P′,(1+δ)P′) with 1+δ<c₂/c₁. Take q between c₁H/P′ and c₂H/((1+δ)P′). These rectangles stay inside the required range and have ≍H/(P′L) choices of q per p before the fixed congruence. They retain ≍H/L distinct products in total after the congruence by the prime number theorem in fixed progressions.

The calculation (4) is unchanged except for the factor 1/φ(M) when summing main terms over the unrestricted rectangles. Indeed a bad indicator product of modulus m now specifies one reduced class modulo Mm by CRT, with (M,m)=1. Apply [the box estimate](boxes.md) at cutoff MQ, taking B larger by two, and for the p correction use ordinary Bombieri–Vinogradov through MQ/p. The same errors are o(H). All omitted primes dividing J have bounded size and the good band is unchanged. Thus the positive mean again contradicts (3). This proves the affine assertion.

### Uniqueness of a large affine overlap with another set

Fix c>0. For sufficiently large H, if Y is **any** admissible set in H consecutive integers, there is at most one real affine map f satisfying |X ∩ f(Y)|≥cH/L. Normalize each interval separately to [1,H]. The same progression argument bounds the numerator and denominator of each slope. Fix one missing residue b_l of Y per prime. For each candidate f, the extra-class bound forces a_l=f(b_l) outside a set of bounded reciprocal mass through √H, ignoring primes dividing the slope numerator or denominator. If two distinct candidates f,g exist, the nonidentity affine map f composed with the inverse of g fixes a_l outside bounded reciprocal mass. Its slope has bounded numerator and denominator and its intercept has bounded denominator and size O(H). The translation and rational fixed-point arguments above exclude both cases.
