# Why the full sieve extremizers must break reflection symmetry

[Granville, *Sieving intervals and Siegel zeros*, Corollary 3, p. 5](https://arxiv.org/pdf/2010.01211#page=5) proves that **if there are infinitely many Siegel zeros** then there are arbitrarily large H with an admissible subset X of H consecutive integers satisfying

    |X| = (2+o(1)) H/log H.

The [proof, p. 10](https://arxiv.org/pdf/2010.01211#page=10) starts with survivors of a shifted sieve through H^(1−ε), removes a least populated class at each remaining prime through H, then lets ε tend to zero. This confirms the source underlying [Left to Solve, board note 102820](https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i.R1.H1). A choice of one omitted class for each prime through |X| gives a common shift by CRT making all translates coprime to the corresponding primorial. Thus the conditional examples would refute the constant-one bound. **Source correction, 15 December 2026.** The route is now ruled out. [Banks, October 2026](https://arxiv.org/abs/2610.15483) gives a uniform positive lower bound on (1−β)log q for real zeros of primitive quadratic characters, following the OpenAI argument. See also [the November follow-up](https://arxiv.org/abs/2611.40179). This eliminates the hypothesis used for the construction. It gives no converse from large admissible sets to exceptional zeros.

## Unconditional consequences at the constant two

Suppose X is any sequence attaining the displayed size. Let F consist of primes p≤√H missing at least two classes of X. Then

    ∑_{p∈F} 1/p = o(1).

Indeed the extra-class budget (2) in [the multiple-shifts argument](../green58/primes58.md) has right side o(1) for c=2. Through H^(1/2−η) the weights are bounded below by η for every fixed 0<η<1/2 and t_p≥1/p on F. The remaining reciprocal mass is at most −log(1−2η)+o(1) by Mertens. Let η decrease to zero. In particular each fixed prime eventually has exactly one missing class. Two distinct simultaneous shifts avoiding divisibility through √H/log H must differ by more than exp(H^(1/2−η)) for every fixed η in this range, by the same note.

**There exists an absolute γ>0 such that every sufficiently large reflection-symmetric admissible set in H consecutive integers has size ≤(2−γ)H/log H.** Otherwise the usual constant-two upper bound gives a sequence attaining two. All elements have the same parity, so its reflection center is integral. Translate that center to zero, and let B be the positive half in [1,Y] with Y=⌊H/2⌋. Then |B|∼2Y/log Y. Whenever an odd prime p≤√Y divides a member of B, zero is occupied and any missing class has a distinct missing opposite, so p belongs to F. Thus

    ∑_{p≤√Y dividing some member of B} (log p)/p = o(log Y),

including a harmless bounded term at two. The [small-factor bound](symmetric.md) forces |B|≤(1+o(1))Y/log Y, a contradiction.

Consequently any sequence attaining two, if one exists, obeys

    max_{t∈ℤ} |X ∩ (t−X)| ≤ (2−γ) H/log H.

Each intersection is itself symmetric and admissible. This rules out obtaining a constant-two symmetric example by a negligible deletion. It leaves the sharp constant one for symmetric sets open. The [explicit argument](gap.md) gives the stronger asymptotic coefficient 1.90.
