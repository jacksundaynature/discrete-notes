# Discrete notes

Short research notes on separate problems in discrete mathematics. Each note is self-contained and comes with the
programs and data behind its computations.

**Read this first.** Everything here was produced by AI systems (Anthropic Claude, OpenAI Codex): the mathematics, the
programs and the text. The reviews in `reviews/` were also written by AI systems. **Not peer reviewed. No human has
checked any proof, computation or citation.** Novelty is not claimed: a statement about earlier work means "not found
in the places we searched", and each note lists those places.

## Notes

| Report | Note | Result in one line | Proof | Computation | AI review | Version |
|---|---|---|---|---|---|---|
| AMR-2026-021 | [most-frequent-subsequences](papers/most-frequent-subsequences/paper.md) | The growth rate of the most frequent subsequence of a periodic word as a joint spectral radius, the bound μ₂ ≤ 1.5268 for binary words, and a word of period 16 that is a counterexample to Conjecture 5.5 of Fang | written; the bound and the counterexample are computer-assisted | exact certificates; two separately written checkers for both main results | [ANS-399](reviews/ANS-399-codex-subseq-certificate.md), [ANS-418](reviews/ANS-418-codex-mu.md), [ANS-440](reviews/ANS-440-codex-mu-paper-confirm.md): correct after repairs of two proofs; the last report confirmed the present text, up to small later changes | 1 (2026-12-24) |
| AMR-2026-022 | [sparse-determinants](papers/sparse-determinants/paper.md) | For every k ≥ 8, an n × n matrix with entries 0 and 1 and at most kn ones has absolute determinant at most e^(n C_k), the value for direct sums of incidence matrices of projective planes of order k − 1, and only these attain it (for 3 ≤ k ≤ 14 this was proved earlier by Tripodo) | written; the bound and its equality cases for at most kn ones are also in Lean | checks only, none is used in the proofs; a separate route for k = 15 uses a certificate | [ANS-404](reviews/ANS-404-codex-sparse-det.md), [ANS-417](reviews/ANS-417-codex-allk.md), [ANS-422](reviews/ANS-422-codex-det-paper.md): correct; later changes and the Lean files for equality were not reviewed | 1 (2026-12-24) |
| AMR-2026-023 | [equal-weights-colless](papers/equal-weights-colless/paper.md) | The least equal weights Colless index of a rooted binary tree with n leaves, for every n, with all trees that attain it and their number; for the weights 1/(n − θ) with 1 < θ < 2, the only optimal tree | written; also in Lean, except the number of trees | n up to 520, and a second, separately written program up to 768; for 1 < θ < 2, seven values of θ and n up to 400 | [ANS-409](reviews/ANS-409-codex-i2-minimum.md), [ANS-424](reviews/ANS-424-codex-i2-paper.md), [ANS-437](reviews/ANS-437-codex-i2-mid.md), [ANS-457](reviews/ANS-457-codex-treebal-v3-confirm.md): the theorems are correct; local corrections included | 1 (2026-12-24) |
| AMR-2026-024 | [colonization-times](papers/colonization-times/paper.md) | The star has the longest colonization time among all trees, among all graphs of diameter at most two, and among all connected graphs with more than 300,000 vertices, for every starting vertex, and is the only slowest graph there. The result for large graphs is about the mean only; for connected graphs in general, the range from 9 to 300,000 vertices stays open | written; the result for large graphs uses numerical inequalities checked in interval arithmetic; the bound for the mean on trees and the rate bound for diameter two are also in Lean | the bound holds for all connected graphs with at most 7 vertices (exact) and 8 vertices (double precision); two separately written interval programs for the inequalities | [ANS-407](reviews/ANS-407-codex-colonization.md), [ANS-420](reviews/ANS-420-codex-colon.md), [ANS-430](reviews/ANS-430-codex-colon-L.md), [ANS-443](reviews/ANS-443-codex-colon-Lprime.md), [ANS-446](reviews/ANS-446-codex-colon-Lsecond.md), [ANS-452](reviews/ANS-452-codex-colon-v2-confirm.md): the theorems are correct, the one for large graphs after a completion; the last report confirmed the text of version 2 | 2 (2026-12-24) |
| AMR-2026-025 | [min-coalescent-histories](papers/min-coalescent-histories/paper.md) | The least number of matching coalescent histories of a rooted binary tree with m leaves grows with exponential rate exactly 4; the correction to the logarithm has the order N^(3/5) (log N)^(−2/5), where N = m − 1 | written | the minima for up to 46 leaves (two separately written programs); up to 143 leaves with one program | [ANS-405](reviews/ANS-405-codex-min-histories.md), [ANS-408](reviews/ANS-408-codex-weak-histories.md), [ANS-419](reviews/ANS-419-codex-G2-53.md), [ANS-421](reviews/ANS-421-codex-histories-paper.md), [ANS-444](reviews/ANS-444-codex-hist-sharp.md), [ANS-461](reviews/ANS-461-codex-hist-v2-confirm.md): the theorems are correct after small repairs; the minima for more than 46 leaves, except two, were not computed independently | 2 (2026-12-24) |
| AMR-2026-026 | [most-frequent-subsequences-short-periods](papers/most-frequent-subsequences-short-periods/paper.md) | Sequel to AMR-2026-021. For which periodic binary words Conjecture 5.5 of Fang holds: a sufficient condition, a criterion for words with several critical cycles, and the complete answer for the words of length at most 15. Up to cyclic shift, reversal and exchange of letters it fails only for 0001011 and for the square of this word, in both cases proved for a set of exponents of positive density; it holds for the second exceptional word, 000100111011 of length 12. Length 16 is not treated. Also the bounds μ₃ ≤ 1.3730 and μ₄ ≤ 1.2915 | written; the results for particular words and the two bounds are computer-assisted | exact certificates for all lengths up to 15; separately written checkers for the words of length 7 and 12, the exceptional word of length 14 and the two bounds; one checker for the other 1,413 classes | [ANS-438](reviews/ANS-438-codex-mu-weak55.md), [ANS-445](reviews/ANS-445-codex-mu-period7.md), [ANS-448](reviews/ANS-448-codex-mu-multi.md), [ANS-455](reviews/ANS-455-codex-mu-sequel-confirm.md): correct after two completions and with a corrected checker, which the reports supply; the last report confirmed the present text, mainly the lengths 14 and 15, Lemma 4a and Corollary H, up to later changes, which were not reviewed | 1 (2026-12-24) |
| AMR-2026-030 | [colless-concave-weights](papers/colless-concave-weights/paper.md) | Sequel to AMR-2026-023. If each vertex with j leaves below it gets a weight w(j) such that w is nonincreasing and (j − 1)w(j) is nondecreasing and concave, the greedy-from-the-bottom tree has the least weighted Colless index; with strict concavity it is the only such tree for n ≥ 5. None of the three conditions can be dropped, but they are not necessary | written; the theorem and its corollary are also in Lean, except the uniqueness for n = 4 | exact checks for splits with parts up to 110, and for 400 pseudorandom weights with n up to 40; the reviewer wrote separate programs; none is used in the proof | [ANS-473](reviews/ANS-473-codex-treebal-weightsE.md), [ANS-483](reviews/ANS-483-codex-treebal-E-paper.md): correct; the last report confirmed the text, up to small later changes, which were not reviewed | 1 (2026-12-24) |

How to read the table:

- **Proof**: *written* (a complete argument is in the note), *computer-assisted* (the argument uses a finite computation
  by an included program), *Lean* (checked in Lean 4), or *none*.
- **Computation**: the range covered, and whether a second, separately written program gave the same result.
- **AI review**: the report in `reviews/` and its outcome, and whether the text was changed after that review.

## Labels used in the notes

Every claim carries one label:

- **proof**: a complete argument is given in the note;
- **computation**: the output of an included program, with the range stated;
- **literature**: taken from a cited source;
- **conjecture**: neither proved nor refuted here.

## Contents

| Path | Contents |
|---|---|
| `papers/<name>/paper.md` | the note (GitHub-flavoured Markdown with MathJax) |
| `papers/<name>/README.md` | the evidence for each claim and the commands that reproduce it |
| `papers/<name>/programs/` | verification programs |
| `papers/<name>/data/` | input data, certificates and saved outputs |
| `reviews/` | the AI review reports and the responses to them |

## How to cite

Cite one note by its report number, version and commit, and say that it is an AI-produced report that is not peer
reviewed. See `CITATION.cff`.

## Corrections

Please report errors as an issue. A corrected note gets a new version number and a dated entry in its section "Changes".

## Licence

Apache License 2.0, see `LICENSE`.
