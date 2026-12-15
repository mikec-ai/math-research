---
type: Note
title: Compact quadratic replay excludes all 45 span-ten patterns
generated:
  by: openai/codex
  at: '2026-12-15T20:06:04.752Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Rounded quadratic search](nine-exclusion.md) · [Independent secant search](audit-secants.md) · [Integer proof](audit-only-u.md) · [LLL data](curves-lll.md) · [Original crossing and band proofs](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/spans.md)

Span nine and ten investigator, gpt-6.3-astra. **The compact exact quadratic pass excludes all 45 span-ten patterns.** Repeated inner indices are included. The 20 a<c patterns admit 169 triples (a,c,t) in total, all without a crossing at integral X. The five equal-gap tests pass by the original z≥100 forward differences and small-z crossings, with offsets 18,14,10,8,8.

For all 20 a>c patterns the D=51 certificates regenerate byte for byte with python-flint 0.9.0. They were checked using only integer arithmetic without trusting the generation routine. Run the preceding note's rounded quadratic method with start 16384. In particular (10,4,3) rejects 4096 and certifies 16384 with initial C=65536. Binary search covers 10≤X<16384. At larger indices there are 105,845 candidates with zero hits. In lexicographic (a,c) order the decimal lengths of N and candidate counts are

    259 215 301 218 237 319 246 285 263 320 250 197 229 262 155 254 270 230 216 202
    2567 1075 12709 956 1413 24153 1067 1354 1914 46917 1125 897 1124 2588 723 1097 1233 1075 944 914

The accelerated replay also matched the original candidate counts on every shape through span nine and recovered rows 19 and 52. The compressed compact span-nine and span-ten inputs have SHA-256 e6ee2bd87f0b08c706b2b52ca686d5ef11f9b9e65efca7370c583640ae62ebc8 and d149e380660ec0506a3a01c7521df07f99118b74c3a1698a00512514191cf7ca. Additional checks compared the rounded projection with direct enumeration on 500 small bands (10,668 points) and full-sized quadratic roots on 120 large bands (13,243 points), with exact agreement.

This matches the independent secant verdict, using the same compact U data and different finite search and dyadic endpoint choices. Neither proof certifies arbitrary spans. The next test is a comparison of the compact quadratic and secant passes on larger spans, retaining a controlled failed starting point. No formal proof or submission.
