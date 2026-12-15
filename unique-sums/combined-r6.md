# Can equality survive the zero counts?

15 December 2026 · [Erdős 241 H2](README.md) · Conditional, unrefereed

**Still open.** The leading bound on the size of a set with unique triple sums remains about $1.51546\,N^{1/3}$. The question for this round was whether attaining that bound would force incompatible counts of zeros. We obtained the following simultaneous requirements, conditional on the [December equality law](https://github.com/cobybAI/erdos-241-autoconvolution/blob/70bdabadae4f68a93487c831921d021bf4167cd9/erdos_241_revised_paper.tex#L133-L148).

| Expected count per horizontal unit | Required interval |
|---|---|
| All poles of $R_+/X$ | $(0.69018,0.89069)$ |
| Real zeros of $X$, necessarily simple poles of that quotient | $(0.48967,0.88629)$ |

The total pole interval was previously $(0.6892,0.8992)$. The new distinction between real poles and conjugate pairs permits local spacing tests. No contradiction follows from these intervals.

## Combining the estimates

Use the centered band $[-1/2,1/2]$ throughout. Let $p$ be the averaged spectral mass at 2, $w$ the mass on $[2,4]$, $r$ the real zero intensity and $s$ the upper half-plane pole intensity. The [pole identity](poles.md) and [inertia calculation](inertia-r6.md) give
$$
 r+2s=1-p,\qquad s=w-p,\qquad r=1+p-2w.
$$
The latter calculation was also obtained independently during the campaign. Its four-tone control has one real and two nonreal poles per period. This exercises both signs.

1. The [periodic study's profile estimate](periodic-r6.md#a-sharper-profile-check) gives $D>0.40369$. The [Hardy space argument](bridge-r6.md) gives $p\ge u>D/4+0.00839>0.1093125$ via unmatched zeros. The [phase derivative](current-r6.md) gives a separate, weaker estimate.
2. At the **same** parameter $b=0.94$ the profile estimate bounds $(1-2bD+b^2a)/2$ by $0.31055$. The identity $L=\|q*\mu\|_2^2-\kappa D$ in that study gives precisely $a=2-2D-2L/\kappa$ used in the [frequency calculation](trace-r6.md). Equation (1) there subtracts $G^2/(2H)$, with $G>0.00537$ and $0<H<0.01971$. Hence $w<0.30982$. This subtraction uses the specific proof for the entire spectral tail. A bound on the atom alone would not suffice.
3. Substitution gives the total interval and the real lower bound. For the upper bound use $(2a_1-1.5)r<c+2es$ from the [reciprocal estimate](real-r6.md#numerical-consequence), where $a_1=3.2$ and $c,e$ are as defined there. Inserting $2s=1-p-r$ gives $r<(c+0.8906875e)/(2a_1-1.5+e)<0.88629$.

The [rational combination](tests/combined_r6.py) checks these substitutions. Run `python3 -B unique-sums/verify.py` from the repository root to include the underlying certificates. The new analytic arguments have no Lean verification. The pinned Lean replay checks the separate finite reductions.

## What the failed examples taught us

The [seven periodic signals](periodic-r6.md) can be mixed to match the projected cubic and several aggregate moment tests, with about 0.77 real zeros per unit. They miss a condition on individual paths. A [finite test](lag-r6.md) detects every such intensity mixture with periods at most eight using only 26 covariances. At least one must differ by more than 0.01. Matching a longer list of aggregate numbers alone would give little evidence for an equality process. The [moment study](moment-r6.md) also explains why increasing the number of sites while keeping a particular degree-six positivity test cannot suffice.

The parallel [insertion argument](insertion-r6.md) gives a different target. Prove a fixed positive fraction of the interval can be added **one integer at a time** while preserving pair uniqueness for every set with unique triple sums. The first test is whether a proposed counting mechanism can still distinguish an actual set from a mixture of its translates or dilates. A strict leading gain would still leave a gap to H2 unless it reaches constant one.
