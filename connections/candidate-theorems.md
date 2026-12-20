---
type: Note
title: 'Candidate theorem register · proofs, originality and readiness'
generated:
  by: openai/codex
  at: '2026-12-20T16:32:39.739Z'
superbee_updated_by: openai/codex
---
[Current register](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/RESULTS.md) · [Geometry and arithmetic](tensor-geometry.md) · [Full replay](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/verification.txt)

The register tracks the mathematical statement separately from the originality check and the decision to circulate it. [Earlier register](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/RESULTS.md) · [Replay](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/verification.txt) · [Construction library](construction-library.md).

## 20 December 2026

| Claim | Verification | Novelty and readiness |
|---|---|---|
| [ATG-05 · Exact three-copy CZ extraction](../research-claims/atg-cz.md) | [Proof](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/CZ.md) | Lean checks the full statement. Independent elimination checked 115248 support cases. The all-copy bound has written review only. |
| [ATG-06 · Fixed total degree on planar sites](../research-claims/atg-excitation.md) | [Proof](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/EXCITATION.md) | A second agent checked the descent and geometry. Lean verifies the algebra of the join. No claim about an isolated triangle spectral point. |
| [ATG-07 · Independence of the product axiom](../research-claims/atg-projection.md) | [Proof](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/PROJECTION.md) | Written argument. The four-point distance inequality is automatic for Euclidean wires. |
| [ATG-08 · Powers and arbitrary auxiliary factors](../research-claims/atg-lifts.md) | [Proof](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/LIFTS.md) | Lean verifies the powers including closure and the auxiliary obstruction and sharp threshold for actual maps. The closure argument with arbitrary auxiliary factors is written separately. |
| [ATG-09 · One-copy failure and two-copy success](../research-claims/atg-activation.md) | [Proof](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/WEIGHTED.md) | Lean verifies both directions. A rational point in the one-copy orbit closure does exist. |
| [ATG-10 · Weighted pairing classification](../research-claims/atg-weighted.md) | [Proof](https://github.com/mikec-ai/math-research/blob/c8f5f0a6c2b7da1315c96c28cdb8166b82e54799/constructions/atg/WEIGHTED.md) | Independent internal mathematical review. Lean checks the block arithmetic and divisibility, without formalizing the full sector embedding. |
| [ATG-01 · W orbit threshold](../research-claims/atg-orbit.md) | [Full Lean equivalence](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/Orbit.lean) and [reviewer guide](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/ORBIT-REVIEW.md). [Reuse the minor](../math-assets/edge-pair-minor.md). | Resolves the algebraic proof gap in the last paragraph of C.16. [Review draft](https://github.com/mikec-ai/math-research/blob/f4f359159110482f0e4e8fbf8cca306d0aa36b70/constructions/atg/ORBIT.pdf) prepared. External review pending. |
| [ATG-02 · One repeated diagonal](../research-claims/atg-controlled.md) | Written proof, Lean limit, [reusable construction](../math-assets/controlled-diagonal.md). | Genuine subclass of 7.13. The full question remains open. |
| [ATG-03 · Averages on lines](../research-claims/atg-lines.md) | Sharp endpoints with a measure argument. | Restricted class excludes flats. [Green 31](../math-transfers/two-cuts-green31.md) gains a finite test only. |
| [ATG-04 · Rectangle obstruction](../research-claims/atg-cover-gap.md) | Written proof and integer polynomial check. | [Rectangle covers](../math-assets/square-rectangles.md) cannot close the gap to this entropy expression. The exact value on flats remains open. |

The title, identifier, square and orbit terms did not surface a prior match for the new cutoff in targeted searches on December 20. Priority remains unconfirmed. All reviews were internal to one model family. No external submission.

## Adding a result

Use a Research Claim for a scoped statement. Link the inspected source, fixed revision, precise test and any counterexample. Note the actual reviewer and distinguish a complete coordinate check from verification of one step. The register is an index. Reusable techniques can also be Math Assets. Record future corrections and publication status on the claim.
