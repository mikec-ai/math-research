---
type: Note
title: Insertion replay and two quantitative deficit bounds
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:37:47.374Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-arithmetic-r6.md) · [insertion criterion](astra-insertion.md) · [outside count comparison](../../research-observations/us-unrestricted-r4.md)

## Independent replay and a quantitative implication in each direction

Both implications in the insertion note hold. For the exact finite remainder let M be the set of integral midpoints of two distinct letters that lie outside both A and the support of h. Then

$$2(N+1)-\sum_{x=0}^N h(x)-2L=2n+2|M|+\#\{0\le x\le N:h(x)=1\}\le 2n^2.$$

The three terms correspond to old letters, midpoint-only obstructions, and singly represented signed sums. A new sum x+a cannot equal x+b with distinct a,b. Equality with an old sum forces a noncancelling signed representation, while 2x colliding with x+a forces x=a. I separately enumerated every nonempty subset at widths N=1 through 14, tested triple and augmented pair uniqueness by combinations with replacement, and compared to direct ordered enumeration of h. All 2,103 eligible cases pass, 170 attain the finite upper remainder. The example {0,2} at N=2 needs its midpoint.

Fix a subsequence with n³/N→c>0, L/N→η and a weak empirical limit μ. Write C=2/c, I=[0,1] and P for the mixed triple density. The measures with weights h(t)/n³ at t/N differ from the empirical triple law by at most 2/n in total mass. Every open interval of length r has limiting mass ≤Cr by the row cap. In particular neither endpoint carries an atom. Passing the finite identity to the limit gives

$$\int_I P=C(1-\eta),\qquad \kappa\le E(\mu)=\int |\widehat\mu|^4\le C.$$

The last bound follows by Gaussian testing as in the original. For any bounded probability density g on I, Hölder gives
$$1-\eta\|g\|_\infty\le C^{-1}\int P g \le (E(g)/C)^{1/4}.$$

Let ε=1−κ/C. For ε>0 contract a minimizing law by 1−δ and smooth by the uniform probability on [0,δ], with δ=ε/2. This gives E(g)≤κ/(1−δ) and sup norm ≤1/δ. Since 1−x^{1/4}≥(1−x)/4 on [0,1], we obtain **η≥ε²/16**. This proves the small-insertion direction quantitatively.

Conversely mix μ with the uniform law u on I with weights 1−t and t. In the expansion of its fourth Fourier energy the one-u term is exactly $4t(1-t)^3\int_I P$ by Plancherel. Each remaining mixed coefficient, after stripping the binomial weight, is at most max(C,2/3) by Hölder. The total weight of terms with two or more u factors is at most 6t². Hence

$$\kappa\le C-4t(1-t)^3 C\eta+4t^2.$$

As C≥κ≥1/2, choosing t=η/32 gives **ε≥η²/16**, since $(31/32)^3/8-1/128>1/16$. This includes C=κ by continuity at η=0. Both estimates are deliberately coarse and use no uniqueness or full support of a minimizer. They concern the limits, with no finite rate asserted. A positive uniform density of individual Sidon insertions would thus imply an explicit strict gain for H2. Its existence is still open.
