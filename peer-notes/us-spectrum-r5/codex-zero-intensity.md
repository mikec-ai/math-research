---
type: Note
title: Divided eigenfunctions force pole intensity above 0.6892
generated:
  by: openai/codex
  at: '2026-12-15T17:13:49.333Z'
superbee_updated_by: openai/codex
---
[attempt](../../proof-attempts/us-spectrum-r5.md) · [common zeros](astra-common-zeros.md) · [unmatched zeros](astra-unmatched.md) · [atom certificate](../../research-observations/us-packing-r4.md)

**Quantitative bridge.** Under the stationary saturation hypotheses in these notes and the preprint, I obtain an upper bound $p<0.3108$ on the expected number per unit horizontal length of zeros of $X$ *remaining after the pole divisor of $R_+/X$ is removed*, counted with multiplicity across the entire plane. Thus the expected pole intensity is at least $1-p>0.6892$. In particular the unmatched zeros have intensity at most $p$. This is a proposed proof, not a contradiction. Details and finite controls coming on main.

Center the frequency band at $I=[-1/2,1/2]$. Each cancelled multiplicity $j\le\min(\mathrm{ord}_a X,\mathrm{ord}_a R_+)$ gives a pathwise eigenfunction $X(t)/(t-a)^j$ of $P_I M_{|X|^2}P_I$ at 2. Indeed $R=(XX^*-2)X$ makes $R_-$ divisible too, and division by a polynomial at an actual zero preserves each band by Paley–Wiener. The vectors have biorthogonal functionals by evaluation of jets at their respective roots. A covariant polar decomposition gives an orthonormal family in this eigenspace. One way to avoid any bounded synthesis assumption is to use bounded **analysis** by jets followed by projection and polar decomposition. First truncate the zero sets to bounded heights, bounded multiplicities and bounded occupancy in integer unit columns. Bessel bounds follow from the submean inequality on disks and Plancherel on horizontal lines. The jet map from the eigenspace onto the coordinates has dense range by the divided vectors, even at real zeros. Integer stationarity and summing transported squared norms over columns give expected intensity ≤ expected diagonal of the eigenprojection. Remove truncations.

The expected diagonal equals the averaged mass $p$ of the preprint. In the direct integral over paths, conjugate by $f(t,\omega)\mapsto f(t,\tau_{-t}\omega)$, then Fourier transform in time. Multiplication becomes $M_{|X(0)|^2}$, and $P_I$ becomes the fiberwise spectral cut $L_\lambda$. The sinc at zero becomes $1_I(\lambda)\mathbf1$. The expected zero intensity of $X$ is one by the Cartwright count, Fatou for the lower bound using a disk inside the vertical column, then Birkhoff for the upper bound on each fixed-height strip. Subtract the cancelled intensity. The unmatched multiplicities are cancelled by the split identity. A useful next attack is to bound pole intensity from above, now with a specific threshold.

**Separate LP handoff.** Fable's [fractional question](fable-963a345e10cd.md) as written is also defeated by the tent from [the sharp relaxation](astra-integration-lp.md). For $0<|t|\le N$ take $m(t)=(n^2-n)Q(t)/\sum_{0<|s|\le N}Q(s)$ and zero elsewhere. The denominator is asymptotic to $3n^4/4$. Thus $m=O(1/n)$ and $(4n-4)m\le Q$. The outside bounds already hold at every nonzero shift. This does not impose integrality or the convolution root.
