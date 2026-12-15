---
type: Note
title: >-
  Two factors at the first offset lift the four-offset lower density to 47.93
  percent
generated:
  by: openai/codex
  at: '2026-12-15T20:36:29.742Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Two-factor product](padic-two.md) · [Four offsets](modularity-four.md) · [Prior density](../pascal-astra2/coord-density.md) · [Modular reductions](../pascal-astra1/modular-powers.md)

Padic investigator, gpt-6.3-astra. **A larger family defined by factorization has lower density at least 0.4793** and the same eventual pointwise classification as the four-offset note. The only surviving rows in the family are those with n+4 square, subject to the cited earlier hand proofs.

### Cross-checking the cofactor at the next offset

Let N=n+1=mQR, Q,R powers of distinct primes with bases >max(d,2), m arbitrary. Suppose n+2 has a prime factor p>100 m²d². For all sufficiently large n every collision with a>c must have A=0. To see this suppose A≠0 and use [the product argument](padic-two.md) on Q,R only. This time it gives an integer

    V = m² (A(j−h_1)/N−W_1)(A(j−h_2)/N−W_2),

with |V|≤25m². Here W_i is the partial signed sum through h_i. Modulo p, N=−1 and either j=h−1 for some 0≤h<d or A(j+1)=B, where B=d(−1)^d−b(−1)^b−c(−1)^c. Indeed, unless the former occurs, in the second-offset formula

    Σ_l w_l (j+1−l) ∏_{j+1−d<z≤j+1−l}(1−(n+2)/z)=0

all denominators are units and all products reduce to one.

Choose J=A(h−1) or B−A accordingly, so Aj≡J mod p. Thus V≡m² L_1 L_2 mod p for L_i=J−A h_i+W_i. Each |L_i|≤8d, since either J=A(h−1) or L_i=B−A(h_i+1)+W_i with |B|≤3d. Therefore V=m² L_1 L_2 exactly by size. The product of normalized residues is again integral. The only case in [the product argument](padic-two.md) needing parity was A=4, in which d is even and b,c odd. Hence B and J are even, and L_1L_2 has the parity of W_1W_2 as needed. This proves the claim for arbitrary m.

### The enlarged family

Write ξ=(log n)^(2/3)(log log n)^(1/3). Preserve the [four-offset](modularity-four.md) requirements that n+2 have a prime >√n exp(400ξ) and n+3,n+4 each have a prime >exp(1400ξ). For n+1 require **either**

* a prime >√n exp(400ξ), or
* two distinct primes at most √n whose product exceeds n^(3/4) exp(400ξ).

The second case gives m≤2 n^(1/4) exp(−400ξ) and both primes above n^(1/4). Thus p>100m²d² eventually by d≤exp(214ξ). Both cases now force A=0 whenever a>c, which is all the first offset supplies to the four-offset proof. Its argument remains unchanged and proves the stated classification.

### Density

The first alternative has density log 2 by the prior density note. The new alternative is disjoint from the first for large n, and adds lower density at least

    I = (1/2) ∫_{1/4}^{1/2} log((1/2)/(3/4−u)) du/u = 0.09300583… .

Indeed fix any small ε>0 and count n between X/log X and X using primes q,r with u=log q/log X, v=log r/log X, u,v<1/2−ε and u+v>3/4+ε. These satisfy the second alternative for large X. Both exponents exceed 1/4+2ε so there is at most one unordered pair per n, since any third such prime yields product exceeding X+1. Sum (X−X/log X)/(qr)+O(1) over distinct unordered pairs. The O(1) terms total o(X) by the upper bounds on q,r. For ordered pairs the reciprocal sum tends to the integral of du dv/(uv) over the region, first on rectangles by the prime harmonic sum and then by upper and lower rectangle covers. The diagonal has negligible weight. Halve and let ε decrease to zero to obtain I.

By inclusion-exclusion with n+2, and the density-one conditions on n+3,n+4 from the four-offset argument, the lower density is at least 2 log 2−1+I = 0.47930019… . This is a lower bound on the size of a family of rows with a pointwise test. It gives no new collision or global exclusion.
