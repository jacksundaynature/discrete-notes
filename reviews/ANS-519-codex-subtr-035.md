**REQ-519 — Confirmation review of AMR-2026-035**

**Verdict: the mathematical changes are CORRECT. METHOD.md correctly presents the reviewed certificate method. There is one documentation GAP: the specified frozen README does not contain the execution-history account described in the request.**

Line references below refer to the submitted version.

| Requested item | Verdict | References |
|---|---|---|
| Global bands \(J_t\) and non-overlap | **CORRECT** | `paper.md:182–200` |
| Translation of stabilized bands | **CORRECT**, with the distinction explained below | `paper.md:208` |
| Added Fine–Wilf explanation | **CORRECT** | `paper.md:220` |
| Counting visitors that die during their visit | **CORRECT** | `paper.md:229` |
| Corollary 2: uniform \(\kappa\) and odd-\(k\) normalization | **CORRECT** | `paper.md:39–43` |
| English certificate-method description | **CORRECT** | `METHOD.md:7–64` |
| README account of the rerun | **GAP: account absent** | `README.md:28–45,76–78` |

**1. Section 5: bands and translation — CORRECT.**

From
\[
aE_t=(t+1)c+x_0-x,\qquad 0\le x_0<a,
\]
the column interval at `paper.md:185` is contained, in heap coordinates, in the displayed \(J_t\). Its width is at most \(aW\) through turn \(T+1\).

Put
\[
H=(T+1)(K+1)+(m+8)K.
\]
Condition (1) gives \(c\ge2aH\), and
\[
H-(W+K)=3K-1>0.
\]
Consequently consecutive bands leave more than enough unchanged history for the local lemmas, including the required \(K\) letters in every column.

The sentence at line 208,
> “the bands of the turns after \(T\) are translates”

is correct for bands following the **stabilized disturbances**. It should not be read as saying that the explicitly defined coarse intervals \(J_t\) translate: their widths increase with \(t\).

For precision, let \(L=c+\delta a\). One may choose the stabilized bands as
\[
B_t=J_{T+1}+(t-T-1)L,\qquad t\ge T+1.
\]
The stabilized states and anchor increments place all subsequent disturbances inside these bands. Their widths remain at most \(aW\), and their separation is preserved. Thus the argument is complete; naming these bands \(B_t\) would remove a possible ambiguity. If no particle survives, there are no subsequent disturbances to separate.

**2. Section 6: Fine–Wilf and dying visits — CORRECT.**

At `paper.md:220`, the chosen late window has both periods \(p\) and \(Ka\), and length at least \(p+Ka\). Fine–Wilf therefore gives period
\[
d=\gcd(p,Ka).
\]
Because \(d\mid p\), a complete length-\(p\) block inside the window consists of repetitions of a length-\(d\) block. Repeating that complete \(p\)-block describes the eventual sequence, so \(d\), and hence \(Ka\), is an eventual period. The following contradiction with a surviving type change is valid.

At `paper.md:229`, including a visitor that arrives alive but dies during the visit is necessary and correct. That visit loses its final life unit and sets the sign according to its arriving class. Omitting already-dead visitors preserves the factor-count identity
\[
\#SO-\#OS=[\text{last O}]-[\text{first O}].
\]
Thus equation (3) continues to count exactly the intended losses.

**3. Corollary 2 — CORRECT.**

For even \(k\ge4\),
\[
\kappa=a(a+m)+3
\]
is an integer independent of the residue of \(c\). Since \(T\le a(a+m)\), the threshold can also be chosen uniformly over the finitely many residues. Theorem 1 supplies \(\ell\le\kappa c\), while \(p<2c\le\kappa c\). These bounds exclude the exceeding-bound alternative in [Pan’s Theorem 9](https://arxiv.org/html/2611.31336v2#S7), giving the required eventual affine formulas.

For odd \(k\), the normalization in line 43 handles the primitive hypotheses correctly. With
\[
d=\gcd(a,c),\quad A=a/d,\quad C=c/d,
\]
one has \(\gcd(A,C)=1\). If \(A\ge2\), then \(C>kA\), and \(C=(k+1)A\) is impossible by coprimality. The reduced triple therefore satisfies the non-additive primitive hypotheses, and the odd-multiple row gives least period \(C+kA\). [Manabe, Table 1 and Theorem 54](https://arxiv.org/html/2609.05358v3)

Dilation repeats every letter \(d\) times and multiplies the least period by \(d\). Indeed, transitions between unequal letters occur only at multiples of \(d\); any period of the expanded nonconstant sequence must therefore be divisible by \(d\).

When \(A=1\), [Zhang’s Example 2.4(1)](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf) gives precisely the stated alternatives. Altogether, for odd \(k\),
\[
\ell=0,\qquad
p=
\begin{cases}
2a,&c\equiv a\pmod{2a},\\
c+ka,&\text{otherwise}.
\end{cases}
\]
This also confirms the final modulus claim.

**4. METHOD.md — CORRECT.**

The English account preserves the reviewed arguments: exact integer-point feasibility; symbolic mex verification; uniform \(Q_0\) and insertion beyond it; retention of the unique window found at \(Q_0+10\); cyclic run-based minimality; and coverage before removing empty regions.

In particular, `METHOD.md:32` retains both hypotheses needed for the growing-block argument: sufficient repetitions and at least two distinct letters. Lines 46–48 retain the empty-region condition needed for coverage.

The small-case counts are also correct:
\[
9(6+7+8+9)=270,\qquad
11(5+6+\cdots+11)=616.
\]
No mathematical translation error was found. This confirmation is not a fresh replay of every certificate.

**5. README and rerun history — GAP, readily repaired.**

The frozen README ends at line 78. It gives reproduction commands at lines 32–35 and identifies new programs at line 78, but **does not state** that the last comparison was corrected after the full run and then executed separately. Thus the account mentioned in the request is absent from this snapshot.

The implemented correction is **CORRECT**:

- `programs/run_all.sh:27` calls `compare_records.py` for both small-certificate files.
- `programs/compare_records.py:4–6` excludes only the top-level timing field `sec` and compares the remaining records, including their order and record counts.
- `data/logs/small.txt:1–4` records 270/270 and 616/616 records, with zero differences.

To document the history supplied in the request accurately, add:

> The checks were rerun using `run_all.sh`. Afterwards, its final small-certificate comparison was changed to ignore the timing field `sec`. The corrected comparison line was executed separately and reported zero differences for all 270 and 616 records. The revised script was not rerun end to end.

The saved outputs are consistent with that account, but do not independently establish the historical execution sequence. Also, the comparison program reports differences through its printed count; it exits successfully even when that count is nonzero.

**Fresh verification in this review.**

These are bounded computations, separate from the proofs:

| Check | Range and result |
|---|---|
| Manifest integrity and coverage | All **64** listed files matched; no unlisted release files except the manifest |
| Band inequalities | **13,485** cases: \(2\le m\le30\), \(1\le a\le30\), every \(s\); no failure |
| Loss-word identity | All **8,190** O/S words of lengths 1–12; no failure |
| Odd-\(k\) direct mex and least periods | **2,016** cases: \(k=3,5,7,9\), \(1\le a\le8\), \(ka<c\le ka+2(k+1)a\); no failure |
| Symbolic coverage | All five \(k\); **292** regions accepted, all **292** single-region-removal controls rejected |
| Comparison controls | Timing-only change ignored; substantive change and extra record detected |

No full `run_all.sh` rerun was performed in this confirmation review. Theorem 1 and Corollary 2 retain their proved status; the outstanding item is the README execution-history paragraph.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the changes made in [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md) after ANS-503; its line numbers refer to that version. After the report the bands of the later turns were named B_t, as the report proposes, the README got a paragraph on how the saved outputs were made, and the sentences about the review and the list of hashes were changed. These changes were not reviewed. Version 2 only adds references to earlier work. The “request” is not included. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `b3bbba2436ab3759fd1348f1a4114ab8fb78c71a1300537afdeea355b146409d`.
