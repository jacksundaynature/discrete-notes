# AMR-2026-068: status and reproduction

*Common quartets of caterpillars and one binary tree* ([paper.md](paper.md)). Let P_k(m) be the least n such that any k − 1 caterpillars and any unrooted binary tree on the same n labelled leaves have a common induced subtree with m leaves. The note shows P_k(4) ≤ 5·2^(k−2) + 1 for all k ≥ 2, so that 2^k + 2 ≤ P_k(4) ≤ (5/4)·2^k + 1; it improves the lower bound of AMR-2026-062 for general m; and it shows P_4(4) = 19 and P_5(4) ≤ 39 (version 4) with the help of a computer. Theorem 1, the lower bound 2^k + 2 ≤ P_k(4) and Theorem 2 are also proved in Lean (versions 2 and 3). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

**The value P_4(4) = 19 is computer-assisted.** Its upper bound rests on 52 formulas that a SAT solver found unsatisfiable. The proofs written by the solver were verified by a checker that we wrote ourselves (`programs/lratcheck.cpp`). The checker is not formally verified, and neither is the program that writes the formulas.

**The bound P_5(4) ≤ 39 (version 4) is computer-assisted in the same way.** It rests on 90 formulas. Their LRAT proofs were verified with the same checker. The reviewer of the working note made the 90 formulas again but did not verify any of the proofs.

**Since version 5 the proofs of all 142 formulas are also verified with the LRAT checker of the Lean 4 standard library, whose soundness is proved in Lean** (Section 11 of the paper). P_4(4) = 19 and P_5(4) ≤ 39 are not theorems of Lean: the reductions, the programs that write the formulas and our reader of the formulas are not formally verified. The proofs are not stored here, as they have 6.1 GB; `data/lrat/proofs.sha256` has their SHA-256 values, and the commands below make them again. The reviewer of this part (ANS-695) checked all 142 proofs again, with the program that we had compiled.

**A message of the program is wrong.** `LratMain.lean` prints `text of the formula read is the file: true` (line 77). It compares only the text after the first line of the file; the header `p cnf ...` is not looked at. ANS-695 found this and checked the headers of the 142 files separately; all are correct. The file is left as it was used and reviewed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, Lemma 4 | proof | Section 2, by hand | ANS-646 |
| Theorem 1, a second time (version 2) | Lean | `lean/P4.lean`: `OneCat.P4.P4_upper`, `OneCat.P4.lemma4` | not reviewed; compiled twice by Claude |
| The lower bound 2^k + 2 ≤ P_k(4) after Theorem 1 (version 3) | Lean | `lean/P4.lean`: `OneCat.P4.P4_lower`, `OneCat.P4.P4_bounds` | not reviewed; compiled twice by Claude |
| Theorem 2 | proof | Section 4, by hand | ANS-646 |
| Theorem 2, a second time (version 3) | Lean | `lean/P4.lean`: `OneCat.P4.T2_lower`, `OneCat.T2.claim` | not reviewed; compiled twice by Claude |
| Theorem 3, lower bound | computation, a finite check of one configuration | `data/config18.txt`, `check_found.py` | ANS-646, with a separate program |
| Theorem 3, upper bound: reduction to formulas | proof | Section 3, by hand | ANS-646, for a form with 23 formulas; ANS-648, for the 52 formulas |
| Theorem 3, upper bound: the 52 formulas are unsatisfiable | computer-assisted | `verify_cases.sh`, `data/lrat.txt` | ANS-648: the checker was read and found sound, 8 of the 52 verifications were repeated, 3 of them also with a second checker |
| Theorem 5, P_5(4) ≤ 39: reduction to formulas (Lemmas 6, 7, 8) and completeness of the 90 formulas (version 4) | proof; the completeness also by a program | Section 10, by hand; `programs/p5/check_records.py` | ANS-665 (Lemma 6 and the first form of `halfsat.py`), ANS-669 (the rest), with separately written programs for the lists of cases |
| Theorem 5: the 90 formulas are unsatisfiable (version 4) | computer-assisted | `data/p5/n39_*.txt`, `data/p5/last.txt`; `programs/p5/verify39.py`, `data/p5/verify39_*.txt` | ANS-669 got the same SHA-256 values of all 90 formulas, but verified none of the 90 proofs (a gap, as the report says) |
| The LRAT proofs of the 52 + 90 formulas are accepted by the checker of the Lean standard library (version 5) | computer-assisted, with a checker whose soundness is proved in Lean | Section 11; `programs/lrat/`, `data/lrat/recheck.txt`, `data/lrat/controls.txt` | ANS-695: all 142 formulas made again and all 142 proofs checked again, with our compiled program; the headers of the formulas checked with a separate program; the message in line 77 of `LratMain.lean` found false |
| P_3(4) = 11 | computation | AMR-2026-062, Section 6 | ANS-616 and ANS-622, on that note |
| κ_k(m), quoted in Section 1 | literature | AMR-2026-060 | ANS-599, on that note |
| Section 5 | computation | the programs below | in part, with separate programs, in ANS-646 |
| Results of Snir and Yuster, Jandhyala | literature | Section 5 of arXiv:2602.23096v1, read by us for AMR-2026-060; the abstract of doi:10.5281/zenodo.24406672 | not checked |

[ANS-646](../../reviews/ANS-646-codex-pkm-note.md) is by OpenAI Codex. It does not certify priority. [ANS-648](../../reviews/ANS-648-codex-pkm-confirm.md), also by OpenAI Codex, confirms the changed parts. [ANS-665](../../reviews/ANS-665-codex-p5-40.md) and [ANS-669](../../reviews/ANS-669-codex-p5-39.md), also by OpenAI Codex, are about P_5(4). These four are reviews of working notes in Japanese; the English text was not reviewed. [ANS-695](../../reviews/ANS-695-codex-068-lrat.md), also by OpenAI Codex, is about the programs and records of version 5 for the checker of Lean.

## Lean

Version 2 added a Lean 4 proof of Theorem 1, P_k(4) ≤ 5·2^(k−2) + 1 for all k ≥ 2, and version 3 adds Lean proofs of the lower bound stated after it, 2^k + 2 ≤ P_k(4), and of Theorem 2, P_k(m) ≥ x_q + 1, all without `sorry` and with the standard axioms only (`lean/P4.lean`, `OneCat.P4.P4_bounds`, `OneCat.P4.T2_lower`). The first part of the file is the Lean file of AMR-2026-062, unchanged; for the lower bound the file also contains a part of the Lean file of AMR-2026-060, copied without change but with the declarations that are not needed left out.
- P_k(m) is the number `PKnumT` defined there. Its definition uses common agreement sets as defined in the text, the equality of the induced unrooted trees.
- There are k − 1 caterpillars. The first one has the order of the natural numbers, and the others are given by injective maps; by renaming the leaves this covers the general case.

The proof of the upper bound follows Section 2 of the paper and that of Theorem 2 follows Section 4, see Section 9 there. Theorems 3 and 5, the closed form after Theorem 2 and the computations are not in Lean. The Lean proof was not reviewed. [lean/README.md](lean/README.md) has the correspondence of the definitions, the versions of Lean and Mathlib, and how to check the file. The commands below do not compile the Lean file.

## Reproduce

Run from this folder. Python 3 with the standard library only, a C++17 compiler, and the SAT solver CaDiCaL (we used version 2.1.2); one thread each. If the solver is not in the search path as `cadical`, give its path instead.

```
for p in agree count_dp anneal3col lratcheck; do c++ -O2 -std=c++17 -o $p programs/$p.cpp; done
python3 programs/check_found.py ./agree data/config18.txt      # must agree with data/check_found.txt; includes a control
sh programs/verify_cases.sh work cadical                       # must agree with data/lrat.txt; exit status 0 only if all 52 are verified; about 40 minutes
python3 programs/check_checker.py ./lratcheck cadical work     # must agree with data/check_checker.txt; controls for the checker
python3 programs/check_encoding.py ./anneal3col programs/sat3col_skel.py cadical work    # see data/check_encoding.txt; includes a control
python3 programs/check_upper4.py                               # must agree with data/check_upper4.txt; includes controls
python3 programs/check_lower.py ./agree                        # must agree with data/check_lower.txt; includes controls
python3 programs/check_steps_lower.py                          # must agree with data/check_steps_lower.txt; includes a control
(./count_dp 1 4 7; ./count_dp 2 8 12; ./count_dp 3 17 20)      # must agree with data/count_dp.txt
```

The first two programs that are run and `verify_cases.sh` belong to Theorem 3; the others are not used in a proof. `check_encoding.py` stops searches after a fixed time, so its number of configurations can depend on the machine. With another version of the solver the proofs, and so the numbers of clauses in `data/lrat.txt`, can be different. The configurations in `data/config18.txt` were found with `programs/sat4.py`, which writes a formula for a tree with given sizes of the three parts:

```
python3 programs/sat4.py 3 7 6 5 work/t765.cnf
cadical -q work/t765.cnf > work/t765.out
python3 programs/sat4.py --check 3 7 6 5 work/t765.out         # prints a tree and three orders
```

### Theorem 5 (version 4)

The programs and records for P_5(4) ≤ 39 are in `programs/p5` and `data/p5`. The solver, the checker and the guard are given by environment variables; the guard `run.sh` ends a process after a sample of more than 3 GB of memory. Python with the standard library only.

```
c++ -O2 -std=c++17 -o lratcheck programs/lratcheck.cpp
mkdir -p work
export CAD=$(command -v cadical) GUARD=$PWD/programs/p5/run.sh WORK=$PWD/work
python3 programs/p5/check_records.py data/p5                    # must agree with data/p5/check_records.txt; the 90 formulas are all that is needed; a few seconds
python3 programs/p5/control_records.py data/p5 work/records     # must agree with data/p5/control_records.txt; controls for check_records.py
python3 programs/p5/verify39.py data/p5 ./lratcheck work/verify39.txt 0 1    # all 90 formulas, solver and checker again; about one hour
sh programs/p5/controls.sh work/controls                        # must agree with the files control_half, control_cases and control_alltypes in data/p5
```

* `verify39.py` makes each formula, compares its SHA-256 value with the record, runs the solver and checks the LRAT proof while it is written. With the last two arguments `0 2` and `1 2` it does one half each, so that two processes can share the work; in this way we made `data/p5/verify39_0.txt` and `data/p5/verify39_1.txt`. The exit status is 0 only if all proofs are verified.
* The first search for the 90 formulas was made with `halfsat.py`, `cases.py` and `alltypes.py`; their first lines describe the arguments. For each triple of sizes in `data/p5/n39_*.txt` the attempts without an answer are also recorded. `python3 programs/p5/check_records.py data/p5 --rehash 0 1` makes the 90 formulas again without solving them.
* `data/p5/list39_*.txt` are the lists of types. In the programs and records a type is called a case and a family a class of cases. `data/p5/conf` has the three configurations with 31 and 32 leaves for the controls, as the solver wrote them; `python3 programs/p5/halfsat.py --check 4 11 10 10 data/p5/conf/11_10_10.txt` checks one of them from the definition.

### The proofs with the checker of Lean (version 5)

Lean 4.33.1 without Mathlib is enough. The first two lines use the version manager `elan`; without it use the programs `lean` and `leanc` of this version.

```
lean +leanprover/lean4:v4.33.1 -c LratMain.c programs/lrat/LratMain.lean      # prints the axioms of the theorem `verified`
leanc +leanprover/lean4:v4.33.1 -O3 -o lratmain LratMain.c
c++ -O2 -std=c++17 -o trim2 programs/lrat/trim2.cpp
python3 programs/lrat/make_proofs.py . $(command -v cadical) ./trim2 data/lrat/proofs.sha256 proofs work 07 10 20 86 k883 cover766 cover865 a865_34_34
python3 programs/lrat/recheck.py . ./lratmain data/lrat/proofs.sha256 proofs work 07 10 86 k883 cover766 cover865 a865_34_34 20
python3 programs/lrat/controls_lean.py ./lratmain work/formula.cnf proofs/20.bin work        # must agree with data/lrat/controls.txt; uses the formula 20, the last one of the line before
```

* The names are `01` to `90` for the formulas of Theorem 5, in the order of the verified lines in `data/p5`, and the names in `data/lrat.txt` for those of Theorem 3. With `all` instead of the names, `make_proofs.py` makes all 142 proofs (about 100 minutes of the solver, 6.1 GB of proofs, and up to 5.8 GB for one proof before it is shortened), and `recheck.py` checks them (15 to 25 minutes, up to 2.8 GB of memory). The lines above take two to three minutes.
* With another version of the solver the proofs can be different. Then make a new list with `shasum -a 256` in the folder of the proofs and give it to `recheck.py`; the answer of `lratmain` does not depend on the list.
* `data/lrat/made.txt` has the solver runs and the shortening of the 142 proofs, `data/lrat/recheck.txt` the verification of all of them. In these two files the times are measured with a script that looks every 0.5 seconds.

The SHA-256 values of the other files in this folder are in `SHA256SUMS`.
