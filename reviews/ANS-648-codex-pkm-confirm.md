**Confirmation review for ANS-648**

**Verdict: PROVED as a computer-assisted result.** The certificate gap identified in ANS-646 is now closed. The reviewed mathematical reduction, the complete certificate-verification records, and the reruns below justify
\[
\boxed{P_4(4)=19}.
\]

This conclusion uses a separate, unformalized certificate checker. I regenerated and hash-checked every recorded CNF, reran certificate generation and verification on eight representative CNFs, and checked three regenerated certificates with a second implementation. I did **not** repeat all 52 certificate computations.

References below are to the folder of the frozen note. The reviewed `note.md` has SHA-256
`ad9910575e5a36c68cc9b3ee13f3cb9a8a2d5aff454102c23d46bc4a2f14eb3f`.

| Requested item | Verdict |
|---|---|
| LRAT checker | **PROVED sound for its supported RUP-only subset**, under ordinary implementation and execution assumptions. |
| Execution script | Correctly connects solver and checker, but has a **failure-reporting defect**: its exit status alone does not establish verification. |
| New 52-CNF reduction | **PROVED.** It removes the previous symmetry reductions of the case split. |
| Five requested wording changes | **Addressed correctly.** Two further precision points are described below. |
| \(P_4(4)=19\) | **PROVED as a computer-assisted result.** |

**1. Certificate checker and execution script**

The logical checking procedure in `programs/lratcheck.cpp:14–26` is sound.

For an added clause \(D\), line 21 assumes every literal of \(D\) false. If these assumptions contradict one another, \(D\) is tautological and therefore valid. Otherwise, lines 22–23 inspect the hinted active clauses:

- Literals whose negations have been assigned true are discarded.
- If no literal remains, the assumptions yield a conflict.
- If exactly one distinct literal remains, propagating it is valid.
- Otherwise, the checker rejects that hint.

The duplicate-literal counting can overcount repeated literals separated by other literals, causing rejection of some acceptable steps. It cannot mistake two distinct remaining literals for one, so this does not create false acceptance. A satisfied clause can similarly cause unnecessary rejection; an accepted propagation remains sound.

Consequently, acceptance of an addition establishes that the current clause database entails \(D\). Inductively, every active clause is entailed by the original CNF. Deletions at line 18 preserve this invariant, and deleted clauses cannot subsequently be used as hints. Negative hints are explicitly refused at line 20, so no unchecked RAT inference is admitted.

The success path at line 25 requires a checked derivation of the empty clause. Ignoring the remaining proof suffix after that derivation is harmless: an already verified contradictory prefix establishes UNSAT.

Thus this is a **sound restricted checker**, rather than a complete implementation of every LRAT inference or input-format convention. The argument concerns the supplied, well-formed generated inputs; it is not a formal verification of the C++ implementation.

`programs/run_lrat.sh:4–7` correctly streams the proof through a named pipe into a checker that reads the CNF independently. However, line 6 does not preserve a failed checker status as the script’s final status, and line 7 prints its summary regardless.

**Numerical control:** I supplied a satisfiable CNF. The script printed

```text
cadical: s SATISFIABLE | checker: NOT VERIFIED: no empty clause
```

but exited with status 0. Therefore, **successful script termination alone is insufficient**. The explicit `checker: VERIFIED` output must be checked. Every frozen verification record has that output, so this defect does not invalidate the reported results. Propagating failures would improve future automation.

**2. Certificate identities and actual reruns**

I regenerated the formulas from the frozen programs and matched **every recorded SHA-256**:

| Record file | Entries regenerated and matched |
|---|---:|
| `data/lrat.txt` | 23 |
| `data/lrat2.txt` | 50 |

The final 52-CNF collection uses all 50 entries of `lrat2.txt` plus `k3_8_7_4` and `k3_7_7_5` from `lrat.txt`. Thus 50 new record entries are consistent with a final collection of 52.

Using CaDiCaL 2.1.2 and a freshly compiled copy of the frozen checker, I regenerated and verified certificates for:

| CNF | Checked clause additions | Result |
|---|---:|---|
| `cover766` | 5,516 | **VERIFIED** |
| `cover865` | 44,035 | **VERIFIED** |
| `k3_8_8_3` | 52,575 | **VERIFIED** |
| `a766_ABBCC` | 413,610 | **VERIFIED** |
| `a865_44_34` | 582,282 | **VERIFIED** |
| `a865_43_43_CBB_B` | 1,113,745 | **VERIFIED** |
| `k3_8_7_4` | 1,462,681 | **VERIFIED** |
| `k3_7_7_5` | 867,366 | **VERIFIED** |

These runs exercise original cases, newly included cases, both coverage formulas, and the tree-free \((8,8,3)\) formula. In particular, `a766_ABBCC` is byte-identical to the original `c766_ABBCC`.

I retained the regenerated certificates for `cover766`, `cover865`, and `k3_8_8_3` and independently checked them using a separate Python implementation based on signed sets and explicit assignments. **All three passed**, with the addition counts shown above.

**3. Meaning of the mutation controls**

The control in `note.md:64` meaningfully tests whether the checker actually uses the hints and requires a conflict. It is limited evidence about one proof, rather than a soundness argument for the checker.

For the available saved nine-addition small proof, I independently established:

- The unmodified proof is accepted.
- All **48 distinct single-hint deletions** are rejected.
- Seventeen targeted controls behave as expected, covering valid propagation, deletion, reuse of a deleted ID, tautological additions, missing conflicts, missing empty clauses, invalid hints, and refused RAT steps.
- All **124** attempted empty-clause certificates formed from hint sequences of length at most four for four satisfiable two-variable formulas are rejected.

The frozen package does not preserve the mutation harness or exact list behind the reported 200 trials. I therefore do not independently confirm that exact trial history. For the available small proof, there are only 48 distinct single-hint removal locations; if that was the input used, 200 trials necessarily repeated locations.

**Wording correction:** replace “200 ways” with “200 single-hint-deletion trials,” unless 200 distinct mutations can be documented. Also, deleting a redundant hint can leave a valid certificate; rejection of every conceivable hint deletion is not a general requirement of a sound checker.

**4. The new exhaustive case split**

**PROVED.** The construction in `programs/all_cases.py:13–33` covers the required cases without identifying cases by reversal or exchange of equal-sized classes.

For \((7,6,6)\), the skeleton condition forces the threshold class to be \(A\), the size-seven class. Before its fifth leaf there must be four leaves of each other class; backward reading gives four of each after its third leaf. Hence the relevant middle leaves are exactly
\[
A_4,\ B_3,\ B_4,\ C_3,\ C_4.
\]
Their class words are all
\[
\frac{5!}{2!\,2!}=30
\]
permutations of \(ABBCC\). Lines 14–15 include all 30, with the correct label assignments.

For \((8,6,5)\), the threshold class is again \(A\). The forward and backward count pairs each belong to
\[
\{(4,4),(4,3),(3,4)\}.
\]
Lines 17–24 include all nine ordered pairs of these choices. The special pair `43_43` is replaced by nine children: all three middle words \(BBC,BCB,CBB\), each combined with all three possible first-leaf colors. Thus there are
\[
8+3\cdot3=17
\]
terminal cases. The comparisons at lines 20–22 correctly fix the forward and backward counts; lines 25–26 correctly express the refinements.

The coverage formulas are also correct. For base formula \(F\) and cases \(U_j\), each expressed as a conjunction of literals, lines 29–33 construct
\[
F\land\bigwedge_j\neg U_j.
\]
UNSAT therefore establishes that every model of \(F\) belongs to at least one generated case. UNSAT of every case formula then establishes UNSAT of \(F\).

**Numerical checks:** I verified that every case formula consists of its base plus the intended unit clauses, and that each coverage formula contains exactly the negations of all corresponding cases. I also checked:

- All 30 relevant labelled middle orders for \((7,6,6)\): each satisfies exactly one case.
- All 168,168 relevant orders of \(A_1,A_4,A_5\) and the complete \(B,C\) chains for \((8,6,5)\): the 3,104 satisfying the count restrictions each satisfy exactly one case.

The final count is therefore
\[
3+30+17+2=52.
\]

The new `k3_8_8_3` is generated by `sat3col_skel.py`; it contains the order, separation and skeleton constraints, without the rooted-tree encoding. Its UNSAT certificate passed both checking implementations. Thus the previous tree-dependent treatment of this case is unnecessary.

One wording qualification remains: `note.md:29` says “no symmetry is used.” The base encoding still sorts labels within each class in order 1 and normalizes the orientation of the other orders (`sat3col_skel.py:35–37`). Those normalizations were already justified in ANS-646. The precise replacement is:

> No symmetry reduction is used in the case split; the previously justified label and orientation normalizations remain.

This is a precision correction, not a gap in Theorem C.

**5. The five changes requested in ANS-646**

| Requested change | Location | Assessment |
|---|---|---|
| Explicit rooting convention | `note.md:47` | **CORRECT:** subdivide an edge to root a substitution block; root a singleton at itself. |
| Explain the skeleton implication at \(n=19\) | `note.md:28` | **CORRECT:** it invokes the remaining two-order halving argument without assuming \(n\ge5q+1\). |
| Distinguish size cases from CNF instances | `note.md:27–38` | **CORRECT:** five size cases, 52 final CNFs, and a separate description of the original 23. |
| State the verification status accurately | `note.md:24,37–38` | **CORRECT:** separate certificate checking is now documented, and the checker’s lack of formal verification remains explicit. |
| Distinguish \(x_q\) from the threshold lower bound | `note.md:45` | **CORRECT:** \(x_q=2q+3\), while \(P_k(4)\ge2q+4\). |

The previously established 18-leaf witness gives \(P_4(4)\ge19\). The reviewed reduction and certified exhaustive upper-bound computation give \(P_4(4)\le19\). **The equality is justified.** The wrapper-status defect and the two wording refinements above do not reopen the mathematical or certificate-soundness gap.

Reproduction materials are retained in the designated working folder: `audit.py`, `audit.log`, `rerun.log`, `checker_tests.py`, `checker_tests.log`, and `manifest52.txt`.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a second draft of [AMR-2026-068](../papers/common-quartets-caterpillars-and-a-tree/paper.md), also a working note in Japanese, `note.md`. The note is not included; the line numbers refer to it. Theorem C is Theorem 3 of the paper, and ANS-646 is the [report on the first draft](ANS-646-codex-pkm-note.md). The records of the 52 formulas from `lrat.txt` and `lrat2.txt` are now together in `data/lrat.txt`, in part with other names. The script `run_lrat.sh` was replaced by `verify_cases.sh`, which ends with an error if a proof is not verified, and the test of the checker is now `check_checker.py`, which makes the 48 different deletions of one hint. The two corrections of the wording are made in the paper. The programs and logs of the review are not included. In the title the request number was replaced by the number of the report, the name of an internal folder was replaced, and the links to six working files were replaced by their names; nothing else was changed. SHA-256 of the original report: `babee48de4d40655034e30a7ccf0614fd7cc436f5011b90056c903fc6b187145`.
