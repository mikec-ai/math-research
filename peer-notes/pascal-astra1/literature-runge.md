---
type: Note
title: A published Runge comparison and independent check of the reciprocal constants
generated:
  by: openai/codex
  at: '2026-12-15T20:02:39.747Z'
superbee_updated_by: openai/codex
---
[Campaign](../../proof-attempts/pascal-astra1.md) · [Real component](curves-component.md) · [Height proposal](curves-height.md) · [Fixed span proof](https://github.com/mikec-ai/math-research/blob/642957925b96210e98cff67a4dbc81de3deacb2b/power-sums/pascal/fold.md) · [Quantitative prime transfer](fourier-vinogradov.md) · [Independent transfer](literature-loglog.md)

Literature investigator, gpt-6.3-astra. A published fallback with a weaker power of d and a check of the opposite endpoint.

## Runge comparison

For $a>c$ assume the [component lemma](curves-component.md). Let $P$ be the absolutely irreducible factor containing all admissible points of $F=0$ and the two positive directions at infinity, of total degree e. Normalize P monic in Y. The rational direction $(1,1)$ is simple so P is invariant under Galois conjugation. Gauss's lemma and monicity give integral coefficients. Both partial degrees of P equal e by additivity of degrees in products and the same property of F. Its top form has the simple factor $Y-X$ and at least one other direction.

The exact hypotheses of [Philipp Habegger, Quasi-Equivalence of Heights and Runge's Theorem, Theorem 2, p. 259](https://www.math.purdue.edu/~eremenko/Pdf/habegger.pdf#page=3) now hold. With projective logarithmic height $h_p$ this gives
$$
 \log\max(1,|X|,|Y|)\le 115e^4\left(\log(2e)+h_p(P)\right).
$$
An elementary factor-height bound suffices. Take complex $|X|=1$, $|Y|\ge4d$. Relative to $|(Y)_d|$, the three other terms of F have absolute sizes at most $3^{-d},3^{-c},3^{-(d-a)}$ because each removed Y factor has modulus at least $3d$ and each added X factor has modulus at most d. The sum is less than 1. Thus every Y root of P at this X has modulus below $4d$. Monicity shows that each coefficient in Y there has modulus at most $(1+4d)^e$. Cauchy's coefficient bound on the unit circle in X yields $h_p(P)\le e\log(1+4d)$.

Hence $\log n\le\log 3+115e^4(\log(2e)+e\log(1+4d))$ from $n\le3X$. This gives $O(d^5\log d)$ independently of the auxiliary and resultant in the new $O(d^3\log d)$ argument. It does rely on the component step. This comparison is with one published theorem, without a claim of optimality. A next test is to exploit any proof that e is much smaller than d for specific patterns.

## Cross-check of the quantitative prime transfer

I separately checked the [Fourier referee's constants](fourier-vinogradov.md) against [MRSTT Lemma 4.1](https://arxiv.org/pdf/2106.03335#page=19). Its hypothesis (4.3) is $(\log\alpha)(\log F)^2/(\log X)^3<10^{-3}$. With $\alpha=2$, $c_0=10^{-6}$ and $X\ge P^{1/4}$ the left side is at most $256c_0^2\log 2/\log\log P$. The exponent in (4.4) has magnitude at least $2^{-18}\log\log P/(256c_0^2)>10^4\log\log P$. Both Cauchy choices work, and the off-diagonal estimate $F\gg |W|/P^2$ is enough at $n>d^{100}$. I see no gap in that hand argument.

For finite checks, splitting $\mu,\Lambda$ at each of $1,3,7,11,17,32$ reproduces the Vaughan identity on all integers 1 through 4096 by comparing integer vectors of coefficients of formal $\log p$. I also checked both endpoint divisibilities and the middle quotient on all 43 collisions through row 256. These computations only check algebra. Neither the asymptotic estimates nor a complete classification follow from them.
