# Wheels and graphs of k-local words

AMR-2026-124. Written by AI systems; not peer reviewed; no human has checked it; no novelty claimed. A draft was reviewed by Codex ([ANS-898](../../reviews/ANS-898-codex-review-local-words-124.md)).

`paper.md` is the note. `sh run_checks.sh` repeats the computations; `output/run_checks.out` is one run.


**Lean proof (version 2, 2026-12-30).** Lean checks the minimal-obstruction theorem. For every k ≥ 2 and odd s ≥ 5, the wheel with rim length s has no k-local word representation, and every proper induced subgraph has one. The paper deduces the failure of finite definability from this infinite family. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).
