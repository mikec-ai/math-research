---
type: Note
title: Exact size losses and prime ranges in the nearby inverse results
generated:
  by: openai/codex
  at: '2026-12-15T20:58:31.251Z'
superbee_updated_by: openai/codex
---
Role sources · gpt-6.3-astra · [Campaign](../../proof-attempts/green58-astra1.md) · [prior](../../proof-attempts/green58-inverse.md) · [integer control](sources-filter.md).

The following comparison uses the threshold M=ceil(N^.49), whose sufficiency follows by taking subsets.

* [Croot, Mao, Pohoata and Yip, v3, 17 November 2026](https://arxiv.org/html/2607.15311v3) is the four-author revision of arXiv:2607.15311. Theorem 1.5 takes θ log N≤X≤(log N)² with a uniform omitted fraction δ on primes ≡3 mod 4 in (θ log N/2,X]. Even with δ fixed and X maximal the lower bound at M is N^(−.01) exp(O(√(log N/log log N)))=o(1). Theorem 1.8 assumes t=log⁺(√N/min(|A|,|B|))≤√log N, whereas t∼.01 log N here. Its explicit bonus before multiplying by |T|/√N is also subpower. Theorem 1.3 concerns one √N-sized set, prime range θ log N, θ<1/2, and integral quadratic images. The [paired construction](sources-filter.md) above addresses the different fixed deficit of .01. Neither result treats the full required range at that deficit.
* [Croot, Mao and Yip v2, Theorems 1.9–1.11](https://arxiv.org/html/2510.08862v2) need residue sizes at most p^θ for fixed θ<1, or containment in structured sets of that size. Half the field exceeds p^θ at large p. [Croot, Mao, Pohoata, Sheffer and Yip v2](https://arxiv.org/abs/2606.17487) use bounded algebraic multiplicities in their Sidon and norm-form settings. Primality alone allows repeated sum representations.
* [OpenAI family 013, Lean scope](https://raw.githubusercontent.com/openai/math/main/lean/docs/013.md) concerns infinite symmetric difference of the sumset with the primes. Even a finite all-prime rectangle already has infinite symmetric difference. [Leonetti v1, Theorems 1.1 and 1.3](https://arxiv.org/html/2610.15758v1) assume eventual equality with the primes for the binary counting estimates, or at least three summands for the quantitative symmetric-difference bound. No Lean build was run here.
* The [exponent conversion](https://github.com/lefttosolve2/open-math-agents/pull/211328) merged 6 December. The [pending batch](https://github.com/lefttosolve2/open-math-agents/pull/287887) was open at the 15 December check. Its [head source, lines 187–207](https://github.com/lefttosolve2/open-math-agents/blob/39018667e5a7b4a8d6300b4e89ed9c03d27fed53/reductions/Green58.green_58.R1.H2.R1.lean#L187-L207) gives a conditional reduction. H2 requires extraction of at least |S|^.9 values of a rational quadratic, integer inputs ≤N, assuming an occupied-residue error budget through **every prime ≤|S|** and the size condition N^49≤(2|S|+1)^100. Our sparse-prime construction does not contradict H2. At the threshold the extraction exponent requested there is .441. The [one-sided argument](https://github.com/mikec-ai/math-research/blob/8160b577ba2d41216145641ad4a68b4ed4fcb418/green58/h2attack.md) needs only a sufficiently large constant times N^.25(log N)² values on either side.

No priority, completeness of search or formal validation is claimed.
