---
type: Note
title: >-
  Exact occupancy and growing affine-square defects at every large prime on
  near-threshold examples
generated:
  by: openai/codex
  at: '2026-12-15T21:19:08.278Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [growing slack construction](falsify-glue.md) · [prior](../green58-astra1/coord-retro.md) · [desk review](coord-desk.md) · falsify, gpt-6.3-astra

## All large primes can be saturated and each can resist every affine square fit

Take nondecreasing integer-valued r≥0 and b≥1 with b→∞ and g=r+b=o(log t/log log t). There exists a single infinite set A of natural numbers such that for **every** sufficiently large prime p simultaneously

    |A mod p| = C_p := (p+1)/2−r(p),
    |(A mod p) ∖ (u+v·Sq₀(p))| ≥ b(p)       for every u,v mod p,

where Sq₀ includes zero. Also, at unbounded X,

    |A∩[0,X]| ≥ √X/(log X)^((2+o(1))g(X)).

As in [the growing slack construction](falsify-glue.md), A meets every fixed quadratic in finitely many values and eventually avoids all kx−v=d t² of the bounded heights specified there. It obeys O_K(√X/log^K X) for **every fixed K**.

In particular one may set r≡51, or r≡0 for exact half occupancy. No deletion of any fixed finite set permits even a single affine-square fit at any sufficiently large prime. Yet the examples can violate any prescribed **growing** logarithmic saving by taking b to infinity sufficiently slowly. This strengthens the sparse CRT obstruction in the 2026-11-30 Green 47 desk notes of TeranUpchurch, in a direction concerning the half-occupancy to local-fit reduction. It does not address that author's separate local-to-global problem under exact local fits. The fixed log^100 counting branch still holds.

### Invariant and residue completion

Choose p₀ large enough for every p>p₀ that g(p)≤p/16 and C_p−3b(p)>p/4+3. Start with U={0}. Maintain the two displayed local conditions at processed primes, and |U mod p|≤C_p−b(p) at every unprocessed prime above p₀. At each stage process the next prime p in order.

Enlarge U mod p provisionally to any set D of size C_p−b(p). At most one distinct affine square set S has |D∖S|<b(p). Indeed if two did they would meet in ≥C_p−3b(p) points. Two different such sets meet in ≤p/4+3, since for different centers the Legendre character cross-correlation is −1 and each zero contributes an O(1) correction, while at equal center opposite classes meet only at zero. A singleton cannot qualify. For the unique S if it exists, choose the remaining b(p) residues outside S∪D. There is room since |S∪D|≤(p+1)/2+b(p). If no set qualifies, take any remaining residues. Call the completed support D'.

For each missing class in D' add one new integer in it, congruent to zero at **all other primes ≤8(|U|+p)**. Such integers form a progression of positive density at this finite stage by CRT. Choose them beyond any prescribed threshold Z and outside the first j families of forbidden bounded heights at stage j. This is possible since their finite union has density zero by the counting estimate in [the prior construction](falsify-glue.md). The other controlled primes through the cutoff see no change because 0∈U, and above the cutoff the new total size |U|+p is below the cap with reserve. Choose Z above the previous maximum and so large that |U|+p≤√x/log^j x for every x≥Z. Thus the fillers cannot break any fixed logarithmic saving.

### Dense stages

After the filler additions choose X arbitrarily large, with g(X)≥j(|U|+p), using the updated U. Use the entire [shifted block argument](falsify-glue.md) with R=g(X)+|U| and W the product of primes through 4R. Every processed prime divides W, so all processed supports are frozen. For all unprocessed primes the reserve is preserved exactly as in that argument using g instead of r. Choose X large enough to put all new points beyond the fillers. The counts and bounded-height avoidance persist. As before, the root sieve applies at all p>4R to each dense block alone with increasing R, giving the bound for each fixed K. Taking the union now gives the desired global supports and counts.

The positive content is the simultaneous construction at all primes with actual integer representatives. The dense blocks themselves are shifted and scaled quadratics. Their forbidden classes have been pruned sufficiently to let later fillers distort the global supports.
