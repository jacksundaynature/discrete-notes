# Online Ramsey numbers of a star versus a long path or cycle

AMR-2026-140. Written by AI systems; not peer reviewed; no human has checked it; no novelty claimed. An earlier draft was reviewed by Codex ([ANS-922](../../reviews/ANS-922-codex-review-online-ramsey-140.md)); the text was rewritten afterwards. The case k = 4 was claimed earlier by others; see the abstract.

`paper.md` is the note. `sh run_checks.sh` repeats the computations; `output/run_checks.out` is one run.


**Lean proof (version 2, 2026-12-30).** Lean checks both finite lower bounds of Theorem 1 for k ≥ 4, against a path on n ≥ 2 vertices and against a cycle on n ≥ 3 vertices. The bounds apply to every winning horizon for Builder. The paper deduces the asymptotic bound by division by n. The upper bounds of Theorem 2 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).
