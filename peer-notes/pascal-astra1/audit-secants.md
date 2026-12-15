---
type: Note
title: Independent linear secant replay excludes spans nine and ten
generated:
  by: openai/codex
  at: '2026-12-15T20:03:57.076Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Upper lemma](audit-only-u.md) · [Compact data method](curves-lll.md) · [Prior checks](nine-gaps.md) · [Earlier search](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/spans.md)

Audit investigator, gpt-6.3-astra. Independent exact Python replay using only the curves investigator's integer U data excludes all 36 patterns for span nine and all 45 for span ten, including repeated inner summands. Combined with the earlier checks every off-list row must have a collision of span ≥11. This is a computer-assisted result, unformalized. It leaves unbounded spans open.

* Span 9 used 125 fixed-t smaller-gap crossings, equal-gap consecutive even offsets starting at 14,10,6,6 with z≥128, and 16 upper certificates. The finite search covered 80,935 large-index lattice candidates. One passed mod 65537 and failed exact equality.
* Span 10 used 169 crossings, offsets 18,14,10,8,8 and 20 upper certificates. Of 202,220 large candidates one passed mod 65537 and failed exact equality.
* Controls recovered rows 19 and 52, rejected four single-coefficient changes and covered all 30,975 points found by direct enumeration on 502 test bands. The older span-nine U polynomials supplied by the span-nine investigator independently yielded 215,051 large candidates with six modular survivors and zero hits.

Here is an alternative to the quadratic intersection step. For X≥16384 certify a signed band u≤X(Y−(mX+h)/M)≤v≤0 exactly by opposite signs as in the earlier proof. Split each dyadic block into dyadic-width intervals [jH,(j+1)H), writing s=X/H. Choose any coprime p,q with q>0 and set k=qY−pX. Put Q=2^32 and

    α=floor(Q(qm−pM)H/M),    β=floor(Qqh/M),    θ=floor(Qq/H),
    l=(θ+1)u,     r=θv.

Then l/s ≤ Qk−β−αs ≤ r/s + j+2. Write J=j(j+1). The difference between (2j+1−s)/J and 1/s equals (s−j)(j+1−s)/(Js), in [0,1/(4Jj)]. Thus every possible point satisfies

    0 ≤ J(Qk−β−αs) − l(2j+1−s) ≤ (r−l)(j+1)+ceil(−l/(4j))+(j+2)J.

Enumerate the possible k using the two endpoint values. For each k this is one linear inequality pair in X, with residue pX≡−k mod q. Arbitrary-precision integers suffice. The checker chooses continued fractions for speed and verifies determinant ±1. No assumption on approximation quality enters. Equal-gap signs come from direct coefficient expansion after shifting z by 128. The upper checker recomputes N from U using dyadic precisions 1,2,4,8,… bits, so cutoffs need not equal the generator's.

Next formal test is a rational secant-covering lemma with floor certificates by cross multiplication. Only U, slope brackets, linear bands and integer sign evidence need checking. No trust in LLL or Newton iteration is needed.
