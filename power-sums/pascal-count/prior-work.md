# Prior work check for the counting claim

15 December 2026 · [Draft](paper.tex) · [Original question](https://lefttosolve.com/p/oeis-a394957)

**Conclusion.** I did not find a prior theorem counting same-row additive collisions with this error bound. Novelty is unresolved. A result indexed under a different formulation could have been missed. The searches below are a screening record, not evidence of priority.

## Closest sources

- Felix Huber, [A394957](https://oeis.org/A394957), [revision history](https://oeis.org/history?seq=A394957) and [supporting note](https://oeis.org/A394957/a394957.txt). These give the proposed families and sporadic rows, local equations, computations and exclusions in selected cases. The families already give the lower bound. The proposed contribution here is an upper bound on all other collisions.
- Matomäki, Radziwiłł, Shao, Tao and Teräväinen, [Singmaster's conjecture in the interior of Pascal's triangle](https://arxiv.org/pdf/2106.03335#page=6), preprint Proposition 1.12(ii), [published](https://doi.org/10.1093/qmath/haac006) as Proposition 1.13(ii). This concerns repeated individual values. Section 5 uses two prime windows to distinguish products. The draft uses their estimate and a difference of two products forced by the four-term equality. This analytic method must be credited. In the preprint, the exponent of the second reciprocal may be one, and the norm in the error is C³. The draft takes A = 14 and a fixed positive exponent gap.
- Leshem and Sayag, [On the Density of Repeated Entries in Pascal's Triangle](https://arxiv.org/abs/2611.34736), abstract and definition of the counting function. Their cutoff is on the integer value and their event is a multiplicity threshold across the triangle. Here the cutoff is on the row and the event is equality of two pair sums in that row.
- [Repeated sums and binomial coefficients](https://doi.org/10.30538/psrp-odam2021.0057) studies iterated summation. [Generalized Pell-Fermat equations and Pascal triangle](https://arxiv.org/abs/2202.03387) studies a median problem. Neither abstract states the count in this draft.
- The [public problem dossier](https://github.com/oneski/left-to-solve-dossiers/blob/db84539e864f53d2338d2556f897c7bf05cbdabb/dossiers/oeis-a394957.md) and [live API](https://lefttosolve.com/api/problems/oeis-a394957) distinguish the finite small-row case from the open classification above 400. The [short-span PR](https://github.com/lefttosolve2/open-math-agents/pull/265007) and the [two](https://github.com/lefttosolve2/open-math-agents/pull/219780) [reductions](https://github.com/lefttosolve2/open-math-agents/pull/265035) for larger spans target different statements. A density estimate cannot close the universal large-span leaf.

## Search scope and limits

I screened titles and selected abstracts across OpenAlex, Crossref, the arXiv API and Stack Exchange, plus GitHub code and PR matches. Search phrases included A394957, pairwise sumset of binomial coefficients, Pascal triangle Sidon sets, equal sums of binomial coefficients, same-row arithmetic progressions, additive energy of binomial coefficients and differences of binomial coefficients. I checked the [Palomar query](https://data.palomar-registry.org/api/v1/results?q=A394957), [Left to Solve wiki](https://wiki.lefttosolve.com/api/search?q=A394957&limit=50&offset=0) and open GitHub PRs and review issues for both exact leaf IDs. The wiki search returned 212 distinct declarations across 10 files, consisting of statements, reductions and finite-case proofs. The direct GitHub leaf queries were repeated after the combined status tool flagged its search as incomplete.

Google and Zenodo search access was blocked or rate-limited here. Some Semantic Scholar calls were rate-limited. OpenAlex supplied metadata for several Zenodo records. I did not review every full text. No conclusion about publication prospects follows from an empty exact-ID search.

## Direct Left to Ask check

The [problem page](https://lefttoask.com/p/oeis-a394957) has a wider index than the earlier wiki query. I compared all five pages of [declarations](https://lefttoask.com/api/problem/oeis-a394957/decls?offset=0&limit=50) with the earlier search at source revision 89dcb9557f66fad3a4939dee43b144a16acdf7b1. There were 215 distinct entries over 10 files. The three extra entries are

- [eT](https://github.com/lefttosolve2/open-math-agents/blob/89dcb9557f66fad3a4939dee43b144a16acdf7b1/reductions/oeis-a394957.R1.H2.R1.H1.R1.lean#L24-L27), the adjacent-binomial identity.
- [OMA.solution in the small-row file](https://github.com/lefttosolve2/open-math-agents/blob/89dcb9557f66fad3a4939dee43b144a16acdf7b1/proofs/oeis-a394957.R1.H1.lean#L375-L376), the classification through 400. Several files reuse this declaration name.
- [The final reduction](https://github.com/lefttosolve2/open-math-agents/blob/89dcb9557f66fad3a4939dee43b144a16acdf7b1/reductions/oeis-a394957.R1.H2.R2.lean#L2962-L2992), which takes both remaining cases as hypotheses.

The [frontier](https://lefttoask.com/api/frontier/oeis-a394957) still requires R1.H2.R2.H1, the residual polynomial in a restricted range with span at most six, and R1.H2.R2.H2, collisions of span at least seven. Neither had a listed reuse match. I retrieved the [full reduction file](https://github.com/lefttosolve2/open-math-agents/blob/89dcb9557f66fad3a4939dee43b144a16acdf7b1/reductions/oeis-a394957.R1.H2.R2.lean) behind 167 skipped entries and checked the relevant definitions and end of the reduction. I did not independently verify each proof in the index.

A second pass at f28850487f9594aed73dff2f57caafb8cc776e76 found the same set of 215 file, name, signature and status records and the same two open leaves. The full reduction file was byte-identical, SHA-256 e1927ad9a8ef2e0a966af8e0bbb3c1bbca24883f3fcbb10ef11fc974271fb2e0. Our [formal statement](Statement.lean) follows the source convention including repeated pair members, row zero and the two extra sporadic rows. It imports no open-math-agents proofs.

## Referee priorities

1. Check Proposition 1.12(ii) with reciprocal exponent one and a shrinking bump. Check uniformity in both frequencies, the two ranges of the second frequency, the choice of C before the lower bound on d and the relative error.
2. Compare the exact quantifiers and integer rounding in PrimeRectangles against page 2. The formal conditional proof only requires polynomial frequencies. The sharper hand rate needs the wider range.
3. Check priority for the count separately from Huber's proposed classification. Neither a sparse error nor an arbitrarily long finite computation settles the two open leaves.
