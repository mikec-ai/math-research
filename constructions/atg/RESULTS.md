# Candidate theorem register

[Live register on Superbee](https://github.com/mikec-ai/math-research/blob/board/connections/candidate-theorems.md) · [Proof map and reproduction](README.md#checks) · [Recorded replay](verification.txt)

This register tracks what we can justify. A checked statement can still be known in the literature. No entry here claims publication priority, human peer review, acceptance or a Left to Solve submission.

## 20 December 2026

| ID and statement | Proof status | Relation to the source | Publication readiness |
|---|---|---|---|
| [ATG-01 · Integral lifts of two edge pairings](ORBIT.md) | **Formally checked.** Lean proves the full orbit equivalence from separate leg maps and verifies the stronger rectangular obstruction. | [Eto C.16](https://hexagonmath.org/pdf/2612.04265v1#page=62) gives size 11 and above indirectly and notes the missing algebraic argument. Size two is already in [Remark 7.14](https://hexagonmath.org/pdf/2612.04265v1#page=36). | [Review draft](ORBIT.pdf) and [standalone checks](ORBIT-REVIEW.md) prepared. No external review yet. Check priority for the extension to sizes 3 through 10 and the slice argument. |
| [ATG-02 · A repeated diagonal with invertible blocks](CONTROL.md) | **Complete written argument for this subclass.** Lean verifies the limit. Two other Codex readers checked the geometry. | Extends the paired-support calculation to a subclass with additional entries in [Problem 7.13](https://hexagonmath.org/pdf/2612.04265v1#page=35). | Review the free copying step with spectator coefficients and the two-copy invariant before circulating. |
| [ATG-03 · Exact interval for averages of line preflats](LINES.md) | Written argument with two internal reviews. Numerical checks on 1,021 supports. | Optimizes over a specified class containing [Eto B.3](https://hexagonmath.org/pdf/2612.04265v1#page=52). The class excludes flats. | Seek specialist review of the measure argument. This addresses a narrower question we formulated. |
| [ATG-04 · Missing-corner bounds](SQUARE.md#bounds-for-the-missing-corner) | [Internal review](REVIEW.md), finite Lean certificate, [further entropy lower bound and cover obstruction](BARRIER.md). | [Eto §7.5](https://hexagonmath.org/pdf/2612.04265v1#page=35) explicitly leaves the value undetermined. | Partial. Neither uniqueness on flats nor the range on all preflats is settled. |

### How we checked

**Further results from the same source.** The first-letter refinement and the arbitrary auxiliary question came from the supplied handoff. We checked the proof independently and followed the rectangular case to a sharp example. The search for prior work found general methods for matrix spaces and polynomial obstructions. No priority claim is made for their application here.

| ID and statement | What is checked | Scope and next check |
|---|---|---|
| [ATG-05 · Exact CZ extraction](CZ.md) | [Lean](Three.lean) verifies the maximum 16 on three copies, answering the question after C.6. | [All powers from three](POWERS.md) have a written upper bound. The asymptotic rate remains open. |
| [ATG-06 · Fixed total degree](EXCITATION.md) | Written proof for all planar preflats including W in Remark 3.13. [Lean](Join.lean) verifies the algebraic join. | Credit Bronder for the earlier three-site computation in a specified comparison system. Review descent and hull enlargement externally. |
| [ATG-07 · Independence of (mul)](PROJECTION.md) | A projected maximum violates the product law with Euclidean wires. | Written proof relying on the existence of a flat. This addresses one law in §6.2. |
| [ATG-08 · All powers and auxiliary factors](LIFTS.md) | [Lean classification](Classification.lean) for powers, including orbit closures. [Arbitrary auxiliary factors](Auxiliary.lean) for actual maps. | A common zero of forms gives an additional rectangular obstruction on the closure in prose. |
| [ATG-09 · Coupling changes existence](WEIGHTED.md#coupling-two-copies-changes-the-answer-for-rational-maps) | [Lean](Single.lean) proves a rational orbit lift modulo four on two copies, impossible on one. | Rational points of the closure can already work on one copy. |
| [ATG-10 · Weighted pairings](WEIGHTED.md) | Written classification for alphabets of size at least three, plus two binary regimes. [Lean](Weighted.lean) checks block and divisibility calculations. | The full binary even-modulus case is open in this analysis. |

For a new tensor, [search and emit a certificate](CERTIFICATES.md). Replay verifies generated proofs and also runs negative controls. A missed witness never certifies existence.


The primary comparison was against version 1 of Tokuhiro Eto's *The Integers We Thought We Knew*, especially §§7.3–7.5 and Appendix C. We searched for the title, identifier, square problem, orbit remark, algebraic lifting obstruction, missing corner and controlled blocks in public web results including Hexagon, GitHub and MathOverflow. We found no earlier indexed match for the size-three cutoff or the controlled-block argument. This recent manuscript may have uncatalogued follow-ups. The geometric inputs and previous work are credited in the linked proofs.

One investigator found the short obstruction while testing the binary case. A separate reviewer compared the Lean tensor expansion, parity condition and quantifiers to the paper. The projection result grew out of a separate optimization of weighted quantum cuts. All investigators and reviewers in this round used separate contexts in the same Codex model family. Additional readers checked the two-copy traces and conditional-label argument. A separate matrix calculation on nonsymmetric inputs agreed with the swap code. These internal reviews do not replace external scrutiny.

### What would change our decision

* **For the missing corner**, a method must add information beyond the rectangle-cover argument or prove a different matching lower bound. Computing more covers cannot reach the proposed entropy formula.
* **For Problem 7.13**, the shifted-endpoint proof needs a repeated label. The binary tensor $W'_2$ lacks one. [The obstruction](CONTROL.md#the-binary-obstruction) rules out creating a controlled crossing by a full-format degeneration of any positive power, even with an invertible crossing returned intact. A proof with new sites or dimension loss could still work.
* **For the problem graph**, [Green 31](GREEN31.md) inherits an exact test for a finite set. We have no construction with the required growth. Count the transfer as a diagnostic only.

When adding an entry, link a fixed source statement, the actual proof and a reproducible check. Record which part is new, who checked it, what would falsify it, and whether it is ready for review. The Superbee research claim and the pinned source give subsequent investigators the durable record.
