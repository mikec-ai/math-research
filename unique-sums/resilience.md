# Uniform resilience of the cyclic Sidon lift

Use the notation and probabilistic estimates of sidon-control.md. The analytic input for this extension is only continuity of the centered triple convolution P and P=κ on [−1/2,1/2] as in peak.md. No exterior decay estimate is needed for the extension.

**Claim.** Let w=o(N) and take the random lift after duplicate-label removal. With probability tending to one, simultaneously for every subset A obtained by deleting d additional elements and every t in A−A with 0<|t|≤w,

    Q_A(t) − (4|A|−4) ≥ (6/5−o(1))n − 16d.

In particular no deletion of at most (3/40−η)n elements for fixed η>0 yields a B₃ set. Take w=2N/n (or 3N/k before sampling) and use a closest retained pair. Adding new elements after these deletions cannot restore uniqueness.

**Proof.** Work before translation or reflection. For fixed t≠0 an edge is a four-element subset giving an equation x+y−z−v=t in some order. The positive pair is unique by pair uniqueness (twice its sum is prescribed), so each edge supplies four ordered rows. Let C be the ordered four-distinct count after duplicate removal. For short t not divisible by M the uniform estimate of sidon-control.md gives C=(2+o(1))n. Every nonzero difference of retained elements avoids zero modulo M. Write r_x for edge degree, so Σr_x=C. We show uniformly on these shifts that

    Σ r_x(r_x−1) ≤ (4+o(1))n.                         (1)

First, for a fixed sampled value x and sign σ=±1, a fresh ordered triple y,z,v with pairwise distinct labels satisfies x+y−z−v=σt with probability at most (κ+o(1))/N. Fix the z label. The difference y−v of labels is nonzero and has at most one ordered representation, yielding at most m triples. For each qualifying triple the integer heights have probability

    [p_g((σt−x)/N)+O(1/(L ε²))]/L,

where p_g is the density of Y₁−Y₂−Y₃. This follows by conditioning on two real heights and integrating the third over an interval of length 1/L as in the four-variable estimate. Label offsets and the choice of L change the argument by O(1/L). By the smoothing formula and uniform continuity of P, p_g(u)=P(u+1/2)+o(1) uniformly. Since x∈[0,N] and |t|=o(N), the claimed bound follows using M/m²=1+o(1).

Count ordered pairs of rows with a common first slot x, respective targets σt, τt, and different four-element supports. Require all distinct indices in the union to have distinct labels. Count before deletions for an upper bound. Each ordered pair of distinct surviving edges through x contributes exactly four such row pairs across the four sign choices, since each edge can be oriented with x first in exactly two ways at its prescribed sign.

For supports intersecting only at x and fixed signs the expected count is at most

    k⁷ ((κ+o(1))/N)² = (4+o(1))k

by conditioning on x. For intersection size two or three, a fixed pattern has expectation O(k^1.01 k^(−0.99)) or O(k^1.01 k^(−0.89)), respectively. Indeed the first row costs O(k^1.01) including choices and the second introduces two or one fresh slots, with the two-unit or one-unit bound of sidon-control.md.

For completeness, for each fixed intersection pattern and signs the count differs from its expectation by at most k^0.8 uniformly with high probability. Expand the centered 256th moment in pairs of rows, joining pairs sharing indices. A singleton component vanishes. Within each component put touching pairs after a pair they touch, with the first pair arbitrary. Process the two rows of a subsequent pair touching the previous union in the order that places a touching row first. The second row always touches the first. A row with j=0,1,2,3,4 fresh slots costs respectively O(1), O(k^−0.89), O(k^−0.99), O(k^0.01), O(k^1.01) including choices, by conditional integration in reverse order. These bounds apply to a centered pair up to a constant since the unconditional probability satisfies the same conditional upper bound after averaging, with the same previously specified slots. Thus a first pair costs O(k^1.02), each later pair O(k^0.02), and the moment is O(k^(0.52·256)) since at most 128 components occur. Markov and a union bound over O(k³) targets and finitely many patterns suffice. Summing four signs, dividing by four and using n∼k gives (1).

Now Σ(r_x−1)(r_x−2)≤(2+o(1))n. For integer r, (r−1)(r−2)≥0 and

    r ≤ 4+(r−1)(r−2)/10

because (r−6)(r−7)≥0. The deleted vertices therefore meet at most 4d+(1/5+o(1))n edges. Subtract from C/4 and multiply by four. Each surviving row contributes to the excess since it has four distinct entries and the cancellation count for a Sidon set at its own nonzero difference is exactly 4|A|−4. This proves the claim.

This is a result for the given random construction. It provides no uniform estimate for general Sidon sets. The argument is a written proof, without a Lean formalization.
