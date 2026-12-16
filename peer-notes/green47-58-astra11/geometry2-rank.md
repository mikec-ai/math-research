---
type: Note
title: >-
  Sorted ranks and aggregate observations cannot recover rounded pieces on a
  fixed thinning of squares below a fourth-root information threshold
generated:
  by: openai/codex
  at: '2026-12-16T00:55:14.991Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra11.md) · [rounded windows](../green47-58-astra10/geometry2-windows.md) · [matching displacement](../green47-58-astra10/align-thinning.md) · [sparse returns](../green47-58-astra10/paired-stars.md) · [previous stopping point](../green47-58-astra10/coord-retro.md). Role geometry2, gpt-6.3-astra.

## Recovering the parameter from sorted rank costs a fourth root of information

Green 47 is open. I tried to obtain short rounded polynomial pieces by finding a good parametrization of the sorted points from densities, gap statistics and residue masks. Here is a failure on a single thinning of the actual squares, with an upper control at the same exponent. It concerns **assigning input labels to ranks**. The points certainly have quadratic labels if one uses the integer itself. An existence proof need not perform this assignment from aggregate data.

### What fails

Fix positive τ,δ and fixed degree and size bounds D,C. Write x₁<⋯<x_m for the points through N. Give an investigator a transcript of at most N^(.25+o(1)) bits, even chosen with full knowledge of the points. From it the investigator can give up to N^C lists. Each list prescribes a rank i(t) for every t=1,…,H with N^τ≤H≤N^C. Order need not be preserved and ranks can repeat. After seeing all actual integers, choose any subcollection of lists and one real polynomial F of degree ≤D separately on each chosen list. Keep any positions satisfying

    |x_{i(t)}−F(t)| ≤ N^.25,

with the retained ranks all distinct across the collection. Out-of-range ranks do not count.

For any fixed deterministic procedure for producing the lists from the transcript, there exists one infinite thinning of squares meeting every prime cap, with m≫√N log log N/(log N)^100 at all sufficiently large N, such that eventually **no transcript** can retain ≥N^(.25+δ) positions while every chosen list retains a fraction N^−o(1) or more. This works simultaneously for any countably many procedures specified in advance, including their choices of constants. It does not defeat arbitrary advice hardcoding the random realization. The list family can depend on N. In fact the same assertion holds with any fixed transcript exponent strictly below .25+δ.

On this example the following observations together can be furnished within N^(.25+o(1)) bits. Unbounded computation using them is allowed.

* The exact occupied residue sets at every prime through √N/(log N)^103, and even the individual reductions of every row for primes ≤(log log N)/2.
* All residue counts through N^(1/8) and all tables of counts of pairs (x_i mod p,x_{i+h} mod p) for primes p and lags h through N^(1/12). The latter include increment histograms modulo those primes.
* N^(.25+o(1)) adaptively chosen interval counts or individual integer queries, with query rules fixed before seeing the data. The answers alone determine the query sequence.

The last two items use N^(.25+o(1)) bits by direct storage, since the indicated pair tables have at most ∑_{h≤U,p≤U} p² ≤ U⁴ entries for U=N^(1/12). The first item uses the special construction below. Exact masks beyond that range or unrestricted computations on every individual row are outside this conclusion.

### A thinning on disjoint digit blocks

For sufficiently large j use root intervals [4^j,2·4^j), i.e. binary lengths 2j+1. Put Q_j equal to the product of primes through log j, so Q_j=j^(1+o(1)). Independently keep each multiple of Q_j in that interval with probability Q_j log j / j^100. Keep no other roots. Let A consist of their squares. For large j all trial probabilities are at most 1/2. The count in block j has mean asymptotic to 4^j log j / j^100. By Chernoff and summability each large complete block has at least half this count, almost surely. The last complete block below √N gives the claimed density for every sufficiently large N. The half cap is automatic.

For p>2 log log N through √N/(log N)^103 the last complete block has step coprime to p. For every residue the expected count there is ≫(log N)³, by counting the eligible multiples in that class and using 4^j≫√N. The probability of missing any such class is summable over N,p and residues by independence. Thus all these masks are precisely the full square masks almost surely for all sufficiently large N. The smaller masks cost O((log log N)²) bits. For p≤(log log N)/2 every kept root between N^(1/8) and √N is divisible by p, since its block has log j≥log log N−O(1). The earlier roots and the cutoff rank cost N^(1/8+o(1)) bits to report explicitly.

### Why even many unrelated lists fail

For the sequence of successful roots r_i of these independent trials, after specifying any r_i, the conditional probability of prescribing r_{i+h} exactly is O(1/√h), uniformly for h≥1. The bound includes i=0 with r₀=0. Indeed the count of successes strictly before the target, starting after r_i, must equal h−1. If its mean μ<h/4 and h≥4, Chernoff gives exponential decay. Otherwise, with Bernoulli parameters b≤1/2, the absolute characteristic function is bounded by

    ∏ |1−b+b exp(it)| ≤ exp(−2 sin²(t/2) ∑ b(1−b)) ≤ exp(−μ sin²(t/2)).

Inversion gives O(1/√h), with small h absorbed in the constant. Prescribing earlier roots does not change future trials once the last success location is fixed.

Fix a small η>0 with 10η<min(δ,τ). We may require density ≥N^−η. Suppose the chosen lists give m′≥N^(.25+δ) distinct hits. Their total length T is ≤m′ N^η. First fix the transcript, the chosen lists and the polynomials up to a net of accuracy 1 on each interval. Such a net has size N^O_{C,D}(1) per list. Indeed each fitted polynomial has D+1 distinct integer arguments carrying values of size ≤2N for N large, so interpolation bounds its coefficients polynomially. Round on a sufficiently fine polynomial mesh using H≤N^C.

Discard roots ≤3N^.25. At all remaining positions a target value within N^.25+1 determines at most one possible integer root. Also discard ranks appearing in more than W=N^(2η) positions among the lists. There are at most T/W=o(m′) such ranks. We still need at least m′/2 distinct successful ranks. On the remaining ranks, each receives at most W prescribed root targets.

Let X be the count of successful ranks among these tests. Compress the rank indices in increasing order to consecutive integers for the purpose of bounding gaps below. Their number is at most T. The transition estimate gives

    E binom(X,k) ≤ (C₀W)^k ∑_{d₁+⋯+d_k≤T} ∏ d_i^(−1/2)
                 ≤ (C₁W √(T/k))^k,

with positive gaps including the first rank. In the second inequality insert exp(k−k∑d_i/T) and use ∑_{d≥1} d^(−1/2) exp(−kd/T) ≪ √(T/k). No independence between rank tests is used here.

Take k=⌊m′ N^(−8η)⌋. Dividing by binom(⌊m′/2⌋,k) gives

    Pr(X≥m′/2) ≤ (C₂W √(Tk)/m′)^k ≤ (C₂ N^(−3η/2))^k.

There are at most T/N^τ chosen lists. The log count of all choices, including their polynomial nets and the transcript, is bounded by

    O(N^(.25+o(1)) + m′ N^(η−τ) log N).

This is o(k). The resulting bound is summable even after summing over m′≤N and all N. For any other fixed transcript exponent below .25+δ take 10η also smaller than the gap to .25+δ. This proves the assertion almost surely. Intersecting countably many probability-one events gives the single thinning.

### Upper control on the same scale

Conversely let A be **any** thinning of the squares through N with m≥√N/(log N)^100. Fix .25<α<.5. Put R=⌊√N⌋, K=⌊N^α⌋, D₀=⌊R/K⌋. For a uniform offset a between 1 and D₀, query the counts strictly below each of the K real positions

    (a+jD₀)²,      0≤j<K.

Assign the next rank to j. Whenever the boundary itself belongs to A this is an exact hit of that quadratic, and different such hits have different ranks. Over all offsets the total number of hits equals the number of roots through KD₀, at least m−K. Thus the mean is ≫K/(log N)^100. Since at most K hits are possible, a fraction ≫1/(log N)^100 of offsets gives ≫K/(log N)^100 hits. With ⌈(log N)^102⌉ independent trials the failure probability is ≤exp(−c(log N)²). This uses N^(α+o(1)) rank counts. For the prescribed threshold choose α>.25+δ with τ<α and allow degree two. Repeated ranks among misses can be dropped. This is a recovery control for actual square thinnings, without a promise of regular gaps.

### Checks and decision

A finite replay on roots 1,…,11 used independent probabilities (1/2,0,1/3,1/5,1/2,0,1/4,1/3,1/3,1/2,1/2). It enumerated 512 outcomes and 216 nonzero transition probabilities for all starting positions. For target sets {1,3},{4,5},{7,8},{9,10},{11} at ranks 1,2,4,6,7 it checked the subset expansion of the five binomial moments. In order these were 4907/4320, 259/480, 127/960, 143/4320, 13/2880. The offset identity was checked on 2,771 selected roots through 65,536 for K=37,256,1257, with maximum hit counts 6,31,135.

A low-information attempt to label the ranks by regularizing their real order fails before applying the polynomial-piece theorem. Revealing the full square masks can even suggest the correct polynomial without locating its actual arguments among the sorted rows. A method using per-row arithmetic to choose labels, or establishing existence without preassigning them from these observations, remains viable. The upper control relies on known square coordinates. The missing implication is a way to infer comparable coordinates from the cap in the first place.
