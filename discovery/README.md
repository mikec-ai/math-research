# Reusing OpenAI mathematics across the portfolio

From the repository root, use Python 3 and authenticated GitHub CLI access to the public [OpenAI mathematics repository](https://github.com/openai/math). PDF indexing also uses Poppler's `pdftotext`. Queries run locally. Only revision, source and blob requests go to GitHub. No model API is needed.

```sh
python3 -B tools/openai_math.py --refresh --screen --brief
python3 -B tools/openai_math.py --offline --screen --json
python3 -B tools/openai_math.py larger sieve
python3 -B tools/openai_math.py --family 013 --paper 1 collision
python3 -B tools/openai_math.py --family 007 --trace counterexample
python3 -B tools/openai_math.py --family 159 --trace obstruction
```

[Baseline](baseline.json) pins [380 families and 752 papers](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/CONTENTS.md), with 253 scope links and ten published research summaries. The first query reads the latest catalogue. Trusted `tools/astra-run --attempt` launches rescreen [48 leads](portfolio.json) with a 15-second timeout and a 24-hour catalogue cache. A failure leaves the investigation free to proceed. No background service runs. The report lives in `.openai-math/screen.json`. Source text is cached separately on demand by revision. Use --offline after the first successful lookup of each source.

The brief report shows family metadata changes since baseline and current matches among those changes. A removed family appears only in the change list. Edits inside a PDF or proof with unchanged catalogue entries are invisible to this comparison. Full screening uses substring matches plus explicit review entries. Terms can miss synonyms and hit unrelated subjects. A previous review needs rechecking when the source changes. Compare original statements even when the index finds an exact title. PDF heading extraction can miss wrapped formulas. Lean scope and comparator links describe formal coverage without running Lean.

## From a match to evidence

[Family 013](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/013.md) gave us a transferable collision estimate for [Green 58](../green58/README.md). Eventual equality with all primes is stronger than containment in the primes at one scale. The same estimate would need a prime-square analogue for Erdős 1109.

Two lessons from the published summaries shaped the checks. [007, pp. 1–2](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/reasoning_traces/ordinary-two-point-correlations.pdf) motivates tracking quantitative losses at each scale and trying counterexamples early. [159, pp. 2 and 5](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/reasoning_traces/quasipolynomial-arithmetic-progressions.pdf) warns that moment estimates can overlook zeros under a different weighting. In Green 58 the relevant law samples actual pairs, so the growth proof accounts for their nonuniform weights.

To share a finding, link a [Superbee asset and transfer](../GRAPH.md) to the lead with the source revision, usable implication, missing hypothesis and next falsifiable test. Add a short review under the exact lead and family IDs in portfolio.json. Keep the baseline fixed until changes have been reviewed together.
