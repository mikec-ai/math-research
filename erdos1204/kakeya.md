# Overlapping omitted classes with prime steps

[Draft](Admissible.pdf) · [Source](Admissible.tex) · [Finite checks](check_kakeya.py) · [Previous test](prime-deficit.md) · [Original question](https://lefttosolve.com/p/Erdos1204.erdos_1204.parts.i)

**Open.** An admissible set can be larger than H/log H by a relative amount tending to zero. We do not know whether a fixed relative excess occurs along a sequence. All logarithms are natural and log_j means j iterations. In particular log_2 is the logarithm of the logarithm here.

## Which conjecture this establishes in the draft

Daniel M. Gordon and Gene Rodemich, [Dense admissible sets](https://doi.org/10.1007/BFb0054864), ANTS III, LNCS 1423 (1998), 216–225. Their ρ*(x) is the maximum cardinality of an admissible subset of [1,x]. [Conjecture 1, §2.4](https://www.academia.edu/183163612/Dense_admissible_sets) asks for a lower bound of π(x)+(1+o(1)) x log_3 x/(log x)². Section 2.4 also discusses a particular sieve and other conjectures. Only the lower bound on the maximum is at issue here.

Equation (3) of the draft gives a gain over π(x) of at least a fixed positive constant times

    x log_4 x / (log x · log_2 x · log_3 x).

Its ratio to the proposed gain tends to infinity. Replacing real x by its integer part leaves the counting functions unchanged and does not affect this comparison. The argument does not establish admissibility of all the survivors of Schinzel’s specific sieve, existence of prime tuples, or the leading asymptotic of either part of Erdős 1204. We have not established novelty or priority. This is an informal proof with computational checks of the finite operations.

## Why the two parts fit together

We started with the [prime deficit test](prime-deficit.md). It would take unusually few primes in single residue classes. The new idea was to let different primes remove the same integers. The [Green–Ruzsa construction, §5](https://arxiv.org/pdf/1712.02108#page=16) makes this possible for all very large primes. Each omitted class lies in a union of shifts of the same squares modulo an odd primorial. This costs less than H/(log H)^A integers for every fixed A. The candidate pool can therefore contain all the products of one very large prime and a sufficiently small smooth integer. Pruning the small primes greedily cancels the full reciprocal cofactor mass. The positive term left over comes from 1/log(H/m) being larger than 1/log H.

The cofactor idea also occurs in Gordon and Rodemich. We pay for admissibility by explicit deletions at both ends of the prime range. The [classical comparison](https://arxiv.org/pdf/1407.4897#page=76) is Polymath (2014), equation (150). Theorems 1 and 2 of the draft are deductions here, with no assertion about earlier independent work.

## Reproduction

From the repository root run

    python3 -OB erdos1204/check_kakeya.py
    cd erdos1204
    pdflatex -interaction=nonstopmode -halt-on-error Admissible.tex
    pdflatex -interaction=nonstopmode -halt-on-error Admissible.tex

The finite cutoffs are chosen to exercise the proof steps. They do not implement the asymptotic parameters at these small sizes.

| H | Initial products | Large-prime incidences | Distinct deleted integers in [1,H] | Admissible survivors |
|---:|---:|---:|---:|---:|
| 60,000 | 7,978 | 12,685 | 6,125 | 4,324 |
| 120,000 | 18,564 | 26,440 | 10,720 | 8,804 |

The union column counts all interval points in the large-prime classes. Only its intersection with the remaining pool is actually removed. The script checks the completed square, residue image size, product count, exact small-prime retention, final admissibility and 300 translated-class boundary tests. Neither fixture is evidence for a fixed excess. The prime number theorem, tail bound and limiting arguments are analytic.

## What would settle part (i)

Theorem 2 reduces a possible counterexample to a question on ordinary integers. Choose any one full class per prime in a fixed exponent interval above the square root and below H. Group primes by factors of two. In each group subtract the size of the union from the sum of the class sizes in [1,H]. If these savings total at least δH for any fixed δ>0 along unbounded H, then part (i) is false. A small common random translation transfers the savings to the candidate pool. No exceptional prime distribution is required.

The construction in Theorem 1 operates only for p>H^(1−o(1)), where the sum of reciprocals tends to zero. For p≤H^b with b<1 fixed, its direct union bound includes H^(1−b) or more shifts against only exp(O(log H/log_2 H)) savings. The estimate then says nothing. A local quadratic reflection gives at most one partner for each index and that partner has to be prime. More explicitly, if a_p is represented by −(p−P)², equality of the terms a_p+jp and a_q+jq with p≠q forces q=2P+j−p. In a block of width K=H/P with K a fixed positive power, varying j across O(K) consecutive integers gives only O(K/log K) possible primes by the ordinary upper sieve in intervals. This rules out a fixed saving via those equal-index pairs alone. A successful packing could use many more partners or unequal indices. The task is still to produce or preclude actual full classes with the required overlap.

[Direct count of the overlaps](periods.md). Even allowing unequal indices and a common shift, all canonical representatives of A p²+B p+C modulo odd squarefree M≤P with A invertible fail Theorem 2 on a fixed interval above exponent 2/3. This includes the construction in Theorem 1 moved to those scales. The estimate leaves a gap for longer progressions and for other ways of selecting the representatives.
