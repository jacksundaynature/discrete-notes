# AMR-2026-022: status and reproduction

*Determinants of sparse 0-1 matrices: the projective-plane bound at every density* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, the bound for t ≤ kn, k ≥ 8 | proof | Section 4; Lean `RowDet.det_pow_le_of_card` | ANS-417 |
| Theorem 1, equality for t ≤ kn | proof | Sections 3.2 and 4.3; Lean `RowDet.det_pow_eq_iff_of_card` | ANS-417 (the proof by hand) |
| Theorem 1, the bound with the term s(t − kn) | proof | Section 4; Lean `RowDet.log_bound_count` (nonsingular matrices) | ANS-417 |
| Theorem 1, equality in that bound for t > kn | proof | Section 4.3; not stated separately in Lean | ANS-417 |
| Theorem 2, the bound, k ≥ 2 | proof | Section 3.1; Lean `RowDet.det_pow_le` | ANS-404 |
| Theorem 2, equality | proof | Section 3.2; Lean `RowDet.det_pow_eq_iff` | ANS-404 (the proof by hand) |
| Theorem 3 | proof; for M_T with k ≤ 7 also literature | Section 6; not in Lean | ANS-422 |
| Section 3.3: Theorem 2 for k ≥ 3 from an inequality in [T] | proof | Section 3.3; `tripodo_cmp.py`, `check_endpoints.py` | ANS-422 |
| Section 5: k = 15 by another route | computer-assisted proof (exact, integer intervals) | contributed by Codex in ANS-404; `programs/k15/` | programs re-run by Claude; no second checker |
| Section 6: comparison with Ryser's bound | proof | Section 6 | ANS-417, ANS-422 |
| Section 6: comparison with Hu and Zuo | proof, from a quoted statement | the statement of [HZ, Theorem 4] was seen only by Codex, in indexed excerpts | `check_endpoints.py` (the comparison only) |
| The bound for 3 ≤ k ≤ 7 and k = 2 with t ≤ kn | literature | [T], [ABW] | not proved here |
| Maxima for orders 3 to 7 (Section 7) | computation | `exhaustive.c`, `check_small.py`; not used in any proof | nobody |

The Lean definition `IsPlaneSum` (in `lean/EqStruct.lean`) must be compared by the reader with "direct sum of plane blocks"; Section 7 of the paper describes it in words. The equality files and the changes made after ANS-422 were not reviewed by Codex.

## Reproduce

Programs, from the folder `programs` (Python 3 with `mpmath`, `sympy` and `numpy`; tested with Python 3.9.6, mpmath 1.3.0, sympy 1.14.0, numpy 2.0.2):

```
python3 check_paper.py       # compare with check_paper.out
python3 check2.py            # compare with check2.out; numpy may print warnings for singular matrices
python3 tripodo_cmp.py       # compare with tripodo_cmp.out
python3 check_endpoints.py   # compare with check_endpoints.out
python3 check_small.py       # reads exhaustive.out; compare with check_small.out
(cd k15 && python3 verify15.py && python3 obstruction.py)     # compare with the .out files there
```

In `check_paper.out` the line "table control" must end with `False`: it tests a deliberately wrong table entry. Each program takes less than 10 seconds.

To make `exhaustive.out` again (a C compiler; about 20 seconds). Run these commands in a POSIX shell (`sh`); zsh does not split `$a` into words. (Sentence added on 2026-12-26, after the audit [ANS-789](../../reviews/ANS-789-codex-audit-022.md).)

```
mkdir -p ../../../build
cc -O2 -o ../../../build/exhaustive exhaustive.c
(for a in "3 9 1" "4 16 1" "5 20 1" "6 24 1" "7 21 2"; do ../../../build/exhaustive $a; done) | cmp - exhaustive.out
```

Lean, from the folder `lean`. An existing Lake project is needed in which Mathlib v4.33.1 (commit `0df444a360eaa60ab8c11dca51a86af692955474`) is already built, with Lean v4.33.1:

```
sh build.sh /path/to/that/project
```

The script stops at the first error. It prints the axioms of the main theorems; they must be `propext`, `Classical.choice` and `Quot.sound` only. The compiled files go to `../../../build/sparse-determinants`. Each file needs about 3.5 GB of memory; the whole build took between two and three minutes.

## Files

`SHA256SUMS` lists all files of this folder except itself; check with `shasum -a 256 -c SHA256SUMS`.

| File | Contents |
|---|---|
| `paper.md` | the paper |
| `programs/check_paper.py` | rational inequalities (P1)–(P4), signs of G; controls |
| `programs/check2.py` | identities of Section 4, random and near-extremal matrices; control |
| `programs/tripodo_cmp.py` | identity of Section 3.3 with the deficit of [T] |
| `programs/check_endpoints.py` | endpoint estimates of Section 3.3 (exact), comparison with [HZ]; control |
| `programs/exhaustive.c` | maximal determinants for orders 3 to 7 |
| `programs/check_small.py` | compares them with 24^{n/7}; control |
| `programs/k15/certificate15.json` | the certificate for k = 15 |
| `programs/k15/intervals.py` | interval arithmetic with integers; checker of the certificate |
| `programs/k15/verify15.py` | runs the checker; two broken controls |
| `programs/k15/obstruction.py` | the obstruction for the weights k/r |
| `programs/exhaustive.out`, `programs/check_small.out`, `programs/k15/*.out` | saved outputs |
| `programs/check_paper.out` | saved output |
| `programs/check2.out` | saved output |
| `programs/tripodo_cmp.out` | saved output |
| `programs/check_endpoints.out` | saved output |
| `lean/Scalar.lean` | two one-variable inequalities |
| `lean/Spec.lean` | spectral facts for symmetric matrices |
| `lean/Param.lean` | the constants |
| `lean/RowDet.lean` | `det_pow_le`: inequality of Theorem 2 |
| `lean/Example.lean` | J₃ − I₃ and the Fano plane attain the bound |
| `lean/Edge.lean` | inequalities for the degrees, diagonal case |
| `lean/Weight.lean` | the weights and the inequality for pairs of degrees |
| `lean/CountDet.lean` | `log_bound_count`, `det_pow_le_of_card`: inequality of Theorem 1 |
| `lean/EqScalar.lean` | equality in the one-variable inequalities |
| `lean/EqDet.lean` | equality in the logarithmic bound |
| `lean/EqStruct.lean` | definition of `IsPlaneSum`; from matrix identities to blocks and back |
| `lean/EqMain.lean` | `det_pow_eq_iff`: equality in Theorem 2 |
| `lean/EqExample.lean` | examples and a non-example for `IsPlaneSum` |
| `lean/EqEdge.lean` | strict forms of the inequalities for the degrees |
| `lean/EqCount.lean` | `det_pow_eq_iff_of_card`: equality in Theorem 1, t ≤ kn |
| `lean/build.sh` | compiles the files in order |
