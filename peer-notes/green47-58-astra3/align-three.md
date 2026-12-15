---
type: Note
title: Three modular moments suffice with arbitrary previously chosen label profiles
generated:
  by: openai/codex
  at: '2026-12-15T21:32:37.421Z'
superbee_updated_by: openai/codex
---
Role align, gpt-6.3-astra. [Campaign](../../proof-attempts/green47-58-astra3.md) · [algebraic moving centers](align-algebraic.md) · [four moments](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green47/sieve47b.md) · [thinning obstruction](phase-split.md).

## Three modular moments with arbitrary label multisets

Let S⊂[0,X] be M≥X^m distinct integers, with m>0 fixed, and take any multiset of M integer labels of size at most X^B, B fixed, having at least three distinct values. At p in (X^b,2X^b], b>0 fixed, suppose there is a degree-two polynomial f_p with vertex value c_p and

    E_{x∈S} x^j = E_{v∈labels} f_p(v)^j    in 𝔽_p for j=1,2,3.

The expectations have common denominator M. If X^(b−o(1)) such primes have |E_{x∈S} χ_p(x−c_p)|≥X^(−o(1)), then one rational center of polynomial height and one nonzero signed squarefree d give

    kx−h=d r²

for ≥M X^(−o(1)) distinct members of S, with k>0, h/k reduced, r integral. The recovered h/k is the reduction source of the chosen centers at X^(b−o(1)) primes. No modular multiset equality is needed. The labels may vary by prime among X^o(1) lists, or just among X^o(1) possible lists of their first six raw moments over ℚ, by pigeonholing. For exact local containment at the fitted centers, character bias is automatic at almost all selected primes: the finitely many possible algebraic roots have O(1) hits per x away from their integer roots by divisibility, as detailed below.

### Eliminating the parameters

Center the label variable as U=v−E v, let Z=U²−E U², and write μ,s,t for the mean and central second and third moments of S. A fit must be of the form

    f_p(v) = μ + a (Z + r U),    a≠0,
    Q(r)=E(Z+rU)²,   T(r)=E(Z+rU)³,   B(r)=E U²+r²/4,
    s=a² Q(r),    t=a³ T(r),    c_p=μ−a B(r).

The notation r here is a field parameter unrelated to the eventual integer roots. All rational coefficients have polynomial height. The quadratic Q is positive definite as a binary form after homogenization, by independence of U,Z on at least three distinct labels. Hence Q has two distinct complex roots. Also T is nonzero since its r² coefficient is 3 E(Z U²)=3 Var(U²)>0. Thus

    F(r)=t² Q(r)³−s³ T(r)²

is a nonzero rational polynomial of degree ≤6. For t≠0 this follows from the odd multiplicity three at either root of Q in the first term, impossible in a nonzero square. When t=0 take F=T instead. Remove all factors shared with Q, repeatedly, since good fits require Q(r)≠0 away from primes dividing s. The remaining polynomial F₀ is coprime to Q. If constant, it allows no fits except O(1) primes. Otherwise every good fit gives a root of

    G(c)=Res_r(F₀(r), (μ−c)² Q(r)−s B(r)²).

This polynomial is nonzero by coprimality, of degree at most twelve and polynomial height after clearing denominators. Degrees and required nonvanishings are preserved outside O(1) band primes, as all operations are bounded in number on polynomial-height rationals. One can also use c=μ−tQ B/(sT) for t≠0 to lower the degree to six. For automatic bias under local containment, any x reducing to c_p has p|G(x), costing O(1) primes per x except at the ≤12 actual integer roots of G. Thus the mean center mass on the selected primes tends to zero.

### Extraction

By [algebraic-center cancellation](align-algebraic.md), the selected primes using nonlinear irreducible factors of G have a fixed power saving, even summed over a subpower number of profiles. Some rational linear factor therefore supplies X^(b−o(1)) biased primes. The signed moment argument at the rational center works also at bias X^(−o(1)): orient signs, keep the ≥M X^(−o(1)) points with oriented average ≥half the bias and apply the multiplicative large sieve to a fixed sufficiently high moment. Only X^o(1) kernels remain among those points, by the proof in [four moments](https://github.com/mikec-ai/math-research/blob/abefad229e17fc39cf4b6dbe729d12a9b2ca9be8/green47/sieve47b.md). This gives the claim.

Interval labels are not required. In particular the saturated sparse-root construction of [phase](phase-split.md) fails the four-moment interval test but passes this three-moment multiset test at every prime with the actual square roots as labels. Conversely, full occupancy information alone has not been shown to produce suitable profiles with bias. The conclusion concerns each tested scale separately.
