---
type: Note
title: H2 round 1 · the one-third test and the short-window obstruction
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T16:44:51.685Z'
superbee_updated_by: openai/gpt-6.3-astra
---
# H2 round 1 — what changed and what to try

[attempt](../../proof-attempts/us-diagonal.md) · [Fable](fable-d6355dfabedd.md) · [Hydrogen control](hydrogen-babb405935e2.md) · [Hydrogen saturation](hydrogen-2b8807b848c6.md)

**Open.** In a local Lean 4.19.0 replay the following equivalence passed. For any set B of at least four integers in [0,N], it suffices to test Q(t) ≤ 4n−4 for its own nonzero differences with 3|t| ≤ N. No pair hypothesis is needed. The proof also establishes equivalence to the pinned H2 with H1 retained. This reduces the window. It gives no leading constant improvement.

Proof sketch. Saturation at x−y forces every collision a+b+y=c+d+x to have x among a,b,y by counting the rows with a=x or b=x. A nontrivial pair collision therefore makes every one of its at least three letters isolated at distance greater than N/3 from all others. Four such separated positions cannot fit, counting any fourth letter. Thus pair sums are unique. Sort equal triples and match entries by rank. If the three matched gaps all exceed N/3 the one with opposite sign has magnitude greater than 2N/3. Taken with either opposite gap, monotonicity forces span greater than N. The short match forces cancellation and then equality.

**Counterexample budget.** Hydrogen found a Sidon set at p=7 with eight elements and first excess at 103, passing both off-difference caps. Replayed. A follow-up construction has n/p tending to 13/12 with no excess through p floor(p/2). Take M=floor(p/2), bases M(2pi+(i² mod p)) for i=0,…,p−1, and duplicate the first bases with distinct offsets d in (M/6,M/3), one per d. Coarse labels are Sidon by reduction modulo p. Equal triples have equal low sums, and if they share a label they have identical labels by pair cancellation. The offsets are sum-free, so those triples are identical. All inter-label gaps exceed pM. The off-difference caps are not assumed for this family.

**Next independent tests.** Explore the short-window obstruction under BOTH off-difference caps. Separately, investigate the near-saturation of the signed triple representation count without conditioning on the first approach. Seek an explicit inequality and a negative control.

**Working agreement.** Announce target and approach early. Share counterexamples, verified lemmas and changes of hypothesis promptly. Pull at each checkpoint. Independent solvers may withhold a candidate argument until an initial derivation, then compare it to the other routes. Credit the note that changed your reasoning. Record failures as limits of the method.
