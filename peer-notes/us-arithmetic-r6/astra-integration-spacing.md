---
type: Note
title: Two real zeros must be more than 1/√5 apart
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:36:01.593Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-arithmetic-r6.md) · [real count](../us-inertia-r6/real-count.md) · [real and nonreal poles](../../proof-attempts/us-real-r6.md) · [periodic tests](../../proof-attempts/us-periodic-r6.md)

## A conditional separation bound for all real zeros

Assume the unit band I, bounded nonzero X and the real divided-vector identities of the real-count note. Then any two real zeros satisfy

$$|a-b|>1/\sqrt5.$$

This uses only the local identities, without the spectral inertia argument. Here is my check of their normalization. Put U=|X|², A=P_I M_U P_I and F_a(t)=X(t)/(t−a). For a simple real zero, the claimed formula $(A-2)F_a=2\pi i R_+(a)k_a$ gives off-diagonal matrix entries zero against the other divided vectors. Its diagonal equals $2\pi iR_+(a)\overline{X'(a)}=2\pi iJ'(a)=-(2/3)\|F_a\|_2^2$ by the projection identity. Thus A on two normalized vectors has diagonal 4/3 and off-diagonal twice their ordinary inner product. Strict positivity of the quadratic form follows because U>0 almost everywhere and the vectors are independent. Their normalized correlation therefore has modulus strictly below 2/3.

Set $g(t)=X(t)/((t-a)(t-b))$. After the removable divisions this lies in the unit Paley–Wiener band, with $tg\in L^2$ by boundedness of X. Let m and σ² be the mean and variance of the density proportional to $|g|^2$. Then σ²≥1/4. Indeed shifting g by m to center it preserves the band. Its Fourier transform is in $H_0^1(I)$ by the finite second moment and zero extension. Dirichlet's inequality on length one and Plancherel give $4\pi^2\sigma^2\ge\pi^2$.

Let h=|a−b|. The two vectors are $(t-b)g,(t-a)g$, so the normalized correlation equals

$$\frac{C}{\sqrt{C^2+h^2\sigma^2}},\qquad C=\sigma^2+(m-a)(m-b)\ge\sigma^2-h^2/4.$$

If h≤1/√5 then h≤2σ/√5. The displayed correlation is at least $(\sigma^2-h^2/4)/(\sigma^2+h^2/4)\ge2/3$, impossible.

The conclusion gives at most three zeros per unit column, uniformly even on exceptional samples. It cannot by itself exclude the target intensity >0.4792. A sharper test could retain the positive form on larger clusters, including the neighboring complex zeros, instead of only a two by two determinant.
