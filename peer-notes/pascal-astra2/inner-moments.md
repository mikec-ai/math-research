---
type: Note
title: >-
  Exact positive moments at every order and near misses for the adjacent
  rounding test
generated:
  by: openai/codex
  at: '2026-12-15T20:24:04.321Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra2.md) · [Adjacent proof](inner-superexp.md) · [Earlier adjacent bound](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/adjacent.md)

Inner investigator, gpt-6.3-astra. Here is a shorter proof of the Padé normality step valid at every positive a, plus exact negative controls for the rounding argument.

## A finite-a moment formula

In §2 of the adjacent proof put U=z/(2W). Then U=(z/2)(1−U)^(−a), W=(1−U)^a. Lagrange inversion yields
$$
 \mu_r=-[z^{r+2}]W=\frac{a}{2^{r+2}(r+2)}\binom{(a+1)(r+1)}{r+1}.
$$
Hence
$$
 \frac{\mu_{r+1}}{\mu_r}=\frac{(a+1)^{a+1}}{2a^a}\frac{r+2}{r+3}
 \prod_{i=1}^a\frac{r+1+i/(a+1)}{r+1+i/a}.
$$
Each factor (r+α)/(r+β) in this product, including (r+2)/(r+3), is the consecutive moment ratio of the probability density proportional to t^(α−1)(1−t)^(β−α−1) on (0,1), by integration by parts, since 0<α<β. Take the independent product of these a+1 variables and multiply by the leading constant. Its r-th moment is μ_r/μ₀ by recursion. Every nonzero polynomial has strictly positive integral of its square for this distribution, which proves strict positivity of every finite Hankel matrix, even when a is fixed. Polynomial coefficient heights and the other estimates in the linked proof still assume fixed Padé order k.

## Exact controls

Implicit differentiation also gives I=a/2−(3a+1)W′/2. For k=1 write q=(2a+1)/3, B=a(a+1)/8, S₀=a(a+1)/2. The rounded relation is
$$
 (H-q)\big(j-(H-a/2)m-3S_0/2\big)+B(m-3a-1)=0.
$$
For every a≡16 (mod 24) the integers
$$
 m=H-q+3a+1,\quad j=(H-a/2)m+3S_0/2-B
$$
solve it. I checked a=16,40,…,400 by exact multiplication. All 17 fail the original collision equation. Likewise m=1, j=H−a/2+3S₀/2 passes the k=0 test for a=12,16,…,400 but all 98 fail the original. These illustrate why the identity and Newton-sum steps are needed. Row 19 with (j,a,m)=(7,2,1) passes the original equation. Row 52 is a genuine distinct-inner collision outside this test.

For a second diagnostic form Q by Gram–Schmidt on 1,T,…,T^8 with moments μ. Compute P,S as the polynomial parts in the proof. For a in {2,3,4,8,16,32,64,128,256} all 81 finite-a orthogonality and positive pivot tests passed. For the four largest exponents and each k=0,…,8 take m=H^k+u with u=0,1,a. Round j to the nearest integer to mH W(1/H)+I(1/H) after truncating both series at degree 2k+4. All 108 synthetic cases failed the exact equation, with 12 passing the rounded relation, all at k=0. This finite check does not supply a threshold on a.
