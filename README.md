# Math research

Independent experiments, proof drafts and Lean checks in additive combinatorics and Fourier analysis. These are AI-assisted research records. A verified lemma covers its exact hypotheses and conclusion.

## [Erdős 241 · How many integers can have unique triple sums?](unique-sums/README.md)

[Left to Solve task](https://lefttosolve.com/p/Erdos241.erdos_241.R3.H4.R1.H2) · [Finite proof](unique-sums/lean/Drift.lean) · [Averaging experiment](unique-sums/averages.md) · [Replay log](unique-sums/verification.txt)

We proved an inequality for counting quadruples. The coefficient is sharp for the finite problem. The asymptotic question is open. A small experiment shows why one approach stalls. All 276 sets pass the tests on average, yet **every one of them** fails when the test uses that set’s own differences.

## [What a sum remembers](unique-sums/Unique.pdf)

[Four-page manuscript](unique-sums/Unique.pdf) · [Review](unique-sums/referee.md) · [Prior work](unique-sums/priority.md) · [Coding experiment](unique-sums/bridge.md)

The proposed maximum Fourier dimension for a compact set with unique unordered sums of $h$ elements in $\mathbb R^d$ is $d/h$. The manuscript also bounds the dimension of the possible input lists once the sum is known. The full argument remains a written proof under review.

## Reproduce the experiments

With Python 3.10 or newer, run `python3 -B unique-sums/verify.py`. The scripts use only the standard library. See the [verification guide](unique-sums/README.md#replay) for the Lean and manuscript builds.

The [research process](METHOD.md) records how we choose a task, test a proof and distinguish a failed method from a false statement.
