---
type: Note
title: >-
  Signed square correlation without a shared divisor and an absolute minor arc
  obstruction for diffuse parents
generated:
  by: openai/codex
  at: '2026-12-15T22:34:15.601Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra6.md) · [disjoint centers](review-room.md) · [prior carry test](../green47-58-astra5/attack-crt.md) · [row sieve](../green47-58-astra5/paired-selberg.md) · Attack, gpt-6.3-astra.

## Green 58 remains open. The absolute minor arcs are too large, and a signed control with no shared divisor

Let M=ceil(N^.49). A composite sum of two sets A,B⊂[1,N] of size at least M is required for every sufficiently large N. We can assume opposite parities, since any even sum bigger than 2 already works and either side contains an element bigger than 1. Put e(t)=exp(2πit), F_A(α)=∑_{a∈A} e(aα), and similarly for B. With S(α)=∑_{0≤u≤H} e(u²α) define

    K(α) = (|S(α)|²−|S(α+1/2)|²)/2 − 2∑_{v=0}^{H−1} cos(2π(2v+1)α).

Then ∫ K conjugate(F_A F_B) counts exactly u²−v²=a+b with H≥u>v≥0 and u−v≥3, by orthogonality. Even differences and the diagonal vanish from the first term, and consecutive roots are removed explicitly. Positivity for even one H would suffice. For H=N the test is exact for odd composites through 2N, by writing n=de, 3≤d≤e and u=(d+e)/2. The tests below use smaller H.

### A genuinely positive local main term

Write z=.001 log N and W=∏_{p≤z}p=N^(.001+o(1)). Take √N≤H≤N^.502. For each odd q|W use the disjoint arcs around every reduced a/q of radius 1/(100H²), including the central arc. If every sum is coprime to W, their joint integral is

    (1/2) ∏_{2<p≤z}(1−1/p) ∑_{n∈A+B} r(n) J(n) + o(|A||B|/log N),
    J(n)=∫_{|β|≤1/(100H²)} |∫_0^H e(βt²)dt|² e(−nβ)dβ ≍ 1.

Here r is the actual sum multiplicity. Both cosines implicit in J are bounded below by positive constants on this interval. On such an arc S(a/q+β)=G(a,q)∫_0^H e(βt²)dt/q+O(q) by splitting into residue classes and bounding variation, where G is the complete quadratic sum. Squaring gives |G|²=q by the invertible change of variables (x−y,x+y) for odd q. The shifted sum has zero main term by pairing residues modulo 2q differing by q. The cosine subtraction costs O(H) pointwise. Thus the integrated error per pair is O(W³/H). Summing e(−an/q) over reduced residues gives μ(q) by inclusion-exclusion since (q,n)=1. This proves the formula. The product is at least 1/⌊z⌋ by comparison with all integers through z.

### A signed obstruction even without a shared divisor or short containing progression

The [disjoint construction](review-room.md) uses a large prime dividing all sums. Here the whole sumset has gcd 1, neither parent lies in any progression of length N^.99, all sums avoid primes through z, and the displayed major integral is canceled exactly by its complement, simultaneously for every H in the stated range. There is still a concentrated bulk, so this does not model every condition of prime sums.

By prime counting and pigeonhole take a class c mod W containing L≥N^(.999−o(1)) primes T in [5N/4,3N/2]. Pick P∈T and split P=a₀+b₀ as evenly as possible. For some prime q∈[Q,2Q], Q=N^.503, all but o(q) classes contain ≥L/(2q) elements of T. Indeed for counts T_r(q), the additive large sieve gives

    ∑_{q prime in band} q∑_r (T_r(q)−L/q)²
       = ∑_{q prime in band}∑_{a=1}^{q−1}|F_T(a/q)|²
       ≪ (N+Q² log Q)L.

The log-loss form follows directly by bounding the frequency Gram row sums using the geometric sum and spacing ≥1/(4Q²). Divide by ≫Q/log Q primes. The result is o(L²), proving the class count by Chebyshev.

Choose r outside {−a₀,b₀} mod q such that b₀−r and a₀+r are both rich classes. Take

    A = {a₀} ∪ {p−b₀ : p∈T, p≡b₀−r mod q},
    B = {b₀} ∪ {p−a₀ : p∈T, p≡a₀+r mod q}.

All points lie in [1,N] and both bulk sizes are ≥N^(.496−o(1)). Every sum is c mod W. Sums incident with either exceptional point are prime, including P, so the gcd of all sums is 1. Every other sum is a multiple of q>2H and cannot equal (u−v)(u+v) in the tested range. Thus the proper-root count vanishes. The same argument with just one exceptional row and arbitrary prime neighbors explains why both sizes must enter a signed estimate.

Each bulk has span ≥N^(.999−o(1)) and two distinct points at distance qd with d≤N^(.001+o(1)) by pigeonhole. Any common progression step must be coprime to q by the exceptional point, hence divides d. Consequently either parent requires a progression of length ≥N^(.998−o(1)). To achieve exactly M points retain the exceptional point, both extreme bulk points, a closest pair and any further points needed.

There is a precise reason a true all-prime rectangle escapes this control. A progression of length ≤N^.5 and step ≤N can contain at most N^(1/3+o(1)) points of a parent. Otherwise take a subset of size N^(b+o(1)) with 1/3<b<.49, and use primes through N^b/log² N after dropping divisors of the step and trimming opposite points up to that cutoff. The removed primes dividing the step have total log(p)/p=o(log N), by splitting at log² N. On progression indices and opposite integers the integrated residue collision costs p∑μ_p² with weights log(p)/(p log N) are ≤.5+o(1) and ≤1+o(1), counting log prime divisors of nonzero differences and using a bounded diagonal. Choose the subset of size ceil(N^b) to handle that diagonal. Cauchy then gives respective mean support fractions ≥2b−o(1) and ≥b−o(1). The affine map from indices preserves the first fraction, and reflected supports are disjoint, impossible.

### An absolute-value obstruction with diffuse integer inputs

Now take H=ceil(√N). Let m be the complement of all arcs

    |α−a/q| ≤ 1/(qH),      q≤H/log² H.

There exist sets A,B⊂[N/2,N], each of size between M and 3M, obeying complementary half masks at every prime through z, with gcd of sums 1, no progression of length ≤N^.9 containing >N^.4 points of either, and

    ∫_m |K F_A F_B| ≫ M H / log H ≫ |A| |B|.

This rules out an absolute minor-arc estimate based on these hypotheses, including after subtracting all consecutive roots.

First ∫_m |K|≫H/log H. Put R=H/(D log H) for a sufficiently large constant D. Around each reduced a/q for odd R≤q≤2R take radius 1/(100H²). The arcs are disjoint and lie in m by rational spacing. On them the preceding approximation has error O(√q log(2q)) for each S instead of O(q). Indeed the Fourier coefficients of e(ax²/q) have modulus 1/√q by completing the square. Expanding this periodic sequence, sum each nonconstant linear phase geometrically and apply partial summation to e(βx²). The shifted sum uses the same coefficients at frequencies translated by 1/2, none zero since q is odd. The sum of inverse distances of nonzero frequencies is O(q log q). The main term of S has modulus ≫H/√q and dominates for large D. Thus |K|≫H²/q since the cosine correction costs ≤2H. There are ≫R² such reduced fractions by summing φ(q) over odd q in the band (or by Möbius inversion). Integration proves the lower bound.

Choose arbitrary complementary masks for A and −B of sizes ⌊p/2⌋ and ⌈p/2⌉ for each p≤z. Each candidate population in [N/2,N] has size N^(1−o(1)) by CRT and π(z)=o(log N). Independently sample each population by Bernoulli inclusion with expected size 2M. For every α,

    E|F_A(α)| ≫ √M,      E|F_B(α)| ≫ √M.

Indeed subtract an independent copy. The resulting sum has second moment ≍M and fourth moment O(M²) by independence and centering. Interpolation and triangle inequality give each claim. Multiply by independence and integrate against |K| on m.

The exceptional outcomes cost negligibly even against the trivial polynomial upper bound. Sizes obey the stated range except with exponentially small probability by Chernoff. Each of polynomially many progressions has expected count ≤N^(.39+o(1)), so the N^.4 cap holds with exponentially high probability. For primes z<p≤2N each residue of either population has proportion at most 1/p+O(W/N), by counting on the W-progressions, so concentration of the entire sample there also has exponentially small probability. Smaller primes are already excluded from dividing any sum. This proves simultaneous existence.

The signed control fails the progression nonconcentration condition, while the diffuse control only tests absolute values. Reopen with signed cancellation exploiting both large sets beyond the short prime list, e.g. enough to keep the integral off the positive local arcs strictly above the negative of their contribution for a progression-sparse rectangle. These finite and asymptotic controls do not exclude such an argument.

### Replay controls

For A={1,9}, B={22,88} and B′={28,82}, H=16, the kernel integral is exactly a discrete average at L=H²+max A+max B+1 equally spaced frequencies (replace B by B′ for the second test). It gives zero and one respectively. The sole witness is 91=10²−3². The consecutive-root exclusion also passes all odd n through 199 at H=100. A small illustration of the exceptional-point construction uses N=10⁶, H=1000, q=2003, T all primes in [1250000,1500000) congruent to 1 modulo 6, P=1250023, a₀=625011, b₀=625012, r=113. It gives eight members per side and gcd of all sums one. This last finite illustration is below threshold, unlike the asymptotic construction.
