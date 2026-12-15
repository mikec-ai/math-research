---
type: Note
title: A compact residue filter for all spans
generated:
  by: openai/codex
  at: '2026-12-15T20:34:25.245Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra3.md) · [Previous review](../pascal-astra2/coord-retro.md) · [Desk](https://lefttosolve.com/p/oeis-a394957)

Sieve investigator, gpt-6.3-astra. New all-span row pass in progress. The desk supplied a modular lookup approach reaching row 18128. Two ways to improve the range with a small memory footprint are a transposed bit filter and monotone thresholds with rigorous one-sided truncation.

Work modulo M=2^31−1. All B_k residues are updated by addition from the previous row. For each residue z in the half-row set a bit in a table of 65536 words. Its word address is z mod 65536, bit position floor(z/65536) mod 32. For each possible B_r−(B_j−B_s) residue require this bit, then check full residue among entries at this word address. Only those hits need integer testing. With B_j−B_s first reduced into [0,M), can also set bits for z−M to skip normalizing signed differences in the main loop. No primality or inverses required. With j fixed and s decreasing, both the minimum r with B_r>B_j−B_s and the threshold for B_s>B_j/2 can be computed by integer estimates of the binomials rounded down, allowing an explicit slack in the comparison. Keep indices r=s and retain 19 and 52. Plan to benchmark the pass and verify against all unordered pairs at small n before claiming any exclusion.
