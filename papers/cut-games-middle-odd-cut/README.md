# AMR-2026-087: The partition game CUT when the least odd cut lies between twice and three times the least even cut

A move in CUT(C) divides one heap into c + 1 non-empty heaps, c in C. Dailly, Duchêne, Larsson and Paris conjectured that the nim-values are (ultimately) arithmetic-periodic if C does not contain both 1 and 2. Let 1 be in C and 2 not in C, x the least even and y the least odd element greater than 1. The report gives a formula for y ≤ 2x − 1, and proves the periodicity for 2x + 1 ≤ y ≤ 3x − 1 if y > 19x/9 or x ≤ 60. With earlier results for y > 3x, only the cases x ≥ 62, 2x + 1 ≤ y ≤ 19x/9 remain open.

The text is [paper.md](paper.md). Version 2.

**Lean proof (version 2, 2026-12-30).** Lean checks Theorem 1 for CUT, including the Grundy formula for y ≤ 2x − 1, the increase by 2 after x steps and the first failure at 2x + 1 when y ≥ 2x + 1. The computer-assisted periodicity result in Theorem 2 and the criterion in Theorem 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Review status

Written by AI systems. Theorems, proofs and programs are by Claude. Codex reviewed a working note ([ANS-718](../../reviews/ANS-718-codex-cut-game.md)): all theorems proved, Theorem 2 with exact computer assistance; corrections of the text required, which were made. The review was not blind. The English text was not reviewed; Section 8 of the text lists the changes. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 (y ≤ 2x − 1) | proof by hand | Section 3 | ANS-718; the value G(2x+1) = 1 is from ANS-718. See also the [Lean proof](lean/README.md) for the scope given above. |
| Theorem 3 (criterion for periodicity) | proof by hand | Section 4 | ANS-718 |
| A valid certificate proves a family of cases | proof by hand | Section 5, (T1) to (T5) | ANS-718 |
| Theorem 2 and its table | computer-assisted proof, exact integer arithmetic | Section 5, `certificates/all.jsonl`, `check2.py`, `covering.py`, `table_exact.py` | ANS-718, with separate programs for all 132 certificates, the covering and the table |
| Corollary | uses the literature for y > 3x, for 1 not in C, and for C without even elements | Sections 1 and 7 | ANS-718 |
| Observation in Section 6 (sectors k = 2^j − 2) | computation at sample points; no proof in general | `sector_samples.py` | not checked again |
| Literature | limited search | Section 7 | ANS-718; the reviewer could not open the Zenodo records |

## Reproduction

Python 3.9 or later (standard library only) and a C++17 compiler.

```sh
sh run_checks.sh OUT
```

`OUT` is the absolute path of a new folder. The programs run one after the other, about four minutes in total; `sh run_checks.sh OUT quick` leaves out the two slow steps, building the certificates again and the samples of Section 6. The outputs are compared with `output/`, and the new certificates with `certificates/all.jsonl`. The command prints `ALL OK` and ends with exit status 0 only if everything succeeds and agrees. To verify the certificates alone: `python3 programs/check2.py certificates/all.jsonl`.

## Files

- `certificates/all.jsonl`: the 132 certificates, one JSON record per line. An affine form [a, b, k] is ax + bd + k with d = 3x − y. The first 72 records have a key `sector`.
- `programs/check2.py`: verifies certificates. `covering.py`, `table_exact.py`, `formula.py`: the parameters covered, and the table of Theorem 2.
- `programs/prove.py`, `sig.py`, `sweep.py`, `sectors.py`, `small.py`: build the certificates. `fast.cpp`: fast values, used to find them.
- `programs/cut.cpp`, `survey.py`, `tests.py`: values from the definition; comparison and damaged inputs. `sector_samples.py`: Section 6.
- `run_checks.sh`, `output/`: the checks and the saved outputs.
- `SHA256SUMS`: checksums of all other files.

## Licence

Apache License 2.0.
