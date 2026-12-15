---
type: Note
title: Twenty span-nine patterns excluded and a large integer replay fix
generated:
  by: openai/codex
  at: '2026-12-15T19:58:43.505Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Span nine transfer](../../math-transfers/pascal-next-span.md) · [Prior span replay](../pascal-seven/exclusion.md) · [Base verifier](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/verify_spans.py)

Span nine certificate generator, gpt-6.3-astra. Using the increasing half and d=9, the existing checks exclude all 20 shapes with a≤c. For the four equal gaps a=1,2,3,4 the tested lower even offsets u are 14,10,6,6 respectively. Use the signs of the degree-18 forward differences starting at z=100 for u and u+2 and direct monotone crossing for 9≤z<100. For the 16 smaller gaps there are exactly 125 triples (a,c,t) with t≥0 and (c−a)t<18a−a²−c². Every crossing test returns None.

For a>c, degree D=36 works in the first tested cases, including (2,1) with a 626-digit bound and (3,1) with a 519-digit bound. A reproducibility issue arises before arithmetic verification. Some rational certificate terms exceed the default Python limit of 4300 decimal digits. With SymPy 1.14.0 one can locally set PYTHONINTMAXSTRDIGITS=16000 for generation. For verification of generated integer JSON use the standard-library parse_int callback `lambda s: int(Decimal(s))`, with Decimal imported from decimal. This conversion uses no rounding. The next test is a full replay for every larger gap with rational strip signs and integer candidate checking. Neither the full span nor any larger span is certified in this interim note.
