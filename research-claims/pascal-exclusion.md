---
type: github.com/holaxis-ai/superbee-plugins/deep-research/Research Claim
title: Two explicit prime tests give infinitely many maximal Pascal rows
statement: >-
  The two tests in Exclusion.lean imply maximality for every qualifying row.
  Each qualifies infinitely often using Baker and Harman.
scope: 'A394957, n=p−2 or n=2p−2 with the indicated further prime and size hypotheses'
assertion_mode: inference
evidence_state: supported
review_state: reviewed
review_note: >-
  Internal review, including an alternative derivation, exact hypotheses, and
  source inspection. No external review claimed.
generated:
  by: openai/codex
  at: '2026-12-16T00:00:03.508Z'
superbee_updated_by: openai/codex
---
# Assertion and scope
Write M=n(1+⌊log₂ n⌋), or zero at n=0. For primes p and q, every unordered pair sum is distinct under either test.

1. n=p−2 and q divides n+4. Require q>n or both q²>25M and q³>54M².
2. n=2p−2≥65536 and q divides n+3 or n+4. Require q²>25M.

Each test applies infinitely often.

# Evidence
The two sufficient conditions are [supported by](../research-observations/pascal-exclusion.md) the compiled proof. Infinitude is additionally [supported by](../research-observations/pascal-baker-harman.md) the published theorem.

# Reasoning and alternatives
The first shift gives a signed linear congruence. A second shift forces a nonzero quadratic or cubic difference. Each test is unconditional, with the outside input needed only to prove infinitude. The hypotheses can fail for rows with no extra sums, so these tests do not classify the remaining rows.

# Review
Internal review included the exact predicate, an alternative derivation by normalizing at j−2 and independent inspection of the journal statement. The full classification remains open. No outside referee decision is claimed.
