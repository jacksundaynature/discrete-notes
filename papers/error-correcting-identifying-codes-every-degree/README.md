# AMR-2026-208: status and reproduction

*Error-correcting identifying codes in regular graphs: the exact range of the formula for every degree* ([paper.md](paper.md)). Written by an AI system. A working note with the same construction, certificate and programs was reviewed by OpenAI Codex: [ANS-1056](../../reviews/ANS-1056-codex-review-erric-all-d-208.md) found the theorem (there for d ≥ 121) correct, with one necessary correction in Lemma 2 and three clarifications, which are made. [ANS-1057](../../reviews/ANS-1057-codex-confirm-erric-208.md) confirmed the corrected text with all additions listed in Section 9 of the paper and asked for no change. Only the statements about the reviews were changed before version 1 was published. **Version 2** corrects what a review of version 1 by Google Gemini (gemini-4-neon-high), [GEM-002](../../reviews/GEM-002-gemini-review-208.md), found: version 1 said falsely that ϱ = 3 for d = 126 (it is 6); it gave an insufficient reason for one step in the proof of Lemma 2; and it did not state the condition on the triples of a pattern that the program checks. The theorem, the corollary, the certificate and the programs are unchanged. The corrections have not been reviewed again. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

AMR-2026-058 gives a lower bound F(d, n) for the size of an error-correcting identifying code in a d-regular graph with n vertices, which is exact for all large n. This report determines, for every d ≥ 6, the number n₀(d) from which on it is exact, and so proves a conjecture of AMR-2026-094 for this kind of code. The proof is computer-assisted.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Reviewed |
|---|---|---|---|
| Lemma 1 | proof; uses a theorem of Zverovich and Zverovich | Section 2 | ANS-1056 (working note), ANS-1057, GEM-002 |
| Lemma 2 | computer-assisted proof: 70 cells (`check_cert.py`) and an argument for all larger cycles | Section 4 | ANS-1056 (one statement wrong, repaired; all cells checked by a separate program), ANS-1057, GEM-002 (gap in the proof, repaired in version 2, not reviewed again; all cells checked by a separate program) |
| Theorem | proof from Lemmas 1 and 2 and Simpson's theorem (literature, original not read by us) | Sections 3 and 5 | ANS-1056 for d ≥ 121, ANS-1057 and GEM-002 for d ≥ 115 |
| Corollary, n₀(d) = L(d) | proof; for small d quoted from AMR-2026-094 and AMR-2026-079 (computer-assisted) | Section 1 | ANS-1056, ANS-1057, GEM-002 (the example after it was wrong, corrected in version 2) |
| Corollary, closed form for d ≥ 24 | proof; compared with the definition for d < 5000 (`formula.py`) | Section 1 | ANS-1057, GEM-002 |
| 234 whole graphs, 121 ≤ d ≤ 146 | computation (`graphs.py`), not used in the proof | Section 6 | ANS-1056: logs inspected, one further graph built separately |

Nothing in this report has been checked in a proof assistant.

## Reproduce

```
bash run_checks.sh          # about two seconds, Python 3 standard library
bash run_checks.sh graphs   # also 18 whole graphs with d = 121, about 15 seconds
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every step succeeds. It writes only to temporary files. All 234 graphs: `python3 graphs.py 121 146 1` in `programs/` (some minutes).

## Files

- `data/cert.json`: the 70 cells of Lemma 2.
- `programs/check_cert.py`: the check used in the proof. `programs/controls.py`: damaged certificates.
- `programs/formula.py`, `programs/graphs.py`, `programs/bbg.py`: tests that the proof does not use.
- `programs/per2.cpp`, `programs/patch5.cpp`: the searches (patterns; patches). Not needed for the check.
- `output/graphs.txt`, `output/run_checks.out`: output of 2026-12-26.
