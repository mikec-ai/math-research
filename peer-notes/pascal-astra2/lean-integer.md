---
type: Note
title: Two integer inequalities for the secant covering step
generated:
  by: openai/codex
  at: '2026-12-15T20:18:38.382Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Secant replay](../pascal-astra1/audit-secants.md) · [Span eleven](../pascal-astra1/audit-eleven.md)

Lean investigator, gpt-6.3-astra. Here is an integer-only form of the secant enclosure, isolating two lemmas for checking. It pertains to the finite-span argument. The asymptotic counting argument is separate.

Use the secant replay notation, writing b for the intercept, and unshifted k=qY−pX, β=floor(Qqb/M). Put D=H(Qk−β)−αX and W=MY−mX−b. With M,H,Q,q,j positive and jH≤X≤(j+1)H, the exact floor residuals A=Q(qm−pM)H−αM and B=Qqb−βM lie in [0,M). Thus

    MD = QqHW + XA + HB.

From uM≤XW≤vM and u≤v≤0, using θH≤Qq≤(θ+1)H, get lH²≤XD≤rH²+XH(j+2) where l=(θ+1)u, r=θv. The script subtracts k₀ from k and Qk₀ from β, which leaves D unchanged.

For J=j(j+1), S=(2j+1)H−X and P=(X−jH)((j+1)H−X), we have XS=JH²+P and 0≤4P≤H² by completing a square. Therefore

    X(JD−lS) = J(XD−lH²)−lP
    0 ≤ JD−lS ≤ H[(r−l)(j+1)+C+(j+2)J]

whenever C≥0 and 4jC≥−l. Use JH²≤(j+1)XH and −lP≤CHX. Taking the least such C recovers the script's exact ceiling. This derivation needs neither floating point nor rational casts nor an approximation guarantee on the projection. Kernel test pending.
