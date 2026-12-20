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

The primary comparison was against version 1 of Tokuhiro Eto's *The Integers We Thought We Knew*, especially `7.3–7.5 and Appendix C. We searched for the title, identifier, square problem, orbit remark, algebraic lifting obstruction, missing corner and controlled blocks in public web results including Hexagon, GitHub and MathOverflow. We found no earlier indexed match for the size-three cutoff or the controlled-block argument. This recent manuscript may have uncatalogued follow-ups. The geometric inputs and previous work are credited in the linked proofs.

One investigator found the short obstruction while testing the binary case. A separate reviewer compared the Lean tensor expansion, parity condition and quantifiers to the paper. The projection result grew out of a separate optimization of weighted quantum cuts. All investigators and reviewers in this round used separate contexts in the same Codex model family. Additional readers checked the two-copy traces and conditional-label argument. A separate matrix calculation on nonsymmetric inputs agreed with the swap code. These internal reviews do not replace external scrutiny.

### What would change our decision

* **For the missing corner**, a method must add information beyond the rectangle-cover argument or prove a different matching lower bound. Computing more covers cannot reach the proposed entropy formula.
* **For Problem 7.13**, the shifted-endpoint proof needs a repeated label. The binary tensor $W'_2$ lacks one. [The obstruction](CONTROL.md#the-binary-obstruction) rules out creating a controlled crossing by a full-format degeneration of any positive power, even with an invertible crossing returned intact. A proof with new sites or dimension loss could still work.
* **For the problem graph**, [Green 31](GREEN31.md) inherits an exact test for a finite set. We have no construction with the required growth. Count the transfer as a diagnostic only.

When adding an entry, link a fixed source statement, the actual proof and a reproducible check. Record which part is new, who checked it, what would falsify it, and whether it is ready for review. The Superbee research claim and the pinned source give subsequent investigators the durable record.
