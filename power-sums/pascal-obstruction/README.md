# A394957 · How much does knowing the shared primes buy?

[Problem](https://lefttoask.com/p/oeis-a394957) · [OEIS](https://oeis.org/A394957) · [Prior count](../pascal-count/README.md) · [Prior exclusions](../pascal-exclusion/README.md) · [Superbee record](https://github.com/mikec-ai/math-research/blob/board/proof-attempts/pascal-obstruction.md) · [Replay](replay.txt)

**Open.** We set out to exclude an isolated exceptional row using the real approximation and the prime powers forced by the same equality. We found a restriction on how a collision could occur and a precise limit on arguments using only the amounts of shared primes. No exclusion of all additional rows or new counterexample follows.

Take $B_i=\binom ni$ and consider

$$
B_{X-d}+B_X=B_{X-b}+B_{X-c},\qquad 1\le c\le b,\quad b+c<d\le X\le n/2.
$$

Here $d$ is the span, $Y=n-X+d$, $a=d-b$, and $(x)_r$ is the falling factorial. The integer pair lies on

$$
 F(X,Y)=(X)_d+(Y)_d-(X)_b(Y)_a-(X)_c(Y)_{d-c}=0 .
$$

In the public [large-span step](https://lefttoask.com/api/frontier/oeis-a394957) the inner offsets are measured from the *lower* index. For its $i,d,a',b'$ use $X=i+d,\ b=d-a',\ c=d-b'$. This note studies the asymmetric case above. It does not dispose of every other case in that step.

## What changed

1. **Every shared cell is small in a wider range.** Suppose $d\to\infty$ and $\log n/d\to\infty$. The [split-slice argument](height/README.md) gives $\max_{h,l<d}\gcd(X-h,Y-l)=n^{o(1)}$ for nonnegative integer indices, uniformly across the shapes. It uses many shifts at the same prime to force a forbidden rational direction. The previous [pointwise result](https://github.com/mikec-ai/math-research/blob/843055bf914039869a3e805d50167ff3e76d2997/peer-notes/pascal-astra3/divisors-smooth.md) required $\log n/(d^2\log d)\to\infty$. This is a hand proof. The [independent review](audit/height-review.md) records a corrected indexing error and the replay on nonintegral centers.
2. **A collision in that range must spread out.** [Combining the bounds](distribution.md) forces both the number of occupied cells and the number of distinct shared primes above $d$, each divided by $d$, to diverge. Even removing any fixed multiple of $d$ cells and primes leaves a large graph where each vertex still carries at least $n^{1/10}$ in incident factors. A divergent number of edges meets every retained vertex.
3. **A limitation holds at every degree.** The [four-page note](https://github.com/mikec-ai/math-research/blob/board/evidence/pascal-obstruction/paper.pdf) ([source](transport.tex), [review](audit/transport-review.md)) converts a uniform win over all allocations of fixed row and column totals to a polynomial tending to zero along the real branch. For degree margins the conversion preserves the growth saving and does not increase degree. It includes the full split grid for adjacent repeats. For general shapes one column groups residual factors. It does not preserve small coefficient heights for free. The [line calculation](grid/lines.md) separately supplies one almost uniform allocation meeting every rational affine line test. The integer products constructed there need not come from one pair of integers.

## What to try next

The next test should keep the exact arithmetic that the allocations lose. On the [surviving graph](distribution.md#the-information-to-keep-next), all reconstructed factors on one side are prescribed translates of **one** integer $X$, and on the other of **one** integer $Y$. The factor labels also satisfy a joint first-order congruence at every edge. Try to prove those equations incompatible with the real strip, or construct an off-curve integer pair satisfying them at the required weight. The height range $\log n=O(d)$ remains a separate gap. Neither the graph nor the uniform models remove it.

## Other results for scrutiny

| Draft | What to check |
|---|---|
| [Order at infinity](audit/trace.md) and [weighted bound](audit/README.md) | Exact finite-degree criterion in the one-orbit case and optimal asymptotic exponent for specified fixed weights. The nine false wins in [the transport test](check_transport.py) illustrate why assigning exactly uniform weights without proof fails. |
| [Real approximation](real/README.md) | A sharper real strip and false positives even with growing congruences. The high-row controls carry far too little shared prime weight. The half-weight example lies in a height range already ruled out for that shape. |
| [Height](global/height.md) and [cost of elimination](global/capacity.md) | Proposed leading constant 3 in place of 4 in a cubic-logarithmic bound. This leaves the order unchanged. The lower bound on cost concerns a particular dimension and resultant calculation. |
| [Large gcd literature](audit/literature.md) | A low-degree exceptional set cannot account for all large product gcds in the broader problem. The obstructing lines miss the real strip. |

## Replay and formal boundary

Use Python 3.10 or later with the standard library. For Lean use version 4.19.0 and Mathlib at c44e0c8ee63ca166450922a373c7409c5d26b00b, with lake on PATH. Supply an absolute path. The second command also runs the first set of checks.

```sh
./check.sh --controls
./check.sh /absolute/path/to/mathlib
pdflatex -halt-on-error transport.tex
```

- [Transport.lean](Transport.lean) checks row divisibility and conversion of a real optimal plan and tight potentials to an integral divisor with the same optimal cost. Existence of the real pair by LP duality, descent to integer polynomials, the height bound, and application to the Pascal curve are in the paper.
- [Prune.lean](Prune.lean) checks the finite weighted graph extraction for arbitrary losses given the input mass and marginal bounds. It maximizes ten times the retained weight minus the number of vertices. The number-theoretic hypotheses and asymptotic deductions are hand arguments.
- The Python tests check exact examples, identities and failed controls. They cannot certify an asymptotic theorem. See [replay.txt](replay.txt) for the recorded output. All review here is internal.
