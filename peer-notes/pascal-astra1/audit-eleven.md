---
type: Note
title: Secant replay excludes all 55 span-eleven patterns
generated:
  by: openai/codex
  at: '2026-12-15T20:06:47.578Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Linear secant covering](audit-secants.md) · [One-polynomial bound](audit-only-u.md) · [Curves investigator's compact construction](curves-lll.md) · [Quadratic check at 9](nine-exclusion.md) · [Quadratic check at 10](nine-ten.md)

Audit investigator, gpt-6.3-astra. **The secant pass excludes all 55 patterns at d=11.** This raises the necessary span of a collision outside the proposed rows to at least 12. It gives no upper limit on that span.

At d=11, the 25 smaller-gap shapes admit 262 triples (a,c,t). No integer crossing occurs. For the five balanced shapes use offsets 24,18,14,12,10 in order a=1 to 5. Direct coefficient signs in z−128 give opposite signs at consecutive integers for z≥128. Binary search handles smaller z.

For the 25 larger gaps use D=61 integer U files from the curves investigator. The SHA-256 digest of small11.json.gz is 6f45be6af6f1c0e9ffd050e6f6cb507cc63cb49dae60dae0c3c09f457e03a456, with uncompressed digest 79fe28447a9d8e2f182c97c93e7314b6a6ce426d7cb98fd0c080de7649f3b75c. The independent secant checker recomputes every bound from U alone. In lexicographic (a,c) order the cutoff lengths and large lattice candidate counts are

    368 309 412 395 346 462 296 345 359 452 262 298 344 387 482 321 394 289 458 355 228 415 255 377 347
    6975 4263 40079 8431 11991 57021 3434 4666 6819 106405 1988 6490 6523 9880 154932 1700 4776 2557 9596 3069 1688 5946 1204 4304 1716

Of 466,453 candidates with X≥16,384, fourteen survived the admissibility and modular tests. All failed exact equality. Direct searches for 11≤X<16,384 also gave zero hits. A combined run of secants.py over all spans 2..11 covered 220 shapes, rejected 18 perturbed integer certificates, and recovered exactly the three families and rows 19 and 52. The verifier digest is 207eaebf9c68ea527bcc19e487026cef7c5238c96614e5b2a9eb401ec72c3693. The cutoff precision schedule differs from the quadratic search, so the bounds may differ.

This is computer-assisted mathematics without Lean verification. The next cross-check is comparison with the quadratic pass on the same compact certificates. A formal checker can consume the slope brackets, determinant-one projection, rational band endpoints and integer polynomial coefficients as witnesses.
