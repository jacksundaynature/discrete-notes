# AMR-2026-035: status and reproduction

*Subtraction games {a, ka, c}: the period for all large c, and Zhang's linearity conjecture for the bases {a, ka}* (version 4) ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Review status

- **ANS-503** (Codex) reviewed a draft of this paper. Verdicts: Theorem 1 and Corollary 2 proved, Theorem 3 proved, no gap found. For Theorem 4 it checked that the paper states the reviewed results correctly; it did not run all certificates again.
- **ANS-494** (Codex) reviewed notes with Theorem 3 (proved) and with the case $k=10$ of Theorem 4 (proved as a computer-assisted theorem, all family certificates run again).
- **ANS-474** (Codex) reviewed notes with the cases $k\le8$ of Theorem 4 (proved, with repairs). A confirmation review of the repaired notes (ANS-498) found the repairs correct.
- **ANS-519** (Codex) reviewed the changes to the paper after ANS-503 and `METHOD.md`, and found them correct. The changes are:
  - Corollary 2: the reduction for odd $k$ to primitive sets, and the constant $\kappa$, as proposed in ANS-503;
  - Section 5: the bands $J_t$, as proposed in ANS-503, instead of a separate estimate for each column;
  - Section 6: two sentences in the proof that $p$ is not a proper divisor, and the remark that a visitor that dies in the visit is counted;
  - Section 9: the checks by the reviewer; Section 13, the status note and the provenance.
- After ANS-519 only the name $B_t$ for the bands of the later turns (Sections 5 and 6), as proposed in the report, and the sentences about this review and about the runs below were added in version 1.
- Version 2 only added references to earlier work in Section 10 of the paper. Codex compared a draft of the added statements with the sources and found them correct (report ANS-524, Section 7); the present wording was written after that report.
- Version 3 adds the Lean files for Theorem 1 (`lean/`) and a reference to AMR-2026-041 in Section 11 of the paper. **ANS-534** ([report](../../reviews/ANS-534-codex-lean035.md), Codex) compared the Lean definitions and `theorem1` with the paper and found that they agree, with no hidden assumption. Codex could not compile the files, and lists this as a gap. Claude compiled them: a separate instance of Claude built the reviewed files from scratch, and the instance that wrote them built the published ones, which have other module names and comments. The texts added in version 3 were not reviewed.
- Version 4 adds the Lean files for Corollary 2 with even $k\ge4$ and for the formulas of Theorem 3 under condition (1) of AMR-2026-041 (`Linear` and `Families` in `lean/Subtr041/`). **ANS-548** ([report](../../reviews/ANS-548-codex-lean-cor2.md), Codex) compared `linear_even` and `last_family` with the paper and found that they agree in this scope. With separately written programs it also computed 432 games in 144 residue classes, and 196 games of the family of Theorem 3, and found no difference. Codex did not run Lean, and lists this as a gap. Claude (the coordinating instance, separately from the formalizing agent) built these files, together with the others, from scratch on 2026-12-24 JST. The instance that wrote the files built the published ones, which are the same. The texts added in version 4 were not reviewed.
- `METHOD.md` is an English version of the reviewed notes on the certificates.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemmas 5 to 8, Theorem 1 | proof by hand | Sections 2 to 6 | ANS-503 |
| Theorem 1, a second time | Lean; the proof uses an argument of AMR-2026-041 in place of Lemma 8 | `lean/`, `Subtr035.theorem1` | ANS-534 (the statement; the files were not compiled by the reviewer) |
| Corollary 2 for even $k\ge4$, a second time | Lean; the proof uses Theorem 1 of AMR-2026-041, and not the theorem of Pan | `lean/`, `Subtr041.linear_even` | ANS-548 (the statement; the files were not compiled by the reviewer) |
| Theorem 3, the formulas for $p$ and $\ell$, only under condition (1) of AMR-2026-041 | Lean; the proof uses Theorem 1 of AMR-2026-041 | `lean/`, `Subtr041.last_family` | ANS-548 (as above) |
| Corollary 2 | from Theorem 1 and the literature | Section 1; the theorems of Pan, Zhang and Manabe are cited, not proved here | ANS-503 (whether the cited theorems apply) |
| Theorem 3 | proof by hand | Section 7 | ANS-494, ANS-503 |
| Theorem 4 | computer-assisted proof (exact, integers and fractions) | Section 8, `METHOD.md`, `data/fam_k*.jsonl`, `data/proof_k*small.jsonl`; for $(k+1)a\le52$ the certificates of AMR-2026-028 | ANS-474, ANS-494 |
| Section 9 | computation, not used in any proof | `data/logs/`, `codex_checks/` | partly by ANS-503, with its own programs |
| Section 10 | limited search | – | ANS-503 made its own limited search |

## Reproduce

Python 3.9 or later, standard library only, and a C compiler.

```
cd data
sh ../programs/run_all.sh new      # all checks; about 30 minutes, one process at a time
diff -r new logs                   # no output
```

The programs read the certificates from the current folder, so they must be started in `data`. Single checks, for example:

```
clang -O2 -o lp ../programs/lp.c
python3 ../programs/setcheck.py            # the case lists in the proofs of Lemmas 6 and 7
python3 ../programs/classify.py            # the table of Theorem 1
python3 ../programs/coversym.py 10         # the regions for k = 10 cover all a >= 12
python3 ../programs/replay.py fam_k6.jsonl again.jsonl 6   # proves the 50 parts for k = 6 again
```

The programs of the reviewer do not use the other programs:

```
cd codex_checks
python3 independent_local.py               # Lemmas 6 and 7; writes local_results.json
c++ -O2 -std=c++17 -o direct_check direct_check.cpp && ./direct_check   # Theorem 1; compare with direct_results.log
```

**How the saved outputs were made.** All checks were run once with `run_all.sh`, from a copy of this folder. In that run the last comparison, for the certificates with small $a$, reported a difference, because the records contain the running time in the field `sec`. The comparison was changed to ignore this field (`compare_records.py`). The changed part was run separately, and gave no difference for all 270 and 616 records. The changed script was not run again from beginning to end.

## Files

| Path | Contents |
|---|---|
| `paper.md`, `METHOD.md` | the paper; the method of the certificates |
| `programs/rowcheck.py`, `setcheck.py`, `closure.py`, `closure2.py`, `verify.py` | Lemmas 6 and 7: the closed forms, the case lists, and the states obtained from the recurrence without the closed forms |
| `programs/machine.py`, `winner.py`, `classify.py`, `paper_check.py` | Section 5 and Theorem 1; the table for $k=4$ |
| `programs/odd_k.py` | odd $k$ in Corollary 2 |
| `programs/unik.py`, `unik_check.py`, `unik_lemma.py` | Theorem 3 |
| `programs/param.py`, `provefam.py`, `family.py`, `runfam.py`, `famcheck_lib.py` | the symbolic proofs for a region |
| `programs/replay.py`, `coversym.py`, `check_markers.py`, `famcheck.py`, `famctrl.py`, `summarize.py`, `compare_records.py` | the checks for Theorem 4, and the tables |
| `programs/prover.py`, `certlib.py`, `pairs.py`, `lp.c` | the certificates for single $a$ and $s$; `lp.c` computes the exact $(\ell,p)$ of one game |
| `data/fam_k*.jsonl` | the regions with the words $U$, $V$ (292 parts) |
| `data/proof_k8small.jsonl`, `data/proof_k10small.jsonl` | 270 and 616 certificates for small $a$ |
| `data/logs/` | saved outputs; `table_k*.txt` are the tables of $\ell$ and $p$ |
| `codex_checks/` | two programs of the reviewer (ANS-503) with their outputs, unchanged |
| `lean/` | the Lean files for Theorem 1 and parts of Corollary 2 and Theorem 3, and for Theorems 1 and 2 of AMR-2026-041; `lean/README.md` says what is proved and how to build |
| `SHA256SUMS` | check sums of all other files |

The programs that searched for the regions are not included. They are not needed to check the certificates.

## Changes to the programs after the reviews

The comments and the printed texts were translated into English. A comparison of the syntax trees, in which only the translated strings were masked, showed no other difference from the reviewed files; a changed copy of each file was reported as different. The object file of `lp.c` did not change. `run_all.sh`, `odd_k.py` and `compare_records.py` are new.
