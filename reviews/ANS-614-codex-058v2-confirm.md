# Confirmation review of AMR-2026-058, version 2

**Overall verdict: CORRECT.** The new English statements and proofs faithfully incorporate the reviewed results. The constant \(17\) in Theorem 8(a) is valid, and the connectedness remark is valid for RED:IC, the subject of Section 7. No unresolved mathematical gap was found.

The supplied runner completed with **exit status 0** and printed **`ALL CHECKS PASSED`**. The finite computational dependencies remain explicitly identified.

References below are to `paper.md` in the submitted version 2 unless another file is named.

| Requested item | Verdict |
|---|---|
| Theorem 3: all orders for \(d=4,5\) | **CORRECT**, computer-assisted |
| Theorem 7: exact RED threshold | **CORRECT**, with finite computational dependencies |
| Theorem 8(a): \(n_0(d)\le17d^2\) | **CORRECT** |
| Theorem 8(b): \(n_0(d)=\frac23d^2+O(d)\) | **CORRECT** |
| Admissible-threshold parity convention | **CORRECT** |
| Section 7: equality of connected and unrestricted RED thresholds | **CORRECT** |
| Lemmas 12 and 13; fixed-\(P\) application | **CORRECT** |
| The \(d=7,n=24\) example | **CORRECT** |
| Revised runner | **CORRECT; completed successfully** |
| Unchanged material and provenance documentation | **CORRECT**, with minor wording suggestions below |

## 1. Statements and inherited proofs

**Theorem 3, lines 48–64 — CORRECT.** Both tables agree with the reviewed small-order results. The construction and exhaustive-search argument in lines 130–140 supports the full statement.

The runner reproduced all **45 small-order cases**, verified their **31 existence certificates**, and obtained agreement with the separate enumeration of regular graphs in all **27 comparisons** for \(n\le10\). I also independently checked all 31 certificates directly from the code definitions; all are valid and connected.

**The threshold convention, line 66 — CORRECT.** Requiring \(n_0(d)\) itself to be even for odd \(d\) resolves the ambiguity identified in ANS-603. The nine displayed threshold values agree with Theorems 2 and 3.

**Theorem 7, line 68, with lines 191–205, 217 and 225–250 — CORRECT.** The RED obstruction, residue arithmetic, construction and exceptional small degrees faithfully reproduce the reviewed argument.

The sharper counting estimate in line 238 leaves only the following orders to finite verification:

| \(d\) | Detector counts | Orders |
|---:|---|---|
| 6 | \(7\le s\le10\) | \(20,\ldots,32\) |
| 7 | \(8\le s\le10\) | \(26,28,\ldots,36\) |
| 8 | \(s=9\) | \(35,\ldots,38\) |

These are **23 cases**. I generated them with the supplied constructor and verified every resulting graph using a separate predicate that reconstructs adjacency and checks simplicity, regularity, domination and every pairwise RED condition. All passed.

The reduced finite range is justified. The sufficient inequality in line 238 simplifies to
\[
(d-2)s>4d+6j+1.
\]
Using \(j\le\lfloor(d+1)/2\rfloor\), it holds from \(s=11,11,10,10\) for \(d=6,7,8,9\), respectively, and throughout \(s\ge d+1\) for \(d\ge10\).

**Theorem 8(b), lines 207–215 and 292–298 — CORRECT.** The lower obstruction and the upper construction retain the reviewed linear error term. The contradiction argument correctly replaces a uniform-density requirement by a subsequence with fixed limiting density \(P\).

## 2. The constant \(17\)

**Lines 260–276 — CORRECT.** Here is an independent verification of the numerical margins.

For \(d\ge6\), put \(s=F(d,n)\). The bounded-degree forbidden graph and the row sizes give
\[
\beta=3(d-1)+9=3d+6.
\]
In the second switching stage, conditions (i) and (ii), lines 273–274, exclude at most
\[
3(\beta+1)(d-1)+4(\beta+1)(d-1)
=7(3d+7)(d-1)
\]
memberships. These conditions prevent repeated entries and ensure that every newly created pair is permitted and previously unused. The preliminary removal of repeated entries excludes at most \(8(d-1)\) memberships, so the same sufficient bound covers both stages.

For DET:IC, allowing for the possible unpaired middle vertex,
\[
T\ge(d-3)s+2h\ge\left(d-\frac73\right)s.
\]
For ERR:IC, since \(e\le4\),
\[
T=(d-3)s+\frac32h-e
=\left(d-\frac{12}{5}\right)s-\frac25e
\ge\left(d-\frac{12}{5}\right)s-2.
\]
Thus both cases satisfy
\[
T\ge\left(d-\frac{12}{5}\right)s-2.
\]

At \(s\ge42d\), the margin over the required switching bound is at least
\[
\begin{aligned}
42d\left(d-\frac{12}{5}\right)-2
-7(3d+7)(d-1)
&=21d^2-\frac{644}{5}d+47\\
&>0\qquad(d\ge6).
\end{aligned}
\]
At \(d=6\) this margin is \(151/5>0\), and it increases thereafter.

It remains to obtain \(s\ge42d\) from the proposed order bound. For the two code types,
\[
42d\,\frac qp=
\begin{cases}
14d^2+\dfrac{49}{3}d,&\mathrm{DET},\\[2mm]
14d^2+\dfrac{42}{5}d,&\mathrm{ERR}.
\end{cases}
\]
Both are at most \(17d^2-1\) for \(d\ge6\). Therefore
\[
n\ge17d^2-1
\quad\Longrightarrow\quad
s\ge\frac{pn}{q}\ge42d.
\]

The remaining degrees lie in \(\{d-4,d-3,d-2\}\), have even sum, and satisfy the order requirement of Lemma 11. For example, \(q/p>2\) gives
\[
n-s\ge n/2-2\ge2(d-2)
\]
throughout this range. The graph is connected because \(H\) is connected and every non-detector meets \(S\).

The use of \(17d^2-1\) also handles the threshold convention: when \(d\) is odd, this number is even and is at most \(17d^2\). The cases \(d=3,4,5\) follow from line 66. Hence
\[
\boxed{n_0(d)\le17d^2}
\]
holds as stated for DET:IC and ERR:IC.

## 3. Connected RED thresholds

**Line 254 — CORRECT.** The reference to Section 5, Step 5, is sufficient; the following supplies the full argument.

Fix an order covered by the Proposition and choose a realization with the fewest connected components, retaining the constructed detector graph \(H\). Every component of \(H\) is a tree with at least three leaves.

Contract each such tree and delete edges between non-detectors. Every remaining non-detector has degree at least two. Every contracted tree also has degree at least two: its leaves alone supply at least \(3(d-1)\) incident edges.

Each component of this auxiliary multigraph therefore contains a cycle, possibly a pair of parallel edges. Expanding the contracted trees lifts such a cycle to the original graph. Consequently each original component has a detector–non-detector edge that is not a bridge.

If two original components remain, apply Lemma 5 to join them. This preserves simplicity, regularity, the RED code, its size, and \(H\), while decreasing the number of connected components—a contradiction.

The \(d=7,n=24\) example is connected because \(H\) is connected and every non-detector meets it. The cases \(d=3,4,5\) are supplied by Section 4. Thus the connected and unrestricted **RED** thresholds coincide.

This remark is correctly scoped to RED:IC in Section 7; it does not establish equality of the exact DET/ERR thresholds.

## 4. Lemmas 12 and 13 and the exceptional example

**Lemma 12, lines 278–284 — CORRECT.** The expanded proof contains the details requested in ANS-603:

- uniform concentration over the bounded-size sets;
- a positive quadratic supply of switching pairs for every \(u\ne v\);
- deficits of order \(s^{2/3}\);
- at most \(s^{5/3}\) switches;
- exclusion of only \(O(s^{11/12})=o(s)\) saturated helpers;
- an \(O(s^{3/4})=o(s)\) perturbation of each vertex neighbourhood.

The last estimate preserves every required common-neighbourhood count. Independence of the ordered-pair indicators is not necessary: the underlying independent edge variables have weights at most two.

**Lemma 13, lines 286–290 — CORRECT.** Both minimization arguments work. With \(D=m_0+C\), the excluded-edge estimate is sufficient because
\[
\frac{2(D+C+2)D}{sm_0/2}
=\frac{4(D+C+2)D}{sm_0}\longrightarrow0.
\]
This covers bounded \(m_0\) as well as \(m_0\to\infty\).

**Fixed \(P\), lines 292–298 — CORRECT.** The subsequence fixes \(P\) before the typicality parameters are selected. I checked the cited theorem again: its parameter range includes \(P=1\), and its divisibility conditions specialize to even vertex degrees and an edge count divisible by three. [GKLO, Theorem 1.1, arXiv:1611.06827v3](https://arxiv.org/pdf/1611.06827v3)

**The \(d=7,n=24\) example, line 252 — CORRECT.** I constructed it independently from the textual description, including the circulant and subdivided edge. The resulting graph is simple, connected and 7-regular, and its seven detectors satisfy every RED condition.

For precision, replace “every pair in \(S\) occurs once” by:

> Every two-element subset of \(S\) occurs exactly once as an entire vertex signature.

This distinguishes complete signatures from pairs contained within larger signatures.

## 5. Runner, unchanged material and documentation

**`run_checks.sh`, lines 3–13 — CORRECT.** Compilation targets are temporary, Python bytecode writing is disabled, the constituent checks enforce their failure counters, and the command chain propagates failures. The saved secondary-search output is explicitly distinguished from a fresh computation.

I ran the supplied script with its temporary directory located inside the working folder. It finished with exit status 0 and `ALL CHECKS PASSED`. Its output matched the submitted output exactly after removing this initial wrapper warning:
```text
nice: setpriority: Operation not permitted
```
The priority adjustment was refused, but the same launched wrapper continued into the runner. No alternative priority-setting method was attempted.

The completed run included:

| Check | Result |
|---|---|
| Small-order table and certificates | 45 cases; 31 codes; zero problems |
| Independent enumeration of regular graphs | 27 comparisons; zero problems |
| Necessary inequalities | 71 RED and 245 other codes; zero violations |
| Absorbed-slack construction | 1,725 cases; zero failures |
| RED construction ranges | 2,700, 705 and 1,653 cases; zero failures |
| RED orders with \(F(d,n)\le d\) | 22 cases; exactly the stated three successes |

The RED ranges overlap. These counts are **numerical checks over the stated ranges**, not counts of distinct instances or substitutes for the general proofs. The 22-minute `second.py` computation was **not rerun**; the runner checked its saved final line.

**Comparison with version 1 — CORRECT.** Direct comparison confirmed that the following are unchanged:

- Theorems 1 and 2;
- Sections 2 and 3, including Lemma 4;
- Lemma 5 and its proof;
- the construction and proof of Theorem 1(b), including Lemma 6;
- `data/graphs.json`;
- every program already present in version 1.

The added introductory sentence in Section 5 explains the new organization.

**Status, README and review provenance — CORRECT.** The status paragraph accurately separates the previous reviews from the two claims newly checked here. The ANS-595 editorial note and report are unchanged from version 1; its original report is preserved verbatim, and its stated original SHA-256 matches. ANS-603 and ANS-606 are verbatim copies of their original reports; neither has an appended editorial note.

One minor README refinement is advisable: at line 25, replace “with the same theorems” by “with the version 1 theorems,” to avoid suggesting that ANS-595 covered the new results.

All **27 outer-manifest entries** and **23 paper-manifest entries** matched their checksums before and after verification.

**Final assessment:** all requested mathematical items are **CORRECT**. The earlier runner execution gaps are resolved for this version. Only the two wording refinements identified above are recommended; neither changes a theorem or proof.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about version 2 of [AMR-2026-058](../papers/fault-tolerant-identifying-codes-orders/paper.md) as submitted, without the Lean files. After it, the two changes of wording that it suggests were made, and the Lean proof, the passages on it and the statements about this review were added to the text and to `README.md`; these additions were not reviewed. Version 3 extended the Lean proof and the passages on it, which this report does not cover either. The programs and the data were not changed. What the report says about the copies of ANS-595, ANS-603 and ANS-606 refers to the submitted files; in the published copies some words are replaced, as their notes say. The programs of the review are not included. The names of two folders and one word were replaced, and one word was removed; nothing else was changed. SHA-256 of the original report: `13d02f5d507564443f9dbe9c34e13c04d604ca462ca22e10a03f3f9536771164`.
