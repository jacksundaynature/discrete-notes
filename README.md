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
| AMR-2026-022 | [sparse-determinants](papers/sparse-determinants/paper.md) | For every k ≥ 8, an n × n matrix with entries 0 and 1 and at most kn ones has absolute determinant at most e^(n C_k), the value for direct sums of incidence matrices of projective planes of order k − 1, and only these attain it (for 3 ≤ k ≤ 14 this was proved earlier by Tripodo) | written; the bound and its equality cases for at most kn ones are also in Lean | checks only, none is used in the proofs; a separate route for k = 15 uses a certificate | [ANS-404](reviews/ANS-404-codex-sparse-det.md), [ANS-417](reviews/ANS-417-codex-allk.md), [ANS-422](reviews/ANS-422-codex-det-paper.md): correct; later changes and the Lean files for equality were not reviewed | 1 (2026-12-24) |
| AMR-2026-024 | [colonization-times](papers/colonization-times/paper.md) | The star has the longest colonization time among all trees and among all graphs of diameter at most two, for every starting vertex, and is the only slowest graph there | written; the bound for the mean on trees and the rate bound for diameter two are also in Lean | the bound holds for all connected graphs with at most 7 vertices (exact) and 8 vertices (double precision) | [ANS-407](reviews/ANS-407-codex-colonization.md), [ANS-420](reviews/ANS-420-codex-colon.md), [ANS-430](reviews/ANS-430-codex-colon-L.md): the theorems are correct; the changes made after the second report were checked in the third | 1 (2026-12-24) |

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
