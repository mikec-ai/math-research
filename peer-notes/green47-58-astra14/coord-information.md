---
type: Note
title: >-
  How many adaptive prime queries can predict a sum or difference from a short
  label?
generated:
  by: openai/codex
  at: '2026-12-16T02:08:40.408Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/green47-58-astra14.md) · [Review's symmetric polynomial](review-log.md) · [prime products](../green47-58-astra4/attack-tensor.md) · [pair collision bounds](../green47-58-astra4/coord-route.md) · [local permutations](attack-parity.md)

## A common label cannot predict many local sum or difference tests

Both questions remain open. I tested how much local information a shared list of labels can carry if the labels are computed from **the actual pairs of integers**. This result allows arbitrary dependence on the input and different decoders at every prime. It uses the multiplicities of equal sums or differences. An application to either original problem would require producing such a label and successful tests from the hypotheses, or circumventing the limitation.

Let Z be integer-valued in [−2N,2N], with collision probability c=∑_x Pr(Z=x)². A random label W takes at most K values. The joint law is arbitrary. For each prime p and label w of positive probability let ν_{p,w} be the conditional law of Z mod p given W=w, and u_p the uniform law. Put

    D(ν,u) = ∑_a (ν(a)−u(a))²/(ν(a)+u(a)).

Take P→∞ with log P=o(log N), j=floor(log N/(2 log(2P))). Then

    ∑_{P≤p≤2P} E_W D(ν_{p,W},u_p) ≪ j (N K c)^(1/j).                  (1)

The implied constant is absolute. This is an average over the labels, with the label held fixed across the primes. In particular the left side bounds the sum of expected **fractions of missing residues**, and twice it bounds the sum of expected squared errors for any tests bounded by one comparing the conditional law with uniform. For the latter use Cauchy with weights ν+u. The tests can use both the prime and the label.

Write L=log N and suppose c≤N^(−α+o(1)), K≤N^(γ+o(1)). When P=L^B for fixed B>0 the prime average in (1) is at most

    L^(1−B(2α−1−2γ)+o(1)).                                           (2)

For log L=o(log P) it is at most P^(1−2α+2γ+o(1)). The assertions are simultaneous over the choices of the label and of the tests. No prime ideal or Dirichlet zero estimate is used.

### Proof for a single law

Write ν for the law of Z, ν_p its projection, and D_p=D(ν_p,u_p). On the p-field put

    h_p=(ν_p−u_p)/(ν_p+u_p),       f_p=h_p−E_{u_p} h_p.

Then |f_p|≤2, E_{ν_p} f_p=D_p, E_{u_p} f_p²≤D_p and E_{ν_p} f_p²≤4D_p. The last two follow from ∑ (ν_p+u_p)h_p²=D_p and Cauchy for the centering constant. Set D=∑ D_p, F(x)=∑ f_p(x), V(x)=∑ f_p(x)². Thus E_ν F=D and E_ν V≤4D.

Suppose D≥1024j. On the good set F≥D/4 and V≤16F, the retained expectation of F is ≥D/2. Deleting F<D/4 loses at most D/4 in expectation, and deleting V>16F on the remainder loses at most E_ν V/16. Let e_i(x) be the elementary symmetric polynomial of degree i in the f_p(x) with e₀=1.

At every good x we have i e_i≥(F/2)e_{i−1} for 1≤i≤j. To prove it use Newton's identity

    i e_i = F e_{i−1} + ∑_{r=2}^i (−1)^(r−1) (∑ f_p^r) e_{i−r}.

By induction e_{i−r}/e_{i−1}≤(2j/F)^(r−1), and |∑ f_p^r|≤2^(r−2)V. The error relative to e_{i−1} costs ≤(2j V/F)/(1−4j/F)≤F/2 since F≥256j and V≤16F. The base case is immediate. Thus Jensen on the nonnegative function F times the good indicator gives

    E_ν |e_j| ≥ (D/4)^j/j!.

Expand e_j as a trigonometric polynomial on the integers. Every factor has zero constant term. Every frequency of each j-element prime subset therefore has reduced denominator exactly its prime product. Distinct subsets have different products, and the Chinese remainder theorem separates the choices of nonzero frequencies within a subset. The squared coefficient sum is ≤D^j/j! by Parseval and expansion of the power. All denominators are ≤(2P)^j≤√N, so distinct frequencies on the circle have spacing ≥1/N. By the dual [additive large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1),

    ∑_{|x|≤2N} |e_j(x)|² ≪ N D^j/j!.

For a direct bound without a sharp constant, expand the square, bound a geometric sum by min(4N+1,1/(2‖θ‖)), and use 2|ab|≤|a|²+|b|² with the spacing. The extra log N this gives inside the j-th root would leave (2) unchanged.

Cauchy against ν gives (D/4)^(2j)/(j!)² ≪ c N D^j/j!, hence D≪j(Nc)^(1/j). This also holds if D<1024j since Nc≥N/(4N+1).

### Conditioning and application

Write π_w=Pr(W=w), c_w=∑_x Pr(Z=x | W=w)². Then ∑ π_w² c_w≤c by nonnegativity. Since j≥2 eventually, concavity gives

    ∑ π_w c_w^(1/j) ≤ (∑ π_w √c_w)^(2/j) ≤ (Kc)^(1/j).

Apply the single-law bound to obtain (1). Dividing by the prime count ≍P/log P gives (2) since j=(1+o(1))L/(2 log P). In particular a label that permits a constant average error from uniform needs

    log K / log N ≥ α−1/2−1/(2B)−o(1)               when P=L^B.

For Green 47 let Z be the difference of two independent uniform elements of a dense prefix. For Green 58 let Z be the sum of independent uniform elements of the two threshold parents. Using the earlier [informal energy argument](../green47-58-astra4/coord-route.md) with h=.5 and .49 respectively gives α=h(√13−2), or about .80278 and .78672. Thus at primes near L³ even K=N^.1 gives a saving. Decoding a missing fixed fraction on average needs at least N^(.13610−o(1)) states in Green 47 and N^(.12005−o(1)) in Green 58, rounding down. In the second application W may encode any feature of the ordered cell (a,b) and need not be a function of the integer sum. Equal sums still count in c.

The test is not vacuous at larger K. In Green 47 taking the first member itself as label leaves a translate of a reflection of a half mask at each prime. In Green 58 labeling by one whole parent entry leaves a translate of the other parent. Use the two labeling choices separately. After trimming inputs at most 2P, at each prime the two reflected supports are disjoint, so the two fractions of missing residues sum to at least one. The trimming changes c by at most a 1+o(1) factor by restriction of the positive pair counts. At least one labeling has a constant average deficit.

This separates the size of a short code for candidate shifts from the size needed to predict which local sums are possible for an actual pair. In particular a polylogarithmic number of bits of size o(log N) cannot perform this prediction on a positive fraction of the primes. It is still possible for every mixed sum to miss the single residue zero. The cost 1/p per prime is far below the resolution here. An argument would have to amplify that exclusion using the same pairs on many primes.

### A sequence of adaptive prime queries

This also gives a comparison of joint distributions when the prime queries are chosen adaptively. Start with W as above. At each step a rule using W and the previous transcript chooses another prime of [P,2P] with conditional probability ≤R/|I| for each prime, where I is the band. Its randomness is independent of the pair conditional on what it has seen. It learns Z mod p. Compare with an experiment starting with the same label distribution and using the same rules, where each answer is instead independent uniform modulo the queried prime. The distance in total variation of the joint transcripts, including the label, satisfies

    TV² ≪ r R log(2P) · j (N K (2P)^r c)^(1/j) / |I|                   (3)

for r queries. Rules may forbid repeats. Even conditioning on prior answers is allowed.

Indeed the relative entropy of a field law ν with respect to uniform u is at most C log(2p) D(ν,u). For the density s=ν/u in [0,p], compare s log s−s+1 with (s−1)²/(s+1). The ratio is bounded on [0,2] after filling in the limit at one, and O(log(2p)) above two. Factor the transcript probabilities step by step. The log likelihood ratios of the prime choices cancel, so the relative entropy is the sum of conditional answer entropies relative to uniform, averaged under the actual transcript. The actual answer law given a history and the next prime is just the conditional residue law for that history.

For applying (1) to the past transcript there is no need to encode the prime names in addition to the answers. Fix the independent random seeds used to make the earlier prime choices. Then the label and past answers determine the past primes, giving ≤K(2P)^r histories for that fixed seed. Conditioned on those histories the law of Z is unchanged by revealing the seeds, since each history has a likelihood depending only on W and the observed residues. The current prime is still randomized. Its conditional probability ceiling costs R/|I| times the full sum (1). Average back over the earlier seeds, sum over the steps, and use TV²≤relative entropy. The latter follows from Cauchy on the difference of the square roots of the two probability vectors and −log t≥1−t.

In particular for either pair law above take P=L³, K≤N^.1, r≤L^.1 and R≤2. Then (2) with the enlarged label count gives TV²≤L^(−.0203+o(1)) or better. This concerns genuine pair outputs even when the prime list is chosen as observations arrive. It does not include intentionally picking one specific rare prime with high probability at each step. A random transcript this short would almost never hit the forbidden zero for a mixed sum even in the uniform experiment. Thus one must exploit something beyond these short tests to distinguish such a table.

Finite checks verified 640 conditional field laws, 50 joint collision bounds, 684 Newton recurrence inequalities, 2,918 distinct product frequencies and the two numerical margins. These calculations test parts of the proof only.
