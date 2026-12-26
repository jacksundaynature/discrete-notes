**ANS-751 — Confirmation review of AMR-2026-078, version 3**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the text of version 3 of [AMR-2026-078](../papers/subtraction-games-kink-overlaps/paper.md) before its last changes; the line numbers refer to that text. Theorem 7, Lemma 4.1, Corollary 8 and the first statement of Corollary 9 are from [ANS-734](ANS-734-codex-open-kink.md), which is by the same AI system as this report. Afterwards only the statements about the reviews in `paper.md`, `README.md` and the tables of this repository were updated; these changes were not reviewed. `REPO-ROWS.md` is a list of changes to the tables, which is not published. The programs of the reviewer are not included. Nothing else was changed in this copy. SHA-256 of the original report: `b2962dcbf4b89b64c56b5e852d5741a360b8816000130ed294da3efdcf41106f`.

**Overall verdict: PROVED for the new mathematics, relative to the previously reviewed background; ADEQUATE for the counts and presentation. No required correction found.**

Line references below refer to the frozen `paper.md`. Sections 2 and 3 were used as background, without reopening their earlier reviews.

| Item | Location | Verdict |
|---|---|---|
| Theorem 7 | Lines 59–63, 276 | **PROVED** |
| Lemma 4.1, rewritten proof | Lines 266–274 | **PROVED** |
| Corollary 8(a), (b) | Lines 65–69, 278 | **PROVED** |
| Corollary 9 | Lines 71–73, 280–282 | **PROVED** |
| Sufficient condition \(b\ge a(a-4)\) | Lines 71, 282 | **PROVED** |
| New numerical counts | Lines 89, 290–300 | **ADEQUATE — numerical** |
| Distinction between stabilization and \(\Delta\le\Lambda\) | Paper, README and proposed repository wording | **ADEQUATE** |

**Theorem 7.** In a cycle \(C\) containing survivors, each deleted pair contains one forward and one backward kink. Consequently, its initial number of forward kinks is
\[
F_C=\frac{m_C+\kappa_C}{2}\le\frac{\delta+\kappa}{2}.
\]
For \(\sigma=-1\), every forward kink counted by \(F_1(C)\) has initial sign \(+1\), so
\[
F_1(C)\le\min\left(P,\frac{\delta+\kappa}{2}\right).
\]
Theorem 2 bounds \(2U(x)\) by \(\Lambda-L_0+F_1(C)\) for every survivor. Taking the maximum and using equation (1) proves the stated inequality. The argument at line 276 is complete.

**Lemma 4.1.** The rewritten proof correctly uses ordinary integer coordinates.

In family (iii), translating each of the \(q+1\) full intervals by \(r<a\) contributes exactly \(r\) losses. The first \(\delta-r\) kinks are overlaps with positive sign; the remaining \(r\) have negative sign. Thus
\[
L_0=(q+1)r,\qquad P=\delta-r.
\]

In family (iv), translation by \(-s\) contributes \(s\) losses from each full interval and \(\min(s,\beta)\) from the final interval. For a non-overlap indexed by \(0\le i<s\), the translated point belongs to \(Y_0\) exactly when \(i<s-\beta\). Hence
\[
L_0=qs+\min(s,\beta),\qquad P=\delta-\min(s,\beta).
\]
The proof correctly excludes \(\beta=0\) from a nonempty family (iv). Therefore \(L_0\ge q+1\) in both families. No endpoint or wraparound gap was found.

**Corollary 8.** For \(\sigma=+1\), Corollary 3 applies. For \(\sigma=-1\), the conditions in part (a) are exactly \(P\le L_0\), after substituting Lemma 4.1. Theorem 7 then gives \(\Delta\le\Lambda\).

For part (b),
\[
2L_0\ge\delta-2
\quad\Longrightarrow\quad
\frac{\delta+\kappa}{2}\le L_0+\frac{\kappa}{2}+1.
\]
Theorem 7 therefore gives (D). Both deductions at line 278 are valid.

**Corollary 9 and the condition on \(b\).** The hypothesis
\[
q\ge\left\lceil\frac{\delta}{2}\right\rceil-2
\]
implies
\[
2L_0\ge2(q+1)\ge\delta-2
\]
in the remaining families. Corollary 8(b), together with the previously reviewed reductions for the other classes, proves stabilization from \(N_1\).

The deduction from \(b\ge a(a-4)\) is also correct. If \(\beta=0\), coprimality forces \(a=1\), so \(\delta=1\). Otherwise,
\[
\delta\le a-1,\qquad
\left\lceil\frac{\delta}{2}\right\rceil\le\left\lfloor\frac a2\right\rfloor,
\]
and
\[
b\ge a(a-4)\ge
2a\left(\left\lfloor\frac a2\right\rfloor-2\right)
\]
implies
\[
q\ge\left\lfloor\frac a2\right\rfloor-2.
\]
The conclusions for \(a\le5\) and \(\delta\le4\) follow.

Here \(b\ge a(a-4)\) is a **sufficient condition**, rather than an equivalent reformulation of the condition on \(q\). The manuscript states this correctly.

**Numerical verification.** I wrote `independent.cpp` from the outcome recurrence before reading the submitted checker. It used \(c=4h^2+r\), extracted rows, and tracked kink identities and displacements. The successful run covered all **416,966** triples with coprime \(a<b\), \(3\le a+b\le160\), and \(0\le r<h\), and exited successfully.

It reproduced 72,903 type-(H) cases, 3,239 cases without survivors, and 340,824 remaining histories. It checked Theorem 7 in all 142,294 remaining histories with final sign \(-1\), without failure.

The following counts agree independently:

| Quantity | Family (iii) | Family (iv) | Total |
|---|---:|---:|---:|
| Classes left open by Corollary 6 | 6,389 | 2,173 | 8,562 |
| Corollary 8(a) applies | 5,250 | 1,886 | 7,136 |
| Corollary 8(b) applies | 5,386 | 2,065 | 7,451 |

All 7,136 classes satisfying part (a) also satisfy part (b); **1,111** satisfy neither condition. The assertion that Theorem 7 settles some additional cases is supported: its direct bound proves (D) in **115** of those 1,111 cases.

The independent pair counts also agree:

| Quantity, \(a+b\le160\) | Count |
|---|---:|
| Coprime pairs \(a<b\) | 3,902 |
| Satisfying Corollary 9’s condition on \(q\) | 1,763 |
| Satisfying \(b\ge a(a-4)\) | 977 |
| Having \(\delta=1\) | 567 |

The independent implementation checked Lemma 4.1 throughout all 43,535 residue-band cases, including type-(H) cases and cases without survivors. The manuscript’s 33,984 count uses the narrower domain of non-(H) classes with survivors.

I also compiled the frozen `words.cpp` and ran all four published ranges sequentially. Every output was **byte-identical** to its stored log. This reproduces the 33,984 count and the new control counts 10,939 and 6,664. Both checksum manifests passed. These finite computations are numerical evidence, not universal proofs.

**Presentation.** No unsupported universal claim \(\Delta\le\Lambda\) was found. In particular:

- Line 73 explicitly distinguishes Corollary 9’s stabilization conclusion from the stronger inequality.
- Line 89 identifies the unresolved general cases.
- Line 290 labels the unrestricted inequality as a computational test.
- README lines 3 and 20 distinguish the weaker stabilization bound from the unproved general inequality.
- `REPO-ROWS.md`, line 7, explicitly names \(\Delta\le\Lambda+\kappa/2+1\).

Working artifacts are `independent.cpp`, `independent_3_160.log`, `reproduce.py`, `reproduction.log`, and the four reproduced outputs in the designated working folder. No new novelty assessment was undertaken.
