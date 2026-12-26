# ANS-728 — Confirmation review of AMR-2026-078, version 2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the text of version 2 of [AMR-2026-078](../papers/subtraction-games-kink-overlaps/paper.md) before its last changes; the line numbers refer to that text. Afterwards the wording in the abstract was corrected as the report asks, a sentence on the checks of this review was added in Section 5, and the statements about the reviews in `paper.md`, `README.md` and the tables of this repository were updated. These changes were not reviewed again. The statements, the proofs, the program and its outputs were not changed. The programs of the reviewer are not included. Nothing else was changed in this copy. SHA-256 of the original report: `38115b5562f3609fdfa9db94ec8ddf22b6a72e534b44b972d5c4295c332ec705`.

**Overall verdict: NEEDS FIX for one minor wording issue in the abstract.** The revised mathematics is **PROVED**, relative to the cited results from earlier reports. The reduced program and corrected coverage table are **ADEQUATE**. No theorem, corollary, proof, or numerical total requires correction.

Line references below refer to the frozen version-2 `paper.md`.

| Requested item | Verdict | References |
|---|---|---|
| Rewritten Section 3, including the height notation and added explanations | **PROVED / ADEQUATE** | Lines 155–226 |
| Corollary 3: restatement as least period \(a+c\) for \(c\ge N_1\) | **PROVED** | Lines 43, 224 |
| Corollary 6: restriction to \(\sigma=-1,\ \kappa\ge2\) | **PROVED** | Lines 55, 246 |
| Reduced program and disjoint coverage table | **ADEQUATE; reproduced numerically** | Lines 59–69, 248–262; `words.cpp:171–182` |
| Separation of proved, computed, and previously reviewed claims | **ADEQUATE**, except for the abstract wording below | Lines 5, 9, 69–71, 250–262, 274–285 |

**Required wording correction**

At line 9, replace:

> its maximum decreases in each step.

with:

> its maximum never increases, and decreases by at least two whenever the base survivor has the wrong sign.

The formal statement in Lemma 3.4 is correct:
\[
M_{t+1}(x)+2f_t(x)\le M_t(x).
\]
It does not assert strict decrease when \(f_t(x)=0\).

**NUMERICAL counterexample to strict decrease:** for
\[
(a,b,r)=(4,9,2),
\]
the independent checker, using \(c=2h^2+r=340\), gives \(T=1\), \(\sigma=+1\), and, for the survivor initially at residue \(5\),
\[
f_0(x)=0,\qquad M_0(x)=M_1(x)=0.
\]
The survivor initially at residue \(6\) also has unchanged maximum. Thus “decreases in each step” is false if read as strict decrease. This is a wording issue only; the proof and the explanation at line 73 already use the correct statement.

**Mathematical confirmation**

The height definition at lines 165–174 correctly distinguishes the initial copy of \(x\), whose height is zero, from its returned copy, whose height is \(-\rho_t\).

In Lemma 3.2, the displacement identity (2) remains valid across disappearing pairs. In configurations (b), (c1), and (c2), including the nested configuration, the omitted kink jumps cancel. Each deleted pair contains one F and one B, so its letter corrections also cancel. Normalization at the surviving base \(x\) therefore gives
\[
\eta_{t+1}(y)-\eta_t(y)
=\sigma s_t(x)-\sigma s_t(y)
=-2f_t(x)+2g_t(y).
\]
The same calculation at the returned copy proves invariance of \(\rho_t\).

The proof of Lemma 3.4 handles both delicate cases correctly:

- A successor used as an old-height witness may disappear during the transition.
- A length-one In segment \([v,v]\) is excluded only when its relevant endpoint remains in \(K_{t+1}\). Such a segment would make its kinks neighbors and force their disappearance.

The resulting monotonicity, the initial-height bound, and the length accounting establish
\[
2U(x)\le M(x)\le I(C)+F_1(C)
\le\Lambda-L_0+F_1(C).
\]
Summing the cycle budgets in Corollary 4 is valid because every cycle contributes a nonnegative decrease.

For Corollary 3, when \(\sigma=+1\), an initial value-one F has sign \(-1\), so property (E) excludes it from being an overlap. Hence
\[
F_1(C)\le |K_0|-\#\{\text{initial overlaps}\}\le L_0,
\]
which proves \(\Delta\le\Lambda\).

The second sentence follows correctly from [II]: an eventual least period \(a+c\) excludes type (H), the kink-free case (0), and the negative-sign case. Thus \(\kappa>0\) and \(\sigma=+1\); [II, Theorem 5] supplies the threshold \(N_1\).

The added restriction in Corollary 6 is also valid. Corollary 3 handles \(\sigma=+1\), and \(\kappa=1\) gives \(\Delta=0\). The remaining case analysis at line 246 then leaves precisely the stated possible exceptions within families (iii) and (iv).

**Computational confirmation**

Both manifests matched: **14 outer entries and 8 nested entries**.

I rebuilt and ran `programs/run_all.sh` for its four prescribed ranges. The script returned **exit code 0**, every run reported `RESULT ok`, and all four outputs were **byte-for-byte identical** to the frozen logs.

I also extended the independently written ANS-726 checker with the new disjoint classification and Corollary 6 checks. This reused the earlier independent implementation; it was not a fresh blind implementation. It generates outcomes directly from the legal-move recurrence with \(c=2h^2+r\), without importing submitted-program functions.

**NUMERICAL range:** every coprime \(1\le a<b\), every \(0\le r<a+b\), and \(3\le a+b\le160\).

| Quantity | Submitted and independent totals |
|---|---:|
| All triples | 416,966 |
| Type (H) | 72,903 |
| Remaining histories without survivors | 3,239 |
| Applicable histories with survivors | 340,824 |
| Recorded laps in applicable histories | 975,871 |
| Survivors | 3,423,311 |
| Retained-letter height comparisons | 51,924,942 |
| Classes with \(\Delta>0\) | 58,982 |
| Classes with \(\Delta>0\), without (K) | 34,824 |

The corrected table reproduces independently:

| First applicable result | Classes |
|---|---:|
| Theorem 1 | 12,642 |
| Corollary 3 | 18,292 |
| Corollary 4 | 3,890 |
| None | 0 |
| **Total** | **34,824** |

The classification at `words.cpp:182` is genuinely disjoint. It tests no initial overlap first, then positive final sign, then the Corollary 4 condition.

The independent run also confirmed all **8,562** classes left open by Corollary 6 satisfy the Corollary 4 condition in this range; **3,890** have \(\Delta>0\). The unrestricted assertion \(\Delta\le\Lambda\) remains **numerical for this finite range**, rather than a general theorem.

**Reporting and verification scope**

The manuscript adequately distinguishes the reviewed notes and draft from the assembled version, and identifies the computation-dependent conclusion for \(a+b\le160\). The conjectural extension of the height condition is not presented as proved. The README’s evidence descriptions are consistent with that scope.

All builds and checker runs were sequential and used no `nice`. The initial resource-reporting wrapper was denied access to `kern.clockrate`; that measurement was stopped. The subsequent plain script run succeeded. No new peak-RSS measurement is claimed.

No Lean run, fresh literature search, or novelty assessment was performed. The six historical source-mutation experiments were not rerun; the controls included in the delivered program did fail as required.

Supporting artifacts in the assigned working folder include `bundle_verification.json`, `independent_confirmation.cpp`, `independent_confirmation.log`, `plateau_check.log`, and `confirmation_summary.json`.
