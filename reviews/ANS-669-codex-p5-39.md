# ANS-669 — Referee report

**Overall verdict: \(P_5(4)\le39\) is justified as a computer-assisted result at the stated trust level.** I found no error in the new mathematical reductions or encodings. Independent enumeration confirms complete coverage, and regeneration reproduces **all 90 recorded formula hashes**. However, I did **not** replay any LRAT verification. One memory-reporting sentence needs qualification.

References below are relative to the folder of the note.

| Requested item | Verdict |
|---|---|
| 1. Lemma 5 and `cases.py` | **PROVED** for the submitted applications. |
| 2. Lemma 6 and `alltypes.py` | **PROVED** for the submitted applications. |
| 3. Exact counters in `halfsat.py` | **PROVED**, with additional exhaustive numerical checks. |
| 4. Completeness and exclusion order | **PROVED** as a finite reduction; independently audited records support every required exclusion. |
| 5. Formula regeneration and certificate replay | **PROVED** that all 90 regenerated hashes match; **GAP in independent certificate replay**, owing to the execution restriction described below. |
| 6. Shape-free verification at 40 leaves | **PROVED** as a reduction; all seven regenerated hashes match. Certificates were not replayed. |
| 7. Final conclusion and stated limitations | **Supported as a computer-assisted result.** Minor **GAP** in the scope of the reported memory maximum. |

Here **PROVED** denotes the mathematical or encoding argument. Executed finite checks are identified as **numerical**. Successful certificate executions reported by the author are distinguished from executions performed during this review.

## 1. Lemma 5 and `cases.py`

**PROVED.** The argument at `note.md:105–109` is valid.

Permuting the four orders preserves the absence of a common quartet. Thus, if an actual configuration has an order whose type belongs to an excluded set \(W\), moving that order to the first position contradicts exclusion of \(W\) in the first order.

To exclude an entire orbit by testing one representative, the additional operations are also valid:

- Independently reversing an order preserves its caterpillar and all relevant quartet separations.
- Exchanging classes of equal sizes preserves the problem.
- Relabeling leaves within each class makes their labels increase in the first order.

For total size \(n\), reversal transforms a profile by
\[
v^{\mathrm{rev}}(t)=\mathrm{size}-v(n-t).
\]
For \(n=39\), the ranks are closed under this operation:
\[
16\leftrightarrow23,\qquad19\leftrightarrow20.
\]
The implementation at `cases.py:19–27` uses exactly this transformation and permits a class permutation only when it preserves the class sizes.

The case units at `cases.py:35–40` are correct. With labels increasing within each class, requiring every last selected leaf to precede every first unselected leaf makes the specified union of class prefixes exactly the first \(t\) leaves.

The clause at `cases.py:43–50` correctly negates an exact type. Writing \(g_j\) for “count at least \(j\),” the negation of count \(d\) is
\[
\neg g_d\ \lor\ g_{d+1},
\]
with the nonexistent endpoint literals omitted.

Sequential exclusion is sound by induction. Each later formula forbids only orbits already excluded by earlier verified formulas. Timeouts contribute no exclusion; `cases.py:72` adds a type to `done` only after both `UNSAT` and `VERIFIED`.

The normalizations are compatible. After choosing the first-order representative and relabeling within classes, each remaining order can be reversed to put leaf \(0\) before leaf \(n-1\). Such reversal preserves every forbidden orbit.

Some selected halving-cut lists are themselves asymmetric. This causes no problem: the symmetry argument concerns actual configurations, which satisfy (H) at **every** cut. It does not require arbitrary satisfying assignments of the selected-cut relaxation to be symmetry invariant.

## 2. Lemma 6 and `alltypes.py`

**PROVED.** The argument at `note.md:111–115` is correct.

Independently reverse each order to its chosen type representative, then permute the orders to sort their representative indices. Finally, relabel within classes according to the resulting first order.

This also explains both normalization questions:

- **Orders 2–4 must have free directions.** Their reversals have already been used to choose type representatives; additionally imposing “leaf \(0\) before leaf \(n-1\)” could lose configurations.
- **Order 1 may also be reversed.** Its increasing-label convention can subsequently be restored by relabeling within each class.

`FREE=1` correctly removes the direction units at `halfsat.py:33–34`. The retained within-class units at lines 30–31 are harmless.

At `alltypes.py:16–25`, the counter units impose the exact type in every order. The additional first-order boundary units agree with that type and the within-class label convention.

**Numerical:** independent enumeration gives the two surviving reversal orbits
\[
\{9,34\},\qquad \{14,21\}.
\]
The representatives agree with `note.md:131–132`. All class sizes are distinct here, so no additional class exchanges occur.

Consequently, the complete multiset list is
\[
(9,9,9,9),\quad
(9,9,9,14),\quad
(9,9,14,14),\quad
(9,14,14,14),\quad
(14,14,14,14).
\]
These are exactly the five verified records in `data/last.txt:1–5`. Their order in that file is immaterial.

## 3. Exact counters in `halfsat.py`

**PROVED.** Lines 95–110 encode exact threshold predicates.

For the next input literal \(l\), let \(U\) mean “at least \(j+1\) among the preceding inputs” and \(D\) mean “at least \(j\) among them.” The clauses at lines 105–108 express
\[
N_j\iff U\lor(D\land l).
\]
At the lower boundary, \(D\) is implicitly true; at the upper boundary, the unavailable \(U\) is implicitly false. Thus the boundary cases are correct as well.

Induction over the inputs proves that the final array entry with Python index \(j-1\) means exactly “at least \(j\) leaves of class \(z\) in the rank-\(t\) prefix of order \(i\).” That prefix contains the first \(t\) leaves.

These new predicates have **both** implication directions, as required when their positive and negative literals are used to specify exact counts. They differ appropriately from the older one-way `atleast` gadget.

**Numerical checks performed:**

- Executed the actual new counter block on every Boolean input vector of lengths **1–7**, totaling **254 vectors**.
- Unit propagation uniquely determined every auxiliary variable and produced the correct threshold values in every case.
- Executed the actual `cases.py` and `alltypes.py` type-clause functions on all **60** class words of sizes \((3,2,1)\), testing **24** profiles and **1,440** word/profile pairs. Case units, negated-case clauses, and all-order type units agreed exactly with direct prefix counts.

## 4. Completeness of the records

**PROVED as a finite reduction; numerical audit passed.**

I wrote an independent audit using successive block distributions to enumerate prefix profiles. I did not rely on executing `check_records.py`.

The complete sorted triple list is
\[
\begin{gathered}
(16,16,7),(16,15,8),(16,14,9),(16,13,10),(16,12,11),\\
(15,15,9),(15,14,10),(15,13,11),(15,12,12),\\
(14,14,11),(14,13,12),(13,13,13).
\end{gathered}
\]

The nine plain exclusions cover exactly the nine triples outside the three split cases.

| Split triple | Raw profiles | Symmetry orbits | Verified representative exclusions | Remaining orbits |
|---|---:|---:|---:|---|
| \((16,12,11)\) | 26 | 14 | 14 | None |
| \((15,13,11)\) | 74 | 37 | 35 | 9 and 14 |
| \((15,12,12)\) | 86 | 24 | 24 | None |

These independently generated lists agree with all three frozen `list39_*.txt` files, including their image annotations.

For every attempted type row, the audit checked its profile and verified that every listed forbidden representative had a successful `UNSAT checker VERIFIED` record **earlier in the same exclusion chain**. No circular dependency was found. In particular, the final exclusion of type 11 at `data/n39_15_13_11.txt:59` uses previously verified exclusions; neither surviving orbit is assumed excluded.

Each cover formula excludes **every raw profile**, rather than merely every representative (`cases.py:64`). Thus a first-order profile is covered by an excluded orbit whenever all its representatives have been excluded.

The total is exactly
\[
9+14+35+24+3+5=90
\]
distinct recorded formula hashes.

Additional numerical checks:

- All **68** manifest entries match their SHA-256 values.
- Removing any one of the **90 successful records** makes the independent audit reject.
- Moving the final type-11 exclusion ahead of its dependencies makes it reject.

The recorded successful-run times reproduce the table at `note.md:119–127`:

| Group | Formulas | Recorded total |
|---|---:|---:|
| Plain exclusions | 9 | 139 s |
| \((16,12,11)\) types | 14 | 299 s |
| \((15,13,11)\) types | 35 | 1167 s |
| \((15,12,12)\) types | 24 | 1438 s |
| Covers | 3 | 28 s |
| Final multisets | 5 | 128 s |
| **Total** | **90** | **3199 s** |

These are author-recorded measurements for the successful runs, not fresh solver measurements.

## 5. Regeneration and certificate verification

**Numerical: all 90 formula hashes were independently reproduced.**

I used the submitted `halfsat.py` to generate the base formulas, but independently constructed the appended case, orbit-exclusion, cover, and all-order type clauses. Every resulting full SHA-256 matched its recorded value.

This includes the suggested representative categories:

| Regenerated formula | Matching SHA-256 prefix |
|---|---|
| Plain \((16,15,8)\) | `11bb7e02bcdd1e5c` |
| Cover \((16,12,11)\) | `a0bcc07841698e0e` |
| Final successful type 11 of \((15,13,11)\), with 34 prior exclusions | `21cb196908438af9` |
| Final multiset \((9,9,14,14)\) | `da6e83ad6a8a5174` |

**GAP in fresh certificate replay:** no LRAT certificate was regenerated or checked during this review.

CaDiCaL 2.1.2 was available, and the supplied checker compiled successfully. However, the required priority-setting command reported:

```text
nice: setpriority: Operation not permitted
```

I stopped the heavy solver-replay line rather than bypassing that restriction. Therefore:

- Fresh solver searches: **0**.
- Fresh certificate verifications, with either checker: **0**.
- Fresh solving/checking time and peak-memory measurements: **not applicable**.
- No independent third-party checker verification was completed.

The 90 author-recorded `VERIFIED` executions remain the computational evidence for UNSAT. Matching hashes verifies reconstruction of their inputs; it does not replace certificate checking.

## 6. Section 4: the two shape-free 40-leaf cases

**PROVED as a reduction, with matching numerical reconstruction.**

The first method described at `note.md:76` uses `halfsat.py` and `cases.py`. It imposes neither the L/M/U shape nor the quadrant equalities from Lemma 3.

Independent enumeration and record checking give:

| Triple | Raw profiles | Orbits | Type formulas | Cover formulas |
|---|---:|---:|---:|---:|
| \((16,13,11)\) | 4 | 2 | 2 | 1 |
| \((16,12,12)\) | 5 | 3 | 3 | 1 |

The sequential dependencies are valid, and all **seven** regenerated formula hashes match `data/n40_16_13_11.txt` and `data/n40_16_12_12.txt`.

Thus this method removes dependence on the **structural conclusions** of Lemma 3. As `note.md:79` correctly states, it still uses the earlier conclusion that one branch has size 16 to obtain the five-triple list.

The recorded totals of **32 s** and **104 s** agree with the logs. These seven certificates were not replayed.

## 7. Final conclusion, limitations, and correction

The combination of the inherited tree reduction, Lemmas 5–6, the complete encodings, and the 90 recorded successful certificate checks supports
\[
\boxed{34\le P_5(4)\le39}
\]
as a **computer-assisted result** under the disclosed trust assumptions. I found no missing triple, type orbit, multiset, or exclusion dependency.

The principal limitations are stated correctly:

- The custom checker and formula generators are not formally verified.
- The certificates were not retained.
- No 39-leaf positive control is supplied.
- The 38-leaf exploration does not establish a bound at 38.
- No novelty claim is made.

I did not independently verify the reported literature searches, rerun the solver-based positive controls, recheck the inherited lower bound, or repeat the mathematical material explicitly excluded from this review.

**Minor documentation GAP — `note.md:136`.** The statement reporting maximum memory as solver **3.00 GB**, checker **0.41 GB** needs the qualification **“among the 90 successfully verified runs.”** For those runs, the logged maxima are **2,996,960 KB** and **412,240 KB**, respectively.

Across unsuccessful attempts as well, the logs contain larger values:

- Solver: **3,061,120 KB**, `data/n39_plain.txt:5`.
- Checker: **779,504 KB**, `data/n39_15_12_12.txt:41`.

The guard at `programs/run.sh:5–7` samples every 0.5 seconds and terminates after observing an excess; it does not establish a strict instantaneous memory ceiling. This wording issue does not affect the mathematical conclusion.

The review programs and logs are retained in the task workspace: `audit.py`, `reproduce.py`, `rehash40.py`, `counter_checks.py`, `unit_checks.py`, and `negative_checks.py`, together with their corresponding logs.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about the third draft of a working note in Japanese, `note.md`; the first draft is the subject of [ANS-665](ANS-665-codex-p5-40.md). The note is not included; the line numbers refer to it. Its result P_5(4) ≤ 39 is Theorem 5 of version 4 of [AMR-2026-068](../papers/common-quartets-caterpillars-and-a-tree/paper.md), with the proof in Section 10. Lemmas 5 and 6 of the note are Lemmas 7 and 8 of the paper, and condition (H) is Lemma 6. The records and the programs `halfsat.py`, `cases.py`, `alltypes.py` and `check_records.py` are, unchanged, in `data/p5` and `programs/p5`. The part about 40 leaves (item 6) is not in the paper. The sentence about the largest memory was corrected as the report asks. The report states that no LRAT proof was verified in the review; this is also stated in the paper. The programs and logs of the review are not included. In the title the request number was replaced by the number of the report, and the name of an internal folder was replaced; nothing else was changed. SHA-256 of the original report: `3d98de67e2c3d847f3343c244a45d854175d9cae835098b6be99d7193b2c455f`.
