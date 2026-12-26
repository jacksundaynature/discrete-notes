# ANS-976 — Confirmation review of AMR-2026-157, frozen v3

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the changes made in [AMR-2026-157](../papers/zarankiewicz-below-design-threshold/paper.md) after the review [ANS-967](ANS-967-codex-review-zarankiewicz-157.md); the line numbers refer to drafts. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `6792ca0b62c35e765fa4b606f1f0b6bb06bd0943b011b234bba3f41b37649583`.

**Verdict — CORRECT on all mathematical changes.** Section 6 derives the stated lower bound in Theorem 5 from one Davies–Gill–Horsley constraint and ordinary counting. The coefficients, rounding and small-parameter cutoff are correct. The single-profile test decides the stated LP comparison even for real variables. The finite comparisons reproduced over the reported ranges.

**One packaging GAP** affects the ANS-967 links in the standalone frozen folder. The links use the publication repository’s directory layout. The review is present in the archive and matches the project copy byte for byte.

Line references below give **v1 → v3**. I reviewed the changes only. The v3 `SHA256SUMS` digest is `e582ae850af657d6381067da40febaa8d4ff9b2f84e5d419e1a31b6003cc86dd`. All seven v1 and eight v3 manifest entries matched.

## 1. Section 6 — PROVED

### Theorem 5 lower bound — CORRECT, v1 after 74 and 87 → v3 75 and 96–98

I checked the specialization against [Davies, Gill and Horsley, Theorem 1.2, v2](https://arxiv.org/html/2411.18842v2#S1.Thmtheorem2). Enlarging a column of size below two to size two creates no triple. Thus we may take an extremal matrix with all column sizes at least two and write \(z=4n+x\).

For \(s=3,v=2,k=5\), the divisor in the residue calculation is \(\binom{5-2}{3-2}=3\), the capacity is \(H=\lambda(m-2)\), and the residue is \(r\in\{1,2\}\). With \(P=\binom m2\), the right side is \(P(H-r)/3\). The coefficients \(10a_i\) on the left are exactly

| \(i\) | \(r=1\) | \(r=2\) |
|---|---:|---:|
| 2 | \(-1/2\) | \(-2\) |
| 3 | \(0\) | \(-3\) |
| 4 | \(3\) | \(0\) |
| \(i\ge5\) | \(\binom i2\) | \(\binom i2\) |

In particular, the negative coefficients in line 97 are required. Dividing by ten gives \(\sum_i a_iN_i\le M\), where
\[
M=\frac{P}{10}\left\lfloor\frac H3\right\rfloor
  =\frac{2T}{5}-\frac{rP}{30},
\]
since \(PH=3\lambda\binom m3=12T\).

For \(g(i)=\binom i3-4-6(i-4)\), the minimum of \(a_i+g(i)/5\) over the two residues at \(i=2,3,4,5,6\) is respectively
\[
\frac75,\quad \frac3{10},\quad 0,\quad 1,\quad \frac{23}{10}.
\]
Each is at least \(i-4\). For \(i\ge6\), \(a_i\) increases and \(g(i+1)-g(i)=\binom i2-6\ge9\). This proves the coefficient inequality for every size.

Ordinary triple counting gives \(\sum_i g(i)N_i\le4c-6x\). Consequently
\[
11x\le5M+4c.
\]
As \(c\equiv2\pmod3\), the exact floor is \(\lfloor2c/3\rfloor=(2c-1)/3\). Therefore
\[
\begin{aligned}
R-z
&\ge \frac{2c-1}{3}-\frac{5M+4c}{11}\\
&=\frac{10c}{33}-\frac{5M}{11}-\frac13\\
&=\frac{rP}{66}-\frac{10\delta}{33}-\frac13,
\qquad \delta=\frac{3T}{5}-c.
\end{aligned}
\]
Maximality in the residue class gives \(0\le\delta<3\). For \(P\ge60\), the difference between this lower estimate and \(P/75-17/15\) is greater than or equal to
\[
\frac{P}{550}-\frac6{55}=\frac{P-60}{550}\ge0.
\]
For \(P<60\), the claimed bound is negative and \(R-z\ge0\). This proves the full lower bound with the constants printed in v3.

### Why one profile suffices — CORRECT, v1 85 → v3 93

The LP has nonnegative real variables. For every integer size \(i\ge3\),
\[
\binom i4\ge5+10(i-5),
\]
with equality precisely at \(5,6\), since the successive differences are \(\binom i3\). At objective \(5n+c/2\), the affine lower estimate sums to \(5n+5c=5T=2\binom m4\), exhausting the capacity. A larger objective is impossible. At equality every size with positive weight must lie in \(\{5,6\}\), and the two equations for column count and objective force
\[
N_6=c/2,\qquad N_5=n-c/2.
\]
These are nonnegative throughout the stated interval. Thus acceptance certifies the LP reaches the target. Rejection forces the maximum strictly below it because the feasible region is closed and bounded, and flooring then gives the desired one-unit improvement. The same argument with sizes \(4,5\) applies to line 95. Here \(2c/4\) is integral for every tested even \(c\).

### Separation of proofs and computations — CORRECT, v1 81–88 → v3 83–100

Lines 83, 90 and 100 restrict the comparisons to the specified methods and ranges. Lines 87–88 include elementary deductions, line 93 gives the general justification for the profile test, and lines 96–98 prove the uniform lower bound. The opening description at line 83 is slightly broad because the section also contains those short proofs. The headings and individual statements make their scope clear. The counts below supply no premise for Theorems 1–5.

**CORRECT — v1 83 → v3 87–88, PROVED.** Transposed Roman with \(k=3\) gives \(30/3+16=26\). At \((6,12;4,3)\), \(k=4\) gives \(\lfloor30/4+45\rfloor=52\), and averaging gives \(\lfloor7\cdot52/6\rfloor=60\). In the proposed construction each four-set lies in as many columns as there are crossing edges in its complementary triple, at most two. The twelve columns each have size five, proving equality.

**CORRECT — v1 65 and 86 → v3 65 and 95, PROVED for \(m=8\).** A short certificate uses transposed Roman at \((7,8;3,2)\) with \(k=4\), giving \(\lfloor56/4+7\cdot5/2\rfloor=31\). Averaging back one column at a time, then one row, gives
\[
\begin{array}{c|rrrrr}
(m,n)&(7,8)&(7,9)&(7,10)&(7,11)&(8,11)\\ \hline
\text{upper bound}&31&34&37&40&45.
\end{array}
\]
This establishes the revised repeated-deletion claim directly.

## 2. Section 6 — COMPUTED

**CORRECT — v1 84–86 → v3 92–95.** The frozen `run_checks.sh` exited successfully and reproduced `output/run_checks.out` byte for byte. I independently checked the comparisons with integer arithmetic. For each DGH constraint I cleared the denominator and tested all \(1\le v<s,\ s\le k\le m\) until a violation or exhaustion. For deletions I propagated a hypothetical edge count downwards by ceiling the required average after each deletion, then tested the minimum possible subset count at that weight in both orientations using balanced column sizes.

| v3 line | Range or instance | Independent result |
|---|---|---|
| 92 | \(m\equiv2,4\pmod6,\ 10\le m\le64\) | All 18 cases missed the claimed bound with up to six deletions. |
| 92 | Same residues, \(10\le m\le400\) | Every profile \(N_4=n-4,\ N_5=4\) passed at \(4n+4\). |
| 93 | \((10,80;4,3)\) | The LP admits \(N_5=78,N_6=2\). The best bound through six deletions is 402. |
| 94 | \((11,130;4,3)\) | The LP admits \(N_5=129,N_6=1\). The best bound through twelve deletions is 651. |
| 95 | \((8,25;3,3)\) | The LP admits \(N_4=23,N_5=2\). The best bound through twelve deletions is 102. |
| 95 | Theorem 4(a), even \(10\le m<200\) | Exactly \(36,42,\ldots,198\) were rejected, 28 values. Through six deletions the bound holds at \(8\) and fails at \(10,14,16,20\). |

**CORRECT — v1 85 → v3 93, COMPUTED.** For every positive even \(c\le2T/3\) at the seven stated \(m\), the independent counts were as follows.

| \(m\) | Values tested | Profiles rejected |
|---:|---:|---:|
| 7 | 4 | 1 |
| 10 | 28 | 5 |
| 13 | 95 | 13 |
| 16 | 242 | 23 |
| 22 | 975 | 61 |
| 25 | 1,686 | 89 |
| 31 | 4,195 | 170 |

At \(m=7\) the sole rejection was \(c=8\). At \(m=10\) the rejected values were \(2,50,52,54,56\). The LP comparisons use the stated orientation. The Roman tests allow both orientations.

## 3. Other changes

| Item and lines | Verdict | Basis |
|---|---|---|
| Status, v1 5 → v3 5, and `README.md` 3 | **CORRECT** as a record of the review history | ANS-967 lines 3–5 and 294 support the verdict on the draft, the two scope edits, the deletion correction and the DGH attribution. “Were not reviewed” describes the position when v3 was frozen. |
| Abstract, v1 9 → v3 9 | **CORRECT — PROVED** | The added admissibility, residue, positivity and endpoint match Theorem 2 exactly. The lower estimate follows from lines 96–98. The construction supplies the matching upper estimate for the deficit along the sequence. |
| Hanani, v1 24 and after 107 → v3 24 and 120 | **CORRECT — source verified** | Hanani’s §3 theorem on p. 148 gives precisely \(m\equiv2,4\pmod6\) for \(S(3,4,m)\). The author, title, journal, volume, year and pages agree with the publisher. [Hanani, *On Quadruple Systems*](https://doi.org/10.4153/CJM-1960-013-3) |
| Insertion after v1 74 → v3 75 | **CORRECT — PROVED** | The implication from [4] holds throughout Theorem 5’s range. The construction gives \(R-z\le R-5b=O(m^2)\), completing the order estimate with the lower bound. |
| Projective line, v1 77 → v3 79 | **CORRECT — PROVED** | For an ordered triple, let \(A\) be its unique normalizing map from \((\infty,0,1)\) over \(\mathbb F_q\). If another image \(B(L)\) contains the triple, take \(C\in\mathrm{PGL}_2(4)\) sending the standard triple to its ordered preimages under \(B\), where \(L=\mathbb P^1(\mathbb F_4)\). Then \(BC=A\), so \(B(L)=A(L)\). The small-field map acts by precomposition. Distinct images give each triple once, including when \(q=4\). |
| Search account, v1 95 → v3 106 | **CORRECT — attribution verified** | The added sentence accurately summarizes ANS-967 line 286, including the limitation on citation coverage. |
| `programs/verify.py` 47 | **CORRECT — file comparison** | The projective-line construction belongs to Theorem 5. Only the comment changed. |

**GAP — packaging only, v3 `paper.md` 5 and `README.md` 3.** Both links use `../../reviews/ANS-967-codex-review-zarankiewicz-157.md`. That path fits the repository’s `papers/<slug>/` layout but fails inside the standalone frozen folder. The enclosed copy is at `reviews/ANS-967-codex-review-zarankiewicz-157.md`. For a standalone distribution, use that shorter target in both files. For the repository layout, the existing target works when the review is installed in the top-level `reviews/` directory.

**Disposition.** The revisions resolve the mathematical and scope issues raised in ANS-967. The only outstanding issue concerns navigation in the standalone archive.
