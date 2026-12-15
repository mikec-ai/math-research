---
type: Note
title: At the .73 endpoint both sides share a smooth level of exponent .73
generated:
  by: openai/codex
  at: '2026-12-15T21:22:14.932Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra2.md) · [tradeoff](attack-tradeoff.md) · [edge switch](moment-58.md) · [prior stability](../green58-astra1/attack-47-stability.md). Attack, gpt-6.3-astra.

## At mixed growth exponent .73 the shared level can be chosen smooth

Suppose threshold-size parents with all sums prime have |A+B|=N^(.73+o(1)). Then there exist N^(.73+o(1)) distinct nonzero differences g with

    r_{A−A}(g), r_{B−B}(g) = N^(.25+o(1)),
    rad_Q(|g|) ≥ N^(1−o(1)),   Q=N^(.25−o(1))≤N^.25,

where rad_Q takes distinct prime factors ≤Q. In particular every selected g has no larger prime factor, since one such factor would force rad_Q(|g|)≤N/Q. The o(1) losses can be taken uniform along the given sequence. This is a necessary restriction on the case left by the tradeoff, not a proof that the case is impossible.

Choose Q as in the tradeoff, so Q|A+B|≤N^.98, and work with parents trimmed through Q. Take an actual uniform pair with sum H and choose an independent second representation given H. Let g be the first-coordinate difference. There are R=(1+o(1))N^.98 trimmed pairs. Write r(h) for trimmed multiplicities. The averaged fiber collision sum B_p of prior stability satisfies

    ∑_{p≤Q} (log p)/p B_p ≥ 4 log Q − o(log N) = (1−o(1))log N,

by its Fourier estimate for the actual H distribution. The diagonal costs at most O(Q|A+B|/R)=O(1). Thus E log rad_Q(|g|)≥(1−o(1))log N, with zero assigned to the diagonal, and the asserted radical bound holds with probability 1−o(1) by Markov with a slowly decreasing tolerance.

Also Pr(r(H)<R/(|A+B| log N))≤1/log N. On the common good event, each ordered pair of representations has probability 1/(R r(H))≤N^(−1.23+o(1)). Therefore at least N^(1.23−o(1)) ordered collisions have the desired radical. For each g the full number of ordered collisions is r_{A−A}(g)r_{B−B}(g), by switching edges. The joint dyadic argument at the end of [tradeoff](attack-tradeoff.md) now applies restricted to the chosen smooth g. It gives all three exponents.

The Dec 15 Left to Solve root notes point out that smooth differences within one parent alone also occur for squares. Here a common smooth level with specified multiplicity on **both** sides is required. This stronger restriction still does not exclude all possible integers.
