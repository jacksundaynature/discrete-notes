# ANS-720 — Review of AMR-2026-078, version 2 candidate

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of version 2 of [AMR-2026-078](../papers/subtraction-games-kink-overlaps/paper.md) that was not published; the numbers of lines, sections and statements refer to that draft. Version 2 has another proof (see [ANS-726](ANS-726-codex-height.md)), and from the new parts of the draft it keeps only Theorem 10 and Corollary 11, which are Theorem 5 and Corollary 6 there. The table that counted classes twice is replaced by a new one. The programs of the reviewer are not included. In this copy a request number in Section 8 is replaced by the number of the report, and the links to five files that are not included are removed; nothing else was changed. SHA-256 of the original report: `818c913ad4f5221706392e5af4cc0ada064cf86daeb573f1d5142553c0ec1fba`.

**Overall verdict: the new mathematical results are PROVED, relative to the cited results from the earlier reports. The candidate NEEDS FIX because the coverage table double-counts classes.**

The reduction from **116 uncovered classes to 2** reproduces. The correct disjoint additional contributions of Corollary 9(i) and 9(ii) are **112 and 2**, respectively, rather than the table’s 385 and 11.

Line references below refer to the frozen `paper.md`, unless another file is named.

## 1. Verdicts

| Item | Verdict | References |
|---|---|---|
| Theorem 7 and inequality (4) | **PROVED** | Lines 332–338 |
| Lemmas 5.1–5.3 | **PROVED** | Lines 340–356 |
| Definition of \(W(x)\) | **ADEQUATE** | Lines 66–77 |
| Inequality (5), including \(D_t\) | **PROVED** | Lines 358–382 |
| Final allocation of terms in Theorem 8 | **PROVED** | Lines 384–396 |
| Theorem 8 with the corrected \(\omega\) | **PROVED** | Lines 75, 358–396 |
| Corollary 9 | **PROVED** | Lines 79, 398 |
| Theorem 10, including the substitution into AMR-2026-048 | **PROVED** | Lines 402–416 |
| Corollary 11 | **PROVED** | Lines 418 |
| Reduction from 116 uncovered classes to 2 | **ADEQUATE — reproduced numerically** | Lines 91–112 |
| Coverage table as a disjoint partition | **FALSE as printed; NEEDS FIX** | Lines 93–101 |
| Reported undetected mutation | **ADEQUATE as a finite observation** | Line 428 |
| General omission of the corresponding terms | **GAP if proposed as a strengthening** | No proof of that strengthening was established |

No counterexample to a stated mathematical inequality was found.

## 2. Inequality (5) and the final accounting in Theorem 8

### Inequality (5): PROVED

Freeze the kinds of the surviving backward kinks during a transition, and denote the resulting next potential by \(\Pi'_{t+1}\). A surviving left-hand B can change from the first kind to the second kind, but cannot change in the opposite direction: no new reversed P appears between it and \(x\), and a reversed P does not cross the zero path.

Consequently,
\[
\Pi_{t+1}=\Pi'_{t+1}-D_t.
\]

With the kinds frozen, the run accounting gives
\[
q_t(C)+\Pi_t-\Pi'_{t+1}
\ge 2f_t(x)+2n_t.
\]
Thus
\[
q_t(C)+\Pi_t-\Pi_{t+1}
\ge 2f_t(x)+2n_t+D_t,
\]
which is (5).

The potentially negative deletion contributions are handled correctly:

- A value-1 pair contributes zero on the right or when its B is of the first kind.
- A value-1 pair whose B is of the second kind contributes \(-1\).
- Two nested such pairs contribute \(-2\), but the outer early-removal event supplies one unit through \(e_t(C)\), and the run’s left endpoint supplies the other unit.
- The run containing \(x\), when present, contributes at least two.
- Each designated run counted by \(n_t\) contributes at least two.

This proves the accounting in lines 370–382 without requiring the former, unproved bound \(\omega=2m\).

### Allocation after summing: PROVED

Summation gives (6):
\[
2U(x)+2\sum_{t<T}n_t+\sum_{t<T}D_t
\le \Lambda-L_0+\Pi_0.
\]

The three allocations in lines 392–394 are valid.

For a reversed P to the left, Lemma 4.2 supplies the required credit
\[
\min(\beta',\omega),
\]
because \(\beta'\le\beta\). Its allocation stops when one of its two original neighbours disappears.

For a direct P to the right, Lemma 5.3(b) supplies
\[
2\min\!\left(\tau,\left\lceil m_0/2\right\rceil\right)
\ge \min(m_0,2\tau).
\]

For a direct P to the left, put
\[
K=\min\!\left(\tau,\left\lceil\beta_0/2\right\rceil\right).
\]
If its backward endpoint stays of the first kind throughout these laps, the available credit is \(2K\).

Otherwise, let \(d<K\) be its first lap of the second kind. The earlier runs supply \(2d\). Lemma 5.1(a) guarantees that at least \(\beta_0-2d\) of the original suffix letters remain with value 1 at lap \(d\). They change kind together and contribute to \(D_{d-1}\). The total credit is therefore at least
\[
2d+(\beta_0-2d)=\beta_0
\ge \min(\beta_0,2\tau).
\]

There is no double spending:

- Different eligible left-hand P’s use different run endings.
- Different eligible right-hand P’s use different run beginnings.
- Left-hand and right-hand allocations use different runs, since the relevant runs do not contain \(x\).
- P’s are followed only while their required original neighbours remain, before any merger could identify their allocations.
- The \(D_t\) allocations use disjoint sets of **original backward-kink labels** belonging to the initial suffixes. Later block mergers do not identify these labels.

The last qualification makes the simultaneous allocation precise. No repair to the theorem is needed.

## 3. Definition of \(W(x)\): ADEQUATE

The definition in lines 66–73 correctly represents the initial potential after subtracting the allocated credits.

A cut at a value-0 kink cannot cut through a consecutive value-1 prefix or suffix. Thus the truncation in \(\beta'\), together with the definitions of \(\beta_0\) and \(m_0\), is consistent.

The maximum over **all** eligible zero cuts is also correct. The proof requires only the cut supplied by an extendible zero path. Its value is bounded above by the maximum over all eligible cuts; the other cuts need not themselves extend to zero paths.

If \(U(x)>0\), the zero path cannot begin at \(x\): once there, it stays there and would give \(U(x)=0\). Thus the exclusion \(z\ne x\) causes no problem. The convention \(W(x)=0\) when no eligible cut exists is harmless.

The comparison
\[
W(x)\le F_1(C)+E(C)
\]
in line 77 is valid. For \(U(x)=0\), Theorem 4 follows trivially from its nonnegative right-hand side; for \(U(x)>0\), it follows from Theorem 8 and this comparison.

## 4. Theorem 7, Lemmas 5.1–5.3, and Corollary 9

**Theorem 7: PROVED.** The complementary arc weights in lines 332–338 give the stated endpoint contributions. Vanishing pairs remain within one arc and have total weight zero. A run containing only \(x\) contributes at least \(2\); one containing only \(y\) contributes at least \(-2\); the other runs contribute at least zero. Summing (4) gives the theorem.

**Lemma 5.1: PROVED.** Deletion exposes only one end of a block, and at most two original letters disappear per transition. The induction preserves the stated value-1 portions. In particular,
\[
U(x)\ge \left\lceil m/2\right\rceil=l(x).
\]

**Lemma 5.2: PROVED.** The two possible earliest deletion mechanisms give the stated exhaustion bounds. For \(\ell\ge3\), the earlier mechanism deletes only one letter on the chosen side and yields
\[
(\ell-1)/2+\lfloor n/2\rfloor.
\]
For \(\ell=1\), the bound is \(\lceil n/2\rceil\). Subsequent mergers do not increase the rate of deletion of the remaining original labels beyond two per transition.

**Lemma 5.3: PROVED.** Lemma 5.1 preserves the value-1 endpoint, while Lemma 5.2 preserves an original letter of the opposite block. Deletion order therefore preserves the endpoint adjacent to P and the intervening direct P throughout the claimed laps.

**Corollary 9: PROVED.** For extremal survivors \(x,y\) with \(\Delta>0\),
\[
\Delta=2(U(x)-U(y)),\qquad U(x)>0.
\]
Apply Theorem 8 and \(U(y)\ge l(y)\), or Theorem 7 when the alternative same-cycle condition holds. These are exactly the two alternatives in line 79.

## 5. Theorem 10 and Corollary 11

### Theorem 10: PROVED

The initial kink intervals and signs in lines 402–408 are correct.

In case (i), all initial signs are positive. In case (ii), the negative signs occur precisely in the final \(r-\beta\) positions when \(r>\beta\). The construction
\[
z=y-(a-r)
\]
places a p mark immediately before every negative v mark and excludes an initial In segment \([v,v]\). The segment and deletion rules then exclude all subsequent deletions.

For the nontrivial subcase of (ii), the substitution into AMR-2026-048 is valid:
\[
N=q+1,\quad \sigma_{\mathrm{III}}=-1,\quad
I=0,\quad D=a-\beta,\quad y=a-r.
\]

I checked it against that report’s Theorem 1 and its assumptions, lines 17–38:

- \(q\ge1\), hence \(N\ge2\);
- \(1\le D<a\);
- \(I=0\le N-2\);
- \(0<y<D\);
- \(b=(2N-1)a-D\);
- \(r=a-y\);
- \(Ny>D\) is equivalent to
  \[
  (q+1)r<qa+\beta.
  \]

The invocation identifies the eventual type and final motion sign. It does **not** improperly import an explicit threshold from AMR-2026-048. The threshold \(N_1\) is subsequently supplied by AMR-2026-076, Theorem 5.

The strict inequality is essential. For example, \(a=5,b=11,r=3\) gives equality. Direct Grundy computation for \(\{5,11,83\}\) certifies least eventual period \(8\), rather than \(a+c=88\). Here \(83\ge N_1=67\).

### Corollary 11: PROVED

The cases without initial overlap and \(r=0\) are handled correctly.

Outside families (iii) and (iv), the remaining possibilities fall under Theorem 10 or satisfy
\[
0<Ny\le D
\]
under the same substitution. AMR-2026-048 places the latter classes in type (H), including equality. They are excluded by the corollary’s hypotheses.

## 6. Numerical reproduction and the table error

**Numerical results reproduced.** I rebuilt the submitted program and ran all four stored ranges. Every output was byte-for-byte identical to its stored log, and every run returned success.

The principal totals are:

| Quantity | Reproduced total |
|---|---:|
| All triples | 416,966 |
| Type (H) | 72,903 |
| \(\kappa=0\), outside the preceding category | 3,239 |
| Remaining classes | 340,824 |
| Laps | 975,871 |
| Classes with \(\Delta>0\) | 58,982 |
| Classes with \(\Delta>0\), without (K) | 34,824 |
| Corollary 6(i) failures among the \(\Delta>0\) classes | 398 |
| Corollary 6(ii) failures | 116 |
| Corollary 9(i) failures | 13 |
| Corollary 9(ii) failures | 2 |

The independently reconstructed rows also gave:

- 52,184,066 successful ordered-pair checks of Theorem 7;
- 285,383 successful survivor checks of Theorem 8;
- 1,527,918 successful transition checks of (5);
- successful checks of the allocation of run and \(D_t\) resources;
- \(\Delta\le\Lambda\) in all 340,824 active classes.

### Required correction: lines 93–101

The printed table totals **35,106**, rather than 34,824.

The program’s classification at `words.cpp`, line 281, tests Corollary 9 immediately after Corollary 6(i), without first removing the classes covered by Corollary 6(ii). Therefore its 385 and 11 are not disjoint from the separately printed group of 282.

The correct disjoint table, retaining the manuscript’s ordering, is:

| First applicable criterion | Classes |
|---|---:|
| Theorem 1 | 12,642 |
| Corollary 3 | 13,597 |
| Corollary 6(i) | 8,187 |
| Corollary 6(ii) | 282 |
| Corollary 9(i) | **112** |
| Corollary 9(ii) | **2** |
| None | **2** |
| **Total** | **34,824** |

Of the program’s 385 classes, 273 were already covered by Corollary 6(ii). Of its 11 classes, nine were already covered there.

The two genuinely additional Corollary 9(ii) classes are
\[
(46,91,6),\qquad (52,103,11).
\]

Thus the claimed improvement reproduces exactly:
\[
116-112-2=2.
\]

The two remaining classes are precisely
\[
(51,101,8),\qquad (53,105,6).
\]

All 13 Corollary 9(i) failures listed in lines 107–108 reproduced. The table and the corresponding program classification should be corrected together.

## 7. The undetected mutation

**The finite observation in line 428 reproduces.** Removing
\[
\beta'-\min(\beta_0,2\tau)
\]
from the direct-P contributions on the left caused no assertion failure in any of the four ranges through \(a+b=160\). The modified outputs were nevertheless different from the baseline outputs.

These terms are **not identically zero**:

- Instrumenting the submitted evaluator found 6,178 positive summand evaluations. These count evaluations, including repetitions, rather than distinct configurations.
- Independent evaluation found 106 survivor instances where deleting the terms changed \(W(x)\).
- For \((a,b,r)=(31,58,11)\), the survivor initially at residue \(x=39\) has
  \[
  U(x)=2,\quad L_0=11,\quad \Lambda=40,\quad
  W(x)=2,
  \]
  whereas the modified maximum is \(0\). Both bounds happen to hold because \(\Lambda-L_0=29\).

**Assessment:** retain the terms in the stated theorem. The proof cancels only \(\min(\beta_0,2\tau)\) from the initial contribution \(\beta'\), leaving exactly the displayed remainder. Omitting that remainder requires an additional argument supplying more credit or another bound.

The computations establish neither a counterexample to the strengthened inequality nor a proof that the terms are generally redundant. The manuscript’s distinction—needed by the present proof, unnecessary for the tested inequalities—is appropriate.

## 8. Verification scope and artifacts

This was a non-blind review. The independent numerical checks reused the earlier reviewer’s direct-recurrence row data and geometric reconstruction from ANS-702; they imported no submitted-program functions. The candidate program was separately rebuilt and rerun.

All **14 root-manifest entries and 8 nested-manifest entries** matched. Computations ran sequentially, without `nice`. No Lean run or external literature search was performed. The earlier reports’ foundational results were treated as dependencies; novelty was not assessed. The other seven new-part mutations were not rerun.

Supporting artifacts are in the working folder:

- Independent checker and results
- Reproduction driver and results
- Selected term and coverage checks

**Required changes:** replace the two overlapping coverage rows by **112** and **2**, and align the program’s classification and regenerated logs with that disjoint table. No change to the new theorem statements or proofs is required.
