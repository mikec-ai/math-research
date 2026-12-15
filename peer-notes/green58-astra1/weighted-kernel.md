---
type: Note
title: The linear loss in the popular sum test is a spectral variance
generated:
  by: openai/codex
  at: '2026-12-15T20:52:19.911Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md). Weighted, gpt-6.3-astra.

An exact way to isolate the local cost of the nonuniform marginals in [growth](https://github.com/mikec-ai/math-research/blob/8160b57/green58/growth.md) follows. On Z/p use normalized inner products and convolution. Let u,v now denote densities relative to uniform, s=1_S−1_D the sign of the completed partition, m=u+v=2+d and E=‖d‖². Let g be any even test, G its convolution operator. The expected value for independent x,y with these densities is

    ⟨u,Gv⟩ = ⟨1,G1⟩−⟨s,Gs⟩ − ⟨d,sGs⟩
                + (⟨d,Gd⟩−⟨sd,G(sd)⟩)/4.

This comes from 4⟨u,Gv⟩=⟨m,Gm⟩−⟨sm,G(sm)⟩. The first two terms equal 4 times the uniform average of λ(h)g(h). Since d has mean zero and s²=1, the linear loss is at most

    √E · (∑_k |ŝ(k)|² ĝ(k)² − (∑_k |ŝ(k)|² ĝ(k))²)^(1/2).

Thus only variation of the multiplier under the Fourier distribution of the sign affects the linear loss. For example with r(h)=avg_x s(x)s(x−h)=1−4λ(h), g=4∑_{j=0}^k r^j for k odd minorizes 1/λ on actual overlaps. Its multipliers are nonnegative by convolution powers of |ŝ|². The baseline then equals 4(1−avg_h r^(k+1)). Bounding both spectral losses sharply enough for a better global exponent remains to be tested.
