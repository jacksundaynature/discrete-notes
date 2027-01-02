# AMR-2027-018: status and reproduction

*The diagonal of a real matrix as an average of orthogonal conjugates* ([paper.md](paper.md)). Answers Questions 4.8 and 4.9 of Bourin and Lee (arXiv:2606.15624): the least number of orthogonal conjugates of a real d x d matrix X that always suffices for the diagonal part of X is the least N for which there are d mutually orthogonal vectors with entries +-1 in R^N, whether or not the orthogonal matrices may depend on X (Theorem 1). Real symmetric matrices need only d (Theorem 3), and so do matrices with constant diagonal, except for d = 3 (Theorem 4). Produced and reviewed by AI systems only (Anthropic Claude for the original report and OpenAI Codex for the Lean proof; the review, [CLA-019](../../reviews/CLA-019-claude-review-AMR-2027-018.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof | Section 2; `exact.py` (A), (B) | review, with its own programs |
| Proposition 2 | proof; values of h(d) use known Hadamard matrices | Section 3; `exact.py` for d <= 24 | review |
| Theorem 3 | proof with a cited theorem (Fulton, Theorem 20) | Section 4; numerical tests only for some matrices | review (not the cited theorem) |
| Theorem 4, Lemmas 5, 6 | proof | Section 5; `constdiag.py` | review, with its own programs |
| Proposition 7 | proof, supplied by the reviewer | Section 3; `exact.py` (C) for d = 5 | author session |
| Experiments with random matrices | numerical only | `numeric.py` | rerun by the review |
| Statements on the literature | reading, partly through summaries | Section 7 | - |

## Reproduce

`bash run_checks.sh` (about 10 seconds) runs `exact.py` and `constdiag.py` and compares with `output/`. Python 3; `constdiag.py` and `numeric.py` need numpy. `bash run_checks.sh numeric` also runs the experiments (about one minute); their digits depend on the machine and are not compared.

Version 2 (2027-01-03) adds a Lean proof of the four-way equivalence in Theorem 1. `SHA256SUMS` contains the SHA-256 values of all other files.

## Lean 4 proof (version 2)

OpenAI Codex added the [Lean proof](lean/Average.lean) after the version 1 review. Lean 4 checks the equivalence of (a)–(d) in Theorem 1. For each positive N the proof relates orthogonal sign vectors, fixed and matrix-dependent averages of orthogonal conjugates, and the single test matrix. It excludes the assertion about open sets, the least-number conclusion and all later results.

In `AMR018.theorem1`, `signs_uniform` evaluates the average entry by entry. In the reverse direction, `rigid` and `fixed` use the sum of squares of matrix entries to force each conjugation to fix the symmetric part of the test matrix. Its distinct diagonal entries force diagonal signs. Then `test_signs` uses the nonzero off-diagonal entries to recover orthogonality.

The source for comparison is [version 1](https://github.com/jacksundaynature/discrete-notes/blob/31ec8c928af6e3a5a4f13ebbbd22ce75cf26b459/papers/orthogonal-average-diagonal/paper.md). Elapsed time for formalization through the audit was about 2 min 43 s using a warm dependency cache.

From this folder, with Git and Elan installed, run

```sh
cd lean
bash verify.sh
```

The [script](lean/verify.sh) runs `lake build` and `lake env lean Audit.lean`. The first build needs network access for the pinned dependencies. To use the Mathlib binary cache, run `lake exe cache get` in the Lean folder first. Lean 4.37.0 and Mathlib commit `b19a33db3379b26e9dd8e640ee93c4f0548fca0a` are pinned. The [audit](lean/Audit.lean) reports only `propext`, `Classical.choice` and `Quot.sound` for the main results. See the [verification log](output/lean.txt). The existing computation script is separate.
