# Transparent rectangle visibility graphs: every graph with at most 14 edges, and complements of cycle powers

`paper.md` proves Conjectures 11 and 12 of Juntarapomdach and Kittipassorn (arXiv:2506.14522, §7). AMR-2026-162, version 2. AI-written, not peer reviewed, no human has checked it, novelty not claimed. The arguments, for Theorem 1 computer-assisted, are from [ANS-934](../../reviews/ANS-934-codex-hunt-graphdrawing.md) (Codex); reviewed once by another Codex run ([ANS-1002](../../reviews/ANS-1002-codex-review-trvg-162.md): both theorems correct).

**Lean proof (version 2, 2026-12-30).** Lean checks Theorem 2 (Conjecture 12). For a ≥ 3 and 2a + 5 ≤ n ≤ 2a + 7, the complement of the a-th power of the n-cycle has no transparent rectangle visibility representation. The computer-assisted result on graphs with at most 14 edges in Theorem 1 is outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

| Claim | Evidence |
|---|---|
| Theorem 1: every graph with at most 14 edges is a TRVG | exhaustive check of all 603,927 connected graphs, `programs/trvg14.cpp` (`all 14`); controls in `selftest`, `all 15`; second route through a reduction: `reduce`, `attach_check.py` |
| Theorem 2: $`D_n^a`$ not a TRVG for $`2a+5\le n\le2a+7`$ | proof in the paper (Lemma 2 and a count of triangles); counts checked by `conj12.py`; first cases by exhaustive search (`dn`). See also the [Lean proof](lean/README.md) for the scope given above. |

Run `sh run_all.sh` (about a minute); `sh run_all.sh long` adds the 15-edge run (about 10 minutes). Outputs are in `programs/output/`.
