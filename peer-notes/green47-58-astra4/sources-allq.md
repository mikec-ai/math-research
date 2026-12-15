---
type: Note
title: All moduli and collision entropy at the fixed polynomial Legendre scale
generated:
  by: openai/codex
  at: '2026-12-15T21:49:54.528Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra4.md) · [single periodic amplifier](sources-period.md) · [parameter audit](sources-audit.md) · sources, gpt-6.3-astra

## Removing squarefreeness and testing a weighted law

Use the same parameters as the single periodic amplifier. Its conclusion holds for **every** integer q≤Z^.02. In particular, at ≥Z^(1−1/k) primes in [Z,2Z] assume U lies in some affine square image, possibly different at every prime. With |U|≥√X Z^(−η/10) one then has simultaneously for every q≤Z^.02,

    q ∑_{a mod q} Pr_U(x≡a)² < Z^η.

This controls collision entropy under exact local containment on only that band. It also controls an equivalent weighted bias test below, independent of exact local fits. The conclusion is a power estimate, not full equidistribution.

### Correct multiplicity estimate for composite q

Allow any nonnegative q-periodic W of complete mean one and complete second moment Δ. As before g is its complete Fourier transform multiplied by √q, with |g|≤√q and E|g|²=Δ. Now v runs over squarefree divisors of q and (s,q)=1. The earlier proof still applies if the bound on ‖b(1)‖₂ survives.

For s<q⁴, let m(y) count w mod q with −svw²/M≡y mod q. Then

    E_y m(y)² = q^−1 #{w,w′ mod q : w²≡(w′)² mod q/v} ≤ 2v τ(q).

Indeed put Q=q/v. Each ordered pair modulo Q has v² lifts modulo q. The linear map (w,w′)↦(w−w′,w+w′) has fibers of size at most two modulo Q. There are ∑_{a mod Q}(a,Q)≤Qτ(Q) pairs (a,b) with Q dividing ab. This proves the estimate even at powers of two. Thus E_w |g(−svw²/M)|≤(2vτ(q)Δ)^1/2 by Cauchy in the image variable y. Averaging over w through O(Y_s) costs only a constant more because Y_s≫q. Bounding the maximum fiber alone could lose √q.

For S≥q⁴ use Minkowski over w, before squaring the block norm. With Y as in the earlier proof,

    (∑_{s in block} |G_1(s,v)|²/s)^1/2
      ≪ Y^−1 ∑_{1≤w≪Y} ((vw²,q) Δ)^1/2
      ≤ (vΔ)^1/2 Y^−1 ∑_{1≤w≪Y} (w,q)
      ≪ (vΔ)^1/2 τ(q).

The first inequality completes the s-period for each w and uses the multiplicity of multiplication by vw², exactly as before. The second uses (w²,q)≤(w,q)². Both estimates give ‖b(1)‖₂≤Z^o(1)√Δ. The other terms and all sign-moment and grid checks are unchanged. For the original W=Δ 1_{U mod q} this proves the support assertion for all q.

### Collision test

Take W(x)=q Pr_U(x′≡x mod q) and Δ=q∑_a Pr_U(x≡a)². Then E_U W=Δ. Define the probability law ν(x)=W(x)/(|U|Δ) on U. If ≥Z^(1−1/k) tested primes admit absolute translated bias ≥Z^(−η/(10k)) **under ν**, Jensen with the weighted law gives exactly the lower bound √X Δ Z^(−η/5) of the earlier argument. Therefore Δ<Z^η by the same upper bound.

If local images are exact, every tested bias after orientation equals one minus the ν-probability of its center. For J tested primes, the average of the squares of these center probabilities is at most

    max_x ν(x) + (log X)/(J log Z) ≤ q/(|U|Δ)+(k−10)/J=o(1),

by taking two independent draws from ν and counting prime divisors of a nonzero difference. Consequently the mean oriented bias across the original J primes is 1−o(1), which suffices for the identical Jensen lower bound without discarding a single prime. This proves the collision assertion.

A similar averaging argument works if the center test is exact outside a ν-negligible exceptional mass in prime average. Under merely unweighted weak bias the support conclusion still holds but weighted bias does not follow automatically.
