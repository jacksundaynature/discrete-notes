**REQ-461 — confirmation report**

**Verdict: CORRECT, with one local proof-text correction and two minor editorial edits.** Theorem 2 has the stated sharp order
\[
N\log4-\log h^-_{N+1}
=\Theta\!\left(N^{3/5}(\log N)^{-2/5}\right).
\]
The 106-leaf conclusion is supported by exact computation. The broader claims through 143 leaves retain their stated limitation: their minimum values have not been independently reproduced.

Line references below refer to the frozen `paper.md` and `README.md`.

**1. Section 3 against SHARP.md and ANS-444**

| Location in `paper.md` | Verdict | Confirmation |
|---|---|---|
| 113–135: chain estimates and elementary lower bound | **CORRECT** | Formulas (3)–(5), including the constant \(1/4\), are valid. |
| 145–180: Lemma 5 | **CORRECT after the local correction below** | The cross-product argument avoids zero denominators. The word correspondence, FKG application, and hypergeometric estimate give \(23/54>2/5\). |
| 184–195: constants and initial sizes | **CORRECT** | The explicit condition on \(n_0\) is sufficient and independent of the later constants. \(Q=40\), \(A=2n_0\), and \(C_0=4QA\) work. |
| 197–217: shifted chains and induction | **CORRECT** | The normalization and indices agree with SHARP.md. Lemma 5 applies because \(m-1\ge q\ge n_0\) and \(t(q)\le\sqrt q/100\). |
| 219: chain-factor comparison | **CORRECT** | The transcription correctly distinguishes \(\rho_l\le R_l\) from the decreasing sequence \(R_l\). |
| 221–233: Cases 1–3 | **CORRECT** | The small-\(p\) case handles \(p=1\); the large-allowance case works; \(40/12>(5/2)e^{1/4}\). |
| 235–242: Case 4 | **CORRECT** | The two logarithmic bounds supply a surplus of at least \(1/2\) on each selected index. The explicit \(n_0\) condition absorbs \(R'\le16/7\). |
| 244–246: Corollary 7 | **CORRECT** | Apply (10) with \(p=n\) and \(\kappa=t(n)\), after treating the initial sizes. |
| 250–269: shallow-vertex cut and summation | **CORRECT** | The component allowances are \(d_v+1\). The bound involving \(d2^d\) produces precisely the logarithmic correction claimed. |

The specified ANS-444 repairs have therefore been incorporated.

There is one remaining inaccurate sentence at **line 153**:

> “if its entry at \((k,i')\) is \(1\), then all four entries are \(1\).”

**WRONG as written:** take \(k=1\), \(k'=2\), \(i=1\), \(i'=2\). The entry at \((k,i')\) is \(1\), but the entries in column \(i=1\) are zero. The kernel is nevertheless TP2.

Replace line 153 by:

> Write \(K(k,i)=\mathbf1_{\{2\le i\le k+1\}}\). For \(k<k'\) and \(i<i'\), if \(K(k,i')K(k',i)=1\), then \(2\le i<i'\le k+1\), so all four entries are \(1\). Otherwise this product is zero. Thus every ordered \(2\times2\) minor of \(K\) is nonnegative. By Cauchy–Binet, \(W_r=K^r\) has the same property; the products may be restricted to finite index sets because only finitely many states are reachable in \(r\) steps.

Retain lines 154–160 unchanged.

The FKG hypotheses are satisfied: fixed-content height paths form a finite distributive lattice under pointwise minimum and maximum; uniform weights satisfy log-supermodularity with equality; both events are increasing. This matches the [finite-lattice FKG statement](https://encyclopediaofmath.org/wiki/FKG_inequality).

**2. The 106-leaf paragraph and computations beyond 72 leaves**

**CORRECT — exact computation with a completeness argument.** A separate short evaluator reproduced
\[
\begin{aligned}
B_{T_{49}}(2)&=41777283377618176517388800,\\
B_{T_{55}}(2)&=98741761308220275334495992320.
\end{aligned}
\]
The budget search reproduced
\[
G(52)=2034734170336329013529400000:
\]
it returned one tree at this budget and none at one less.

The witness comparison is exactly
\[
\frac{B_{T_{49}}(2)B_{T_{55}}(2)}{G(52)^2}
=
\frac{5772366753928785094336}
     {5793329205636276796875}<1.
\]
Every balanced root split of a 106-leaf tree is \(52|52\) in internal vertices and therefore has at least \(G(52)^2\) histories. The displayed \(49|55\) witness has fewer. Consequently **every minimizer at 106 leaves has an unbalanced root split**. No certification of the global minimum at 106 leaves, or of \(G(49)\) and \(G(55)\), is required.

The evidence levels are correctly distinguished:

| Claim | Status confirmed in this review |
|---|---|
| No balanced root split at 106 leaves | Exact witness evaluation and budget certification rerun; conclusion supported. |
| Corresponding conclusion at 108 leaves | Budget certification of \(G(53)\) and witness comparison rerun; conclusion supported. |
| Some minimizer is balanced at its branchings for every \(4\le m\le105\) | Reproduced from the supplied \(G\)-values and recorded trees; the underlying larger-size minima remain from one implementation. |
| Unbalanced-root intervals \(106\!:\!113\) and \(123\!:\!131\), through 143 leaves | Reproduced from the supplied data; no independent certification of all underlying minima. |
| Log-convexity failures at \(53,54,61,62,77,86,87\) | Exact arithmetic reproduced from the supplied data. |
| Normalized deficits at \(N=80,142\) | Arithmetic reproduced; those minima were not independently certified. |

Reevaluating an attaining tree establishes its value, not its optimality. The existing qualifications in Section 6 and the README preserve this distinction.

**3. Program reruns**

All four requested programs exited successfully, and every output was **byte-identical** to its corresponding file in `data/`.

| Command | Result |
|---|---|
| `python3 check_proofs.py` | All 17 check lines reported success and all 17 broken controls failed as intended; normalized deficits matched. |
| `python3 minima.py 20 46` | Enumeration, pruned minima, overlap agreement, and the 13-leaf broken control matched. All 45 printed minimum-table rows in the paper agreed. |
| `python3 shape.py ../data/g_values.txt` | All 141 recorded trees had their stated sizes and values; every saved structural and arithmetic result matched. |
| `python3 certify_g.py` | For \(n=13,52,53\), one tree at the proposed minimum and none at one less, matching all three saved lines. |

All **11 SHA-256 entries** in the README matched the frozen files. `budget_search.py` is byte-identical to the REQ-419 program. `g_values.cpp` is byte-identical to the earlier submitted copy; I did **not** rerun the C++ search.

The finite proof checks remain numerical evidence, not ingredients in the proofs. In particular, the Cases 3–4 checks sample allowances at nine sizes; they do not exhaust those allowance ranges. At all nine sampled sizes, the floating-point threshold calculation agreed with an exact integer calculation.

**4. Abstract, README, and exact editorial edits**

The abstract’s mathematical claims are **CORRECT**. It appropriately distinguishes the certified 106-leaf obstruction from the computation for 4–105 leaves. The README also distinguishes proofs, computations, and unreproduced larger-size minima. Neither requires weakening its mathematical claims.

Two minor editorial corrections:

1. **`paper.md:3` — version label.** Replace:
   > `2026-12-24 (version 1)`

   with:
   > `2026-12-24 (version 2)`

2. **`paper.md:456` — reference title.** Replace reference 7 with:
   > 7. C. M. Fortuin, P. W. Kasteleyn and J. Ginibre, Correlation inequalities on some partially ordered sets, *Comm. Math. Phys.* 22 (1971), 89–103. doi:10.1007/BF01651330.

   The title uses “on,” as recorded in the [bibliographic entry](https://jglobal.jst.go.jp/en/detail?JGLOBAL_ID=201602000038040453).

For a release incorporating this report, replace **README line 21** with:

> ANS-421 reviewed an earlier combined draft whose lower bound for the minimum was weaker by a logarithmic factor. ANS-444 reviewed the present sharp bound as a separate note. ANS-461 confirmed its English transcription, subject to a local correction to the TP2 explanation in Lemma 5, and reran all four Python programs with outputs identical to the saved data. It also confirmed the 106-leaf witness and reran the budget certification of G(52). The remaining larger-size minimum values have not been independently reproduced.

The historical status and provenance sentences can then cite this confirmation without implying that all computations through 143 leaves received independent certification.

**Limits.** This was a confirmation review, with no novelty claim or broader literature survey. The external lookup concerned FKG and its bibliography. Direct primary-paper links were inaccessible; the theorem statement was verified from the accessible reference above. Convergence of the normalized deficit and the general exact minimizing shape remain unresolved.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about version 2 of [AMR-2026-025](../papers/min-coalescent-histories/paper.md) before its last changes. The replacement for line 153, the two editorial corrections and the replacement for the README are made; the replacement for the README has the added words that the correction has been made. The changes made after the report are listed in the section on provenance of the paper. Version 1 was not published separately. `SHARP.md` is the working note of ANS-444. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `b8c35a39e53922650842bab1c50fa7890e027a7d4e3486e42e0abaff76c108e1`.
