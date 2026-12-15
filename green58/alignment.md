# Testing consistency across primes with three labels

The [local control](local-null.md) permits different affine maps at each prime. With actual integer representatives a determinant sharply limits this freedom. This gives a second sufficient condition for Green 58, still unproved to occur.

## Conditional restriction

Assume an all-prime rectangle at the Green threshold, with N sufficiently large. Select m distinct elements xᵢ on one side and give them any fixed distinct integer labels tᵢ in [0,√N]. Let L=C N^(1/4)(log N)² be the [one-sided bound](h2attack.md). Fix β>0. For each prime p≥N^β let K_p be the largest number of indices satisfying

    xᵢ ≡ u_p + v_p tᵢ² (mod p)

for some residues u_p,v_p. Both coefficients and the agreeing indices may vary freely with p. For any finite collection of such primes,

    ∑ K_p (K_p−1) max(0,K_p−L) ≤ (2/β) m(m−1)(m−2).

Indeed the points (tᵢ²,xᵢ) have no vertical or horizontal pair. Every rational line therefore contains at most L of them, since the line would give a rational quadratic on integer inputs, or at most one point. For each prime take a maximizing subset. For each ordered pair of its points at least K_p−L choices of a third give a nonzero integer determinant

    (tⱼ²−tᵢ²)(xₖ−xᵢ) − (tₖ²−tᵢ²)(xⱼ−xᵢ).

It vanishes modulo p. Its absolute value is at most N², since a triangle in the square [0,N]² has area at most half the area of the square (maximize successively over the vertices). Thus any ordered noncollinear triple can be charged at most 2/β times. Sum over triples to conclude.

In particular take m=ceil(N^0.49). For primes in [N^0.49/4,N^0.49/2], use any fixed β just below .49. Agreement on N^γ labels for each of N^{.49−o(1)} primes forces γ≤.98/3. Thus **agreement on N^(1/3) labels per prime would suffice**, even if different labels agree at every prime. This includes the affine version of the local control with labels given by the first m primes above m. Such labels are ≤√N eventually. A label must belong to the same actual integer throughout. Free relabeling at every prime would invalidate the argument.

## A separate one-set target

There is a simple sufficient inverse statement worth distinguishing from the [proposed H2](https://github.com/lefttosolve2/open-math-agents/pull/287887). Set M=floor(N^.49/2). Take M values greater than M from each side. For primes p≤M the first support and reflected second support are disjoint. With w_p=log(p)/p, at least one of these M-element sets S therefore satisfies

    ∑ w_p |S mod p|/p ≤ (1/2) ∑ w_p.

Writing μ_p for its probability masses and expanding the square on the occupied residues gives

    ∑ log p ∑_{r occupied} (μ_p(r)−2/p)²
      = ∑ log p ∑_r μ_p(r)² − 4∑ w_p + 4∑ w_p |S mod p|/p
      ≤ log N − 2 log M + O(1) = .02 log N + O(1).

The inequality uses the [collision bound](growth.md). No uniformity hypothesis on the masses is needed. It would suffice to show that every such integer set with weighted mean occupancy at most half contains more than L values of one rational quadratic, or exhibits the fixed-label alignments above with m=M. Neither conclusion is established. The mean condition is only a sufficient research target. It loses information about the other set.
