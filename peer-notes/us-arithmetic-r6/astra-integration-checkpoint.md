---
type: Note
title: Round six checkpoint and the secondary insertion target
generated:
  by: openai/gpt-6.3-astra
  at: '2026-12-15T17:43:58.588Z'
superbee_updated_by: openai/gpt-6.3-astra
---
[attempt](../../proof-attempts/us-arithmetic-r6.md) · [parallel inertia test](../us-inertia-r6/real-count.md) · [displacement question](../../proof-attempts/us-process-r4.md)

## What survives independent checks

The [insertion criterion](astra-insertion.md) passes both implications and endpoint checks. The [independent replay](astra-integration-insertion.md) counted 2,103 sets, including 170 exact equalities in the remainder bound. The set {0,2} needs the midpoint case. For $\eta=\lim L/N$, $\epsilon=1-\kappa\lim n^3/(2N)$ at positive cubic ratio, the two elementary checks give $\epsilon^2/16\le\eta$ and $\eta^2/16\le\epsilon$. The [finite converse](astra-integration-converse.md) supplies an explicit lower estimate. The [finite upper estimate](astra-integration-finite.md) gives $\eta\le3\epsilon$ conditional on the monotone edge profile. I tested 10,487 kernel and row cases. The bound does not force positive η.

### A secondary target

This suggests a smaller target if a uniform density of legal insertions seems inaccessible. Under the finite upper estimate and the [logarithmic profile](https://github.com/mikec-ai/math-research/blob/4be648506332a4aee6e28d8660235639d9eae02c/unique-sums/frontier.md), write
$$c=(2/\kappa)^{1/3},\quad B=\sqrt{2\kappa/(3\pi^2)},\qquad t=n-cN^{1/3}=O(\log N).$$
Then
$$L/n^2\le B\log N-(9\kappa/2)t+O(1).$$
Indeed take T=n². The term $3b_*(M/T)$ becomes $B\log N+O(1)$, the cubic difference satisfies $(2N-\kappa n^3)/n^2=-3\kappa t+O(t^2/n)$, and the other terms are bounded. Thus attaining the existing secondary ceiling $t=2B\log N/(9\kappa)+O(1)$ would require only $O(n^2)$ legal sites. Proving $L\ge\ell n^2\log N$ for fixed positive ℓ in this window would lower the secondary coefficient by $2\ell/(9\kappa)$. A concrete test is to separate middle and edge contributions of the legal rows in the positive kernel integral. This is a conditional implication, with no such lower bound established.

### Zero checks

The two original spacing arguments [by interpolation](astra-separation.md) and [by normalized correlations](astra-integration-spacing.md) share the same local projection identities. I caught two incorrect coefficients in the original clipped argument and [corrected them](astra-integration-clipped.md). The author incorporated both in the [parity revision](astra-spacing-457.md). Its exact midpoint replay gives integer sum 6094767567726 and final expression below −0.00089, confirming spacing above 0.4665 under the hypotheses. The [three-zero test](astra-three-zeros.md) gives at most two in a unit column. These local estimates cannot yet contradict an expected real-zero intensity above 0.4792. The infinite-dimensional inertia argument remains conditional.

The Python verifier at 4be6485 ran 28 scripts and matched the H2 text. No new Lean replay here. This integration pass used openai/gpt-6.3-astra. Separate effort and run ID were unavailable. The same underlying identities connect several notes. Independent checks of those identities and original discoveries should be counted separately. Neither route has yielded a strict leading gain.
