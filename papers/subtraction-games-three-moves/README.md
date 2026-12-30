# AMR-2026-028: status and reproduction

*Subtraction games with two fixed moves and one varying move: the games {3, 8, c}, and Zhang's linearity conjecture for all two-move bases with a + b ≤ 52* (version 4) ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

**Lean proof (version 4, 2026-12-30).** Lean checks the table in Theorem 1 for the subtraction game {3, 8, c} for every c > 8. It proves the least eventual period and least preperiod in all eleven residue classes modulo 11, including the exceptions at 11, 12, 17 and 22. The separate computation for c ≤ 8 and Theorems 2 and 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

**Version 3** only adds to one item of the list of deposits in Section 9.3 the remark that the record was later removed from Zenodo. The theorems, proofs, programs and data are unchanged.

**Correction in version 2.** Version 1 said that the formulas for the classes 0, 1, 6, 7 of Theorem 1 were not found in the literature. They were known: a theorem of A. Brink (doi:10.5281/zenodo.24485895) contains Theorem 1 for c ≥ 23, and X. Zeng (doi:10.5281/zenodo.22661435) gives the words for the first two rows of Theorem 2. Section 9.4 of the paper gives the details. The theorems, proofs, programs and data are unchanged.

## Review status

- Theorems 1 and 2 (by Codex, ANS-397) were reviewed by Claude. Theorem 3 and the use of the certificates (by Claude) were reviewed by Codex in ANS-439, on an earlier note in Japanese and not on the present text.
- A confirmation review by Codex (ANS-498) found the changes made for this release correct: the statements on the review status, Section 9.1, the new sentences in Sections 8 and 9.3, the translated programs, and the unchanged data. It did not run the full verifier again; the run for all 21,027 classes was made by Claude only. After ANS-498 only the sentences about this review were added in version 1.
- Version 2 only changes the statements about the literature. Codex compared a draft of the correction with the sources and found it correct (report ANS-524, Section 7); the present wording was written after that report.
- The remark added in version 3 was not reviewed.
- **Not reviewed:** Section 7 with Example 10, Section 8, and the comparison with the literature in Section 9.2.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemmas 6 and 7 | proof | Section 2 | Claude (review of ANS-397); ANS-439 |
| Lemmas 8 and 9 | proof | Section 2 | ANS-439 |
| Theorems 1 and 2 | proof with small certificates and [Lean proof](lean/README.md) (Theorem 1, table for c > 8) | Sections 3 and 4; `programs/families.py`, `data/families.txt` | Claude, with a separate program |
| Theorem 3 | computer-assisted proof (exact, integers) | Section 5; `programs/prover.py`, `programs/certlib.py`, `data/proof_h*.jsonl` | ANS-439, with its own program `codex_checks/independent_check.py`: the structure of all 21,027 records and the full certificates of 1,458 classes. Claude later ran the same program for all 21,027 classes |
| Proposition 4 | literature, with a short reduction | Section 6 | ANS-439, which proposed this form; `codex_checks/supplementary_checks.py` compares 4,096 games |
| Corollary 5 | from Theorem 3 and Proposition 4 | Section 6 | ANS-439, except the value 1393 |
| Example 10 | proof with a small certificate | Section 7; `programs/seed_example.py`, `data/seed_example.txt` | **not reviewed** |
| Reduction and rules for changes in Section 8 | proof, using statements of Low and Pan | Section 8 | **not reviewed** |
| Range beyond Theorem 3 in Section 8 | computation, not used in any proof | `programs/scan.c`, `data/scan.txt` | **not reviewed** |
| Table in Section 9.2 | computation | `programs/check_literature.py`, `data/check_literature.txt` | **not reviewed** |

## Reproduce

Python 3.9 or later, standard library only, and a C compiler. Run from this folder.

```
cd programs
clang -O2 -o lp lp.c
clang -O2 -o scan scan.c
python3 families.py | cmp - ../data/families.txt
python3 check_literature.py ../data | cmp - ../data/check_literature.txt
python3 seed_example.py | cmp - ../data/seed_example.txt
(./scan 1 6 21 40 12; ./scan 7 30 21 40 12) | cmp - ../data/scan.txt
python3 batch.py 3 12 0 1            # writes proof_h3-12_0.jsonl here; only the times "sec" differ from data/
cd ../codex_checks
python3 independent_check.py         # 1,458 classes, a few seconds
python3 independent_check.py --all   # all 21,027 classes, about two minutes
python3 supplementary_checks.py
```

To make all records of Theorem 3 again, run `batch.py h0 h1 part parts` with the numbers in the names of the data files: `13 22 0 1`, `23 34 0 2`, `23 34 1 2`, `35 44 0 2`, `35 44 1 2`, `45 52 0 2`, `45 52 1 2`. The recorded times add up to 19 minutes. To check the theorem this is not necessary: `independent_check.py --all` reads the records and verifies them without the programs that made them.

`independent_check.py` writes `check_results.json` and `sample_manifest.json` next to itself. `supplementary_checks.py` writes `supplementary_results.json`.

## Changes to the programs after the reviews

- The comments in `certlib.py`, `prover.py`, `batch.py` and `lp.c` were translated into English. For the Python files, a comparison of the syntax trees, in which only the translated documentation strings (1, 3 and 0) were masked, showed no other difference from the reviewed files. For `lp.c`, the tokens outside the comments are the same, and the compiled object files are identical. Altered copies, used as controls, were reported as different. After the translation, the commands above up to `batch.py` gave the saved results.
- `codex_checks/independent_check.py` was written by Codex. The line that defines the data folder contained a local path. It was replaced by a path relative to the program; nothing else was changed. With this change the program gives the saved output `independent_check.log` of the review, up to the running time.

SHA-256 of the files before these changes:

| File | SHA-256 |
|---|---|
| `certlib.py` | `674d5a6375fbf06f909924b5521d42db70f5e7e97abd4f306b2250eee07662b0` |
| `prover.py` | `516201a01911ab81e31ca0a2dfd5bb5248d43bf3e2e792f53f3fcd4e37d707a4` |
| `batch.py` | `6721c844f097f5fb6763a0f08d389c550615a8631f8623a1dcb6723a424af3ff` |
| `lp.c` | `2a0e4b3ab492dd88d51ad3b37f60f47e1342df30f0d50cdeab6ce7f746f22c53` |
| `independent_check.py` | `8e0324a088f31735832c9d14293e0acb8a5cf0989757e8c99616e4e541b133ec` |

## Files

| Path | Contents |
|---|---|
| `programs/certlib.py` | the check of Lemma 7 and the direct checks |
| `programs/prover.py`, `programs/batch.py` | templates, least periods and preperiods; the loop over all classes |
| `programs/lp.c` | exact preperiod and period of a single game |
| `programs/families.py`, `programs/check_literature.py`, `programs/seed_example.py`, `programs/scan.c` | Theorems 1 and 2; Section 9.2; Example 10; the range beyond Theorem 3 |
| `data/proof_h*.jsonl` | one record for each of the 21,027 classes |
| `data/*.txt` | saved outputs |
| `codex_checks/` | the programs of the reviewer and their outputs; `independent_check_all.log` is the later run for all classes |
| `SHA256SUMS` | check sums of all other files |

## Licence

Apache License 2.0.
