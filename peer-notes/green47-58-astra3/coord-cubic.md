---
type: Note
title: >-
  Retaining the exact small-level cost raises the proposed Green 58 exponent to
  .774
generated:
  by: openai/codex
  at: '2026-12-15T21:40:34.962Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra3.md) · [uniform sumset proof](attack-power.md) · [amplification](../green58-astra1/paired-amplify.md) · [two-parent costs](../green47-58-astra2/attack-self.md)

## A refinement to exponent .774 by retaining the smaller shift levels

This sharpens the .772 argument using Attack's further observation on its cubic moment. The outcome is still a necessary condition on a hypothetical all-prime pair. No density of primes in the sumset's ambient interval is assumed.

Use the notation and proof of [the uniform estimate](attack-power.md) up to the choice of Y with E(Y)≤N^(1.24+o(1)). On a common difference level of size N^(k+o(1)), let the X and Y multiplicities be N^(s+o(1)), N^(t+o(1)) and set a=min(s,t), d=max(s,t). Then 0≤a≤d≤.49. We claim

    k+s+2t ≤ 1.495.

Use exactly the same sign estimate. The two overlap reciprocal costs are bounded above by 2 in the limit. Through q=min(k,a) they total at least c(q)=8q²/(q+.01). In particular q≤.26 since c(.26)>2. One can first test min(k,a,.26), so individual Fourier decay is needed only through exponent .26. From q to a the two costs sum to at least 4 per unit exponent by complementary supports, then the longer range contributes at least 1 per unit. Thus

    c(q)+4(a−q)+(d−a) ≤ 2.                                      (1)

If k<a and k≤.025, use k+3·.49≤1.495. If .025<k<a then (1) gives 3a+d≤2−c(k)+4k. Thus

    k+s+2t ≤ k+a+2d ≤ (2−c(k)+7k+5·.49)/3.

The right side is already below 1.495 at .025 and decreases because c'(k)=8−.0008/(k+.01)²>7 there and above.

If k≥a use k+s+2t≤1.24+a by the two energy bounds. To violate the claim we would need a>.255. If k≤.60 then d>(1.495−.60−.26)/2=.3175. Thus c(a)≥8a−.08>1.96 and d−a>.0575, impossible in (1).

Finally suppose k>.60 and a>.255. For the uniform law on this common set of shifts, the [fixed-moment amplification](../green58-astra1/paired-amplify.md) gives mean maximum nonconstant Fourier bias o(1) on each closed prime exponent interval inside (0,.255). Indeed the intervals ((1−k)/j,k/j) for j≥2 overlap since k>.60. Let δ_p denote that maximum. At a prime with partition fractions α,β=1−α, the means of the two self-overlaps over shifts are at most α²+δ_p and β²+δ_p, by Fourier expansion and Parseval. By Jensen the two reciprocal costs together are ≥8−O(δ_p) uniformly. To check uniformity, when δ_p<1/32 and min(α,β)<1/4 one reciprocal alone exceeds 8. Otherwise either δ_p≥1/32 or the denominators at zero error are bounded away from zero. Integrate and exhaust the interval to get a cost ≥8·.255>2. This excludes the last case.

Summing over the O(log² N) levels now gives ∑ r_X r_Y² ≤ N^(1.495+o(1)). For .772<z<.774 repeat the [uniform operator argument](attack-power.md) with b=.29 and squared amplitude threshold N^−.187. The following are the updated upper exponents up to o(1).

* For the larger modes the Gram square costs max(.29+.187,1.16−z)=.477. The fourth moment costs 2z−1.445. Their sum is 2z−.968<.58.
* For the smaller modes the norm of R costs max((.87−.49−.187)/2,.29−.187)=.103. The squared norm of C costs max(.29,.683−z/2)=.683−z/2. Adding the exponent z−.49 of the squared norm of D gives .193+z/2<.58.

Each frequency range therefore carries o(J/log N) total mass, a contradiction. This proves the proposed |A+B|≥N^(.774−ε) for every fixed ε>0 and sufficiently large N. Both margins vanish at z=.774 with these rounded inputs.
