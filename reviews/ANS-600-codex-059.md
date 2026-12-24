# ANS-600 — Confirmation review of AMR-2026-059

**Overall verdict: CORRECT for all four requested items.** I found no mathematical error or unresolved proof gap in the requested material.

Line references to `paper.md` mean the submitted English manuscript. NOTE20 means the submitted Japanese note. This was a confirmation review, not a blind review.

| Item | Verdict |
|---|---|
| 1. Statements of Theorem A and Proposition B, including \(T=1\) | **CORRECT** |
| 2. Section 2.3: the table and first long row | **CORRECT** |
| 3. Attribution of Proposition B | **CORRECT** |
| 4. Remaining open cases and the computational threshold | **CORRECT** |

## 1. Theorem A and Proposition B — CORRECT

Theorem A, `paper.md` lines 31–45, reproduces NOTE20 lines 11–18 with the same hypotheses and conclusions:
\[
N\ge2,\qquad a<e<a+\delta,\qquad
Q=\left\lceil\frac e\delta\right\rceil-1,\qquad
T=NQ-1,\qquad c\ge(T+6)h.
\]
The period is \(p=a+c\), and for \(T\ge2\),
\[
\ell=T(b+c)-r+b-a-\rho.
\]

The exceptional condition at line 37 is equivalent to NOTE20’s condition. Since \(Q\ge1\),
\[
T=1\iff N=2,\ Q=1
       \iff N=2,\ e\le2\delta.
\]
The exceptional conclusion
\[
\ell=c+a+h
\]
is correctly retained.

The alternative formula at lines 39–43,
\[
\ell=(NQ-1)(a+c)+\bigl((N-1)Q-1\bigr)h+a,
\]
is algebraically equivalent to the generic formula. For \(T=1\), it would give \(c+2a\), smaller than the correct answer by \(b\), exactly as stated at line 45.

The last-disagreement calculation at lines 118–121 also correctly preserves the exception. The final exchanged block starts at \(4a+e\) and ends at \(4a+e+\delta-1\). Its final letter is \(3\), because \(u=\delta-f>0\). Consequently,
\[
\ell=A_0+4a+e+\delta=c+a+h.
\]

Proposition B, lines 49–51, reproduces NOTE20 line 20, including \(M\ge1\), \(0<f<\delta<a\), pure periodicity, and least period \(a+c\). Its proof at lines 126–139 correctly verifies the cyclic mex rule. The unique nonempty block of \(3\)’s in each displayed period excludes a shorter period.

Both examples at line 47 are correct. Independent recurrence certificates give
\[
(\ell,p)=(1079,347)\quad\text{for }\{7,24,340\},
\]
and
\[
(\ell,p)=(128,114)\quad\text{for }\{3,11,111\}.
\]

## 2. Section 2.3 — CORRECT

**First word, lines 76–86.** The displayed word has the stated exchange pattern. Each unit \(V\) consists of six consecutive blocks with lengths
\[
a-\delta,\ u,\ f,\ a-\delta,\ u,\ f,
\]
and values
\[
2,\ 3,\ 0,\ 3,\ 2,\ 1.
\]
These lengths are positive under \(0<f<\delta<a\). The anchor identity \(A_0=c-u\) is correct, and throughout Lemma 1’s range the incoming argument is below \(c\), as required.

**Table, lines 90–101.** All six rows, including the added up column and both own columns, are correct. Applying mex to their displayed inputs gives, successively,
\[
2,\ 3,\ 0,\ 3,\ 2,\ 1.
\]
The distinction between \(k=0\) and \(k\ge1\) correctly accounts for the preceding long row versus the preceding exchanged unit.

**After the units, lines 103–108.** The input ranges and resulting blocks are correct:
\[
2^{a-\delta}3^u,\qquad 0^a,\qquad1^a,\qquad2^f3^u.
\]
In line 106, any nonempty portion drawn from the first \(V\) has coordinate at most \(a-\delta-f<a-\delta\), so its letter is indeed \(2\).

**First long row, line 110.** The coordinate formula
\[
x=2a(j+1)+z-f
\]
for up, counted from the beginning of the first \(V\), is correct. More explicitly, its values across each half-unit are:

| Output half | Unit index | Up word |
|---|---|---|
| \(0^a\) | \(0\le j\le N-2\) | \(1^f2^{a-\delta}3^u\) |
| \(0^a\) | \(j=N-1\) | \(1^a\) |
| \(1^a\) | \(0\le j\le N-3\) | \(0^f3^{a-\delta}2^u\) |
| \(1^a\) | \(j=N-2\) | \(0^a\) |
| \(1^a\) | \(j=N-1\) | \(2^f3^u0^{a-\delta}\) |

The third row has an empty index range when \(N=2\). Thus up never equals the proposed output. Together with the stated own and in values, this proves the required mex identities. For the following \(2^\delta\), the inputs are own \(1\), up \(0\), in \(0\), giving output \(2\). Thereafter the long-row calculation applies.

No repair is needed.

## 3. Attribution of Proposition B — CORRECT

The attribution at lines 49–51 and 154 accurately identifies the relevant result.

Here
\[
a<b=a+\delta<2a,\qquad
c=(M-1)h+(h-f),
\]
and the residue \(\theta=h-f\) satisfies \(b<\theta<h\). This is exactly the small-second-move branch of Table 1 with \(b<\theta<a+b\), whose listed least period is \(c+a\). [Manabe, Table 1](https://arxiv.org/html/2609.05358v3#S2)

The removal of the primitivity restriction is justified by Lemma 4. If \(d=\gcd(a,b,c)=\gcd(a,\delta,f)\), division preserves the strict inequalities. Also \(d<a\), so the reduced smallest move remains at least \(2\). Dilation then gives preperiod \(0\) and period \(d(a/d+c/d)=a+c\). [Manabe, Lemma 4](https://arxiv.org/html/2609.05358v3#S3)

These source passages were directly inspected. Proposition B is correctly labelled known.

## 4. Remaining open cases and numerical threshold — CORRECT

**Remaining cases, line 53.** The statement agrees with the coverage of Part I, Part II and the classification.

For \(\sigma=+1\), Part II leaves the residues with \(r\bmod2a\in(0,\delta)\). These include the terminal interval \(r=2Na+z\), \(0<z<\delta\). Theorem A removes precisely that interval, leaving
\[
r=2Ia+z,\qquad 0<z<\delta,\qquad 0\le I\le N-1.
\]
The stated \(\sigma=-1\) remainder agrees with Part II, Section 1, lines 73–74; Theorem A does not change that case. This concerns the least eventual period for sufficiently large \(c\).

**Smaller threshold, lines 45 and 147.** The observation is explicitly restricted to the computed range and ends with “We did not prove this.” The assertion that the formulas hold for \(M\ge T+1\) is therefore correctly labelled **numerical**, not proved. It strengthens NOTE20’s reported numerical threshold, but does not alter the theorem’s hypothesis.

## Independent numerical checks

I wrote a separate checker from the legal-move definition, importing none of the supplied programs. Every check passed.

| Check | Range | Result |
|---|---|---|
| Lemma 1’s word, six-row table and first long row | \(3\le a\le18\), \(2\le\delta<a\), \(2\le N\le5\), \(h\le150\), every \(1\le f<\delta\); \(c=(T+7)h-f\) | 2,629 classes, including 444 with \(T=1\); 152,574 table positions and 224,266 first-long-row positions |
| Theorem A: exact \((\ell,p)\) | Same restrictions with \(a\le10,\ N\le4\) | 360 games, including 70 with \(T=1\) |
| Smaller-\(c\) observation | Same 360 parameter classes, \(c=(T+1)h-f\) | All agree; numerical evidence only |
| Proposition B: exact \((\ell,p)\) | \(3\le a\le20\), every admissible \(\delta,f\), \(M=1,2,5\) | 3,420 games |
| Manuscript examples | Both examples at line 47 | Both agree |

The exact checks certify the infinite tail through recurrence agreement over \(c\) consecutive positions, verify the last mismatch, and test primitivity of the period word. The checker and output remain as `confirm.py` and `confirm.log` in the assigned working folder.

The supplied logs were inspected; their full test suites were not rerun. No new novelty claim is made.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-059](../papers/subtraction-games-near-odd-multiple-supplement/paper.md) before its last changes; its line numbers refer to that text. NOTE20 is an earlier note, which is not included; see [ANS-594](ANS-594-codex-even-band-edge.md). After the report only the date line, the status note, Section 6 and `README.md` were changed; these changes were not reviewed. The programs written for the review are not included. The number of the request in the title was replaced by the number of the report, the names of two internal folders were removed, and the word “frozen” was replaced in two places; nothing else was changed. SHA-256 of the original report: `6d14f131e070f535fba604877b90a46904e3cda0e225c75c81b912d8de2c1df5`.
