| Item | Verdict | Place |
|---|---|---|
| 1. \(q\)-hit numbers | **CORRECT.** Definition, partition, specialization, positivity and example agree with the cited convention. | `paper.md`, lines 139–145 |
| 2. Corollary 5 and literature | **PROVED.** Clarify which weights are being summed. The general-\(t\) normalization follows from Martin’s Lemmas 4.1–4.2. | Lines 190–198 |
| 3. Rewritten program | **CORRECT; NUMERICALLY REPRODUCED.** Token alignment, control and table are correct. | Section 5; `programs/check_words.py` |
| 4. Rewritten proofs | **PROVED.** No new mathematical error found in the requested proofs or example. | Sections 2–4 |
| 5. Exclusion-process statements | **CORRECT**, with the usual physical parameter range \(0\le t<1\). The reversed configuration order is necessary and correct. | Lines 35–59 |
| 6. Limits and possible overstatements | **CORRECT concerning \(m\ge2\).** README line 3 needs a convergence condition and clearer wording about refined weights. | Lines 7, 11, 63, 177, 223–234; README lines 3–5 |
| 7. Description of ANS-663 | **CORRECT.** Renumbering, findings, corrections and computational ranges accurately describe the report. | Section 8 |

This review covers the specified release files and the supplied ANS-663 report. Stabilization and Theorem A of AMR-2026-071 are treated as established dependencies, rather than proved again here. All line references below are to the reviewed release version.

**1. \(q\)-hit numbers — CORRECT.**

The attribution at lines 139–145 is now appropriately limited. Nadeau and Tewari’s equation (4.4), in Section 4.2, gives precisely the displayed defining identity after renaming their variables and substituting
\[
i-\lambda_{m+1-i}=b_{(i)}.
\]
They explicitly follow Garsia and Remmel. A more precise citation would name **Section 4.2, equation (4.4)**. [Nadeau–Tewari, *Remixed Eulerian numbers*](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/remixed-eulerian-numbers/3845322BB43E9B53F7DFA45E53E1D8B5)

The assertion that \(\lambda\) lies in the \(m\times m\) square is **proved**. For \(m\ge1\), the down-step heights form an integer interval containing \(0\) or \(1\). Consequently,
\[
b_{(1)}\le1,\qquad b_{(m)}\ge0,\qquad
0\le b_{(i+1)}-b_{(i)}\le1.
\]
These imply
\[
i-m\le b_{(i)}\le i.
\]
Thus \(0\le i-b_{(i)}\le m\), and these values increase weakly with \(i\). Reversing their order therefore gives the required partition. For \(m=0\), use the empty partition and \(H_0=1\).

Setting \(z=t\) in the defining identity gives
\[
N_\pi(t)=\sum_{h=0}^{m}t^hH_h(\lambda,t).
\]
Known coefficientwise non-negativity of the \(q\)-hit polynomials therefore supplies another proof of non-negativity of \(N_\pi\). The cited paper discusses their combinatorial interpretation and their identification with the relevant remixed Eulerian polynomials. This attribution is not too strong. [Nadeau–Tewari, Section 4.2](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/remixed-eulerian-numbers/3845322BB43E9B53F7DFA45E53E1D8B5)

For \(\pi=DEDE\), both down heights are \(0\), so \(\lambda=(2,1)\). Direct calculation gives
\[
\sum_{n\ge0}z^n[n]^2
=\frac{z+tz^2}{(1-z)(1-zt)(1-zt^2)}.
\]
Hence
\[
H_0=0,\qquad H_1=1,\qquad H_2=t,\qquad N_{DEDE}=t+t^3.
\]
The corrected distinction between a specialization of the generating polynomial and an individual \(q\)-hit number is valid.

**2. Corollary 5 — PROVED; normalization wording needs clarification; a general-\(t\) source exists.**

Write
\[
R_{L,d}=\frac1{L+1}\binom{L+1}{d}\binom{L+1}{d+1}.
\]
The proof at line 196 correctly gives
\[
\sum_{d(c)=d}\operatorname{tr}(\operatorname{Op}(c)T)
=(1-t)^L R_{L,d}
\sum_{j\ge0}\binom{j+L}{L}t^j
=\frac{R_{L,d}}{1-t}.
\]

There is, however, an ambiguity in line 198:

> “So the sum of the weights depends on \(t\) only by the factor \(1/(1-t)\).”

This is correct for the **trace weights displayed in Corollary 5**. For the quantities named \(W_c\) in (1.2), the correct formula is
\[
\boxed{\sum_{d(c)=d}W_c=\frac{R_{L,d}}{(1-t)^{L+1}}.}
\]
For example, \(L=1,d=0\) gives \(W_E=(1-t)^{-2}\). Replace “the weights” by “the unscaled trace weights,” or state both formulas.

The \(t=0\) attribution is **correct**. Woelki’s introduction and equation (1) explicitly give this Narayana number as the normalization with fixed particle number and relate it to a ring with one second-class particle, attributing the continuous-time result to Derrida and collaborators. It is the continuous-time formula quoted by Woelki that is relevant here. [Woelki, *The parallel TASEP, fixed particle number and weighted Motzkin paths*, equation (1)](https://arxiv.org/pdf/1311.2388)

For general \(t\), there is a precise existing source: **James B. Martin, *Stationary distributions of the multi-type ASEP*, Section 4.1, Lemmas 4.1 and 4.2**. Lemma 4.1 identifies queue weights with matrix entries; Lemma 4.2 states that, for fixed arrival and service sets with \(k_2\) excess services,
\[
\sum_Q w(Q\mid A,S)=\frac1{1-q^{k_2}}.
\]
Summing over the \(\binom Nd\binom N{d+1}\) arrival/service choices for \(k_2=1\), then fixing the position of the unique second-class particle, gives
\[
\frac1N\frac{\binom Nd\binom N{d+1}}{1-q}.
\]
Taking \(N=L+1\) and \(q=t\) yields Corollary 5 exactly. Martin’s matrices are transposed relative to the paper’s convention; transposition reverses products and preserves traces, so the total normalization agrees. Thus Corollary 5 is an immediate specialization of an established result, although Martin does not display it in this Narayana notation. [Martin, arXiv:1810.10650, Section 4.1](https://arxiv.org/pdf/1810.10650)

Replace the last sentence of line 198 by an attribution to this result. The original statement accurately describes a limited unsuccessful search, but the source is now available.

Literature checks were made on **2026-12-25 JST**, using the cited primary texts and searches concerning one second-class particle, normalization, partial asymmetry and Narayana numbers. No claim about earliest priority is made.

**3. Program — CORRECT; all reported numerical results reproduced.**

All four entries in `SHA256SUMS` matched. Running the submitted checker directly exited successfully and produced output **byte-for-byte identical** to `data/logs/check_words.txt`.

The final word is genuinely obtained from rule (1.1), not inferred from the proposed counting formula. In `final_tokens`, lines 22–25 implement the simultaneous integer update. After \(T\) steps, the token originally labelled \(x\) occupies position \(x-T\), so line 26,
```python
u[(x - T) % l]
```
has the correct alignment.

My separate checker imports none of the submitted implementation. It uses the token-coordinate recurrence
\[
v^{(r+1)}_k
=v^{(r)}_{k-1}
-\operatorname{sgn}(v^{(r)}_{k-1})
+\operatorname{sgn}(v^{(r)}_k),
\]
rather than the submitted position-coordinate update. It also reconstructs the inverse encoding and computes trace coefficients by expanding active subsets.

**Numerical results:** both implementations give the following table, with no failures of the claimed count or statistic.

| \(\ell\) | \(J_-\) range | Start words | Cases \((d,j,m)\) | Cases with \(m>0\) | Control failures |
|---:|---:|---:|---:|---:|---:|
| 3 | \(0\le j\le6\) | 56 | 14 | 0 | 0 |
| 4 | \(0\le j\le7\) | 600 | 32 | 8 | 8 |
| 5 | \(0\le j\le5\) | 1,764 | 36 | 12 | 12 |
| 6 | \(0\le j\le4\) | 5,292 | 45 | 20 | 20 |
| 7 | \(0\le j\le2\) | 3,696 | 36 | 18 | 18 |
| **Total** | | **11,408** | **163** | **58** | **58** |

The submitted implementation tests what Section 5 says:

- Lines 273–296 enumerate the stated start-word ranges, check the unique good cut, injectivity and counts, and compare the statistic distribution with trace coefficients.
- Lines 286–287 change only the tie convention for the control. The same fixed table is retained, as required.
- Lines 244–270 check all 351 balanced words with \(m\le5\), and the defining series through \(t^{14}\) for \(m\le4\).
- Lines 302–312 check Corollary 4 on 1,092 start words.
- Lines 315–324 check Corollary 5 through \(t^8\) for \(1\le L\le6\). Multiplication by \((1-t)^{L+1}\) correctly converts the computed \(W_c\) sum to the constant asserted there.

The independent checker reproduced these ranges, including decoding each encoded word back to the original cyclic word. Its \(N_\pi\) were recovered from the defining two-variable identity, rather than recurrence (3.1). A separate direct-series calculation also confirmed Lemma 2 through \(t^{14}\) for \(m\le4\).

The control is effective already at \((\ell,d,j,m)=(4,1,0,1)\). The marked word \(D^*E^*\) has selected gaps \((0,0)\). The prescribed tie convention gives \(ED\); reversed ties give \(DE\), whereas
\[
W_{ED,1}=\frac1{(1-t)^2(1-t^2)},\qquad
W_{DE,1}=\frac{t}{(1-t)^2(1-t^2)}.
\]
Their constant coefficients differ.

Corollary 4 gives exactly
\[
1,4,8,14,21,30,40,52,65,80,96,114
\]
occurrences of \(DE\), as reported.

The independent files are `independent_check.py` and `independent_run.txt`.

**Execution limitation:** an attempted address-space-limit setup failed, and `/usr/bin/time -l` could not collect resource information because `sysctl kern.clockrate` was denied. I did not bypass these restrictions. The computations ran sequentially, but I do not claim a measured peak RSS.

**4. Rewritten proofs — PROVED; no new errors found.**

**Section 2, lines 69–85.** The inverse at line 73 is correct, including zero excesses and consecutive separators. Deleting \(E\)’s recovers the lower sequence; replacing \(t,D\) by \(x\) recovers the upper sequence. Marked separators identify the run boundaries. Reconstruction followed by the unique rotation with final word \(w\) gives the inverse on the stated start words.

The marked-letter position calculation at line 75 is correct, including its weak inequality. The cycle-lemma proof at line 81 correctly selects the **first** minimum among \(\Delta_0,\dots,\Delta_m\). Integrality supplies the extra unit needed after wrapping. No restriction on the individual \(\delta_i\) beyond integrality is required.

The example at line 85 is correct:
\[
u=(-3,7,1,-1,-5,1,5),\qquad
W=tD^*DEE^*Ett.
\]
Its unrotated final token word is \(++++++-\), so the example is naturally a cyclic representative; rotating it gives the prescribed final word. The statistic is \(EDEDE\), as line 179 says.

**Lemma 2, lines 105–137.** The factor order and bounds on \(r\) remain valid:

- For increasing positive heights, the surviving indices satisfy \(i\ge b-1\), giving \(r=b-i+k\le k+1\); also \(r\ge0\).
- For decreasing nonpositive heights, \(k-i\ge-b\) before each new value, giving \(r\ge0\). Terms on the boundary \(r=0\) move to the required next bound.
- Both branches preserve \(0\le i\le k\) at their respective stages.

The separate empty case is present. At \(t=1\), the two coefficient factors sum to \(k+1\), proving \(N_\pi(1)=m!\).

The sum over \(\pi\) at lines 131–137 correctly selects \(u^m\) at \(L=2m,d=m\), so every selected letter is active. Comparing the trace formula with Theorem 1 gives
\[
\sum_\pi N_\pi=C_m[m+1]!.
\]
Its dependence on Theorem A of [71] is explicit and is not circular.

**Section 4, lines 149–177.** The strict inequalities in (4.1) agree with decreasing-index tie breaking. The coefficientwise distribution argument establishes the table (4.2). For fixed marked positions, the first \(m+1\) gaps contribute
\[
\frac{N_\pi(t)}{\prod_{k=1}^{m+1}(1-t^k)},
\]
and the remaining \(L-m\) gaps contribute \((1-t)^{-(L-m)}\). This is exactly the corresponding active-step trace contribution. The proof therefore establishes Theorem 3.

**Corollary 4, lines 181–188.** Both rules and their strict inequalities are correct. The earlier confusion between the lower sequence and the encoded word has been repaired. In the alternating case,
\[
W=t^{e_1}D^*t^{f_1-e_1-1}E^*t^{f_2},
\]
and \(x_1<x_2\) is exactly \(f_1>2e_1+1\).

**5. Exclusion-process statements — CORRECT.**

The operators satisfy
\[
BA-tAB=(1-t)I,\qquad BT=tTB,\qquad TA=tAT.
\]
At \(u=1\), these give all three relations at line 56. They agree with equations (10)–(12) of Prolhac–Evans–Mallick, with their second-class matrix renamed \(T\). Their convention assigns \(D\) to first-class particles and \(E\) to holes. [Prolhac–Evans–Mallick, arXiv:0812.3293](https://arxiv.org/pdf/0812.3293)

Because the paper defines
\[
\operatorname{Op}(c)=c_L\cdots c_1,
\]
the physical configuration is indeed **\(c_L\cdots c_1T\)**. Replacing it by \(c_1\cdots c_LT\) would generally reverse the weight assignment.

For fixed \(L,d\), division by \((1-t)^L\) is a common factor, so the stationary-weight assertion at line 59 is correct. Add \(0\le t<1\) when making the probabilistic interpretation; the formal identities need no numerical specialization, whereas the displayed traces diverge at \(t=1\).

As additional **numerical evidence**, exact rational evaluations satisfied the stationary master equations for every configuration with \(1\le L\le5\), every \(d\), and \(t=0,1/3,2/3\): 960 state–parameter checks.

**6. Limits for \(m\ge2\) — CORRECT; README wording needs two repairs.**

The limitations are stated consistently in the status, abstract, paragraph after Theorem 3, Section 4 and Section 6. They distinguish an explicit statistic for \(m\le1\) from the chosen finite tables for \(m\ge2\). The text does not claim a correspondence of dynamics or a construction of periodic histories. The bound \(\ell\le5\Rightarrow m\le1\) is also correct.

Two statements in **README line 3** should be revised.

First:

> “A cyclic word of odd integers … becomes a word of signs.”

**FALSE without the missing hypothesis.** For example, \((3,3,3)\) never changes. Add “if the absolute value of its sum is less than its length,” as the abstract already does.

Second:

> “with its stationary weight, separately for each number \(m\)”

This is too strong if read literally. Theorem 3 supplies the refined coefficient \(W_{c,m}\); only
\[
W_c\big|_{u=1}=\sum_mW_{c,m}
\]
is asserted to be a stationary weight.

For a concrete distinction, take \(L=2,d=1,t=0\). The \(m=0\) component assigns equal weights to \(DE\) and \(ED\), but the total stationary weights are
\[
W_{DE}=1,\qquad W_{ED}=2.
\]
Thus the individual \(m\)-components are not generally stationary measures.

A precise replacement is:

> For each number \(m\) of lost pairs, the statistic assigns configuration \(c\) the generating function \(W_{c,m}\). Summing these refined weights over \(m\) gives the stationary matrix-product weight, up to a common factor.

The abstract’s similar wording at line 11 would also benefit from explicitly saying “refinement of the stationary weights.” The formal statement of Theorem 3 is already correct. The separate ambiguity about “weights” after Corollary 5 is addressed in item 2 above.

**7. Section 8 and ANS-663 — CORRECT.**

Comparison with the supplied report confirms that lines 238–247 accurately describe:

- the renumbering of Lemma 3 to Lemma 2 and Theorem 2 to Theorem 3;
- the non-blind nature of the earlier review;
- its positive verdicts on the mathematical results;
- explicitness for \(m\le1\) and dependence on a chosen table for \(m\ge2\);
- the false individual-\(q\)-hit identification and its corrected specialization;
- the correction from 126 to 58 positive-\(m\) cases;
- the lower-sequence wording correction in Corollary 4;
- the inverse encoding, cycle-lemma proof and \(N_\pi(1)=m!\) argument;
- the independent computational ranges, including 11,408 start words, 163 cases, inverse decoding, \(m\le5\), and Corollary 4 through \(J_-=11\).

Line 249 correctly distinguishes the previously reviewed working note from the rewritten release text, new Corollary 5 and rewritten program. Those historical qualifications were accurate; the present review now checks the requested release material.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about the text of [AMR-2026-074](../papers/signed-cyclic-words-one-minus-sign/paper.md) and its README and program before the last changes; the line numbers refer to that state, which is not published. All changes that the report asks for are made; Section 8 of the paper lists them. The programs and logs of the review are not included. In this copy the links to these two files, which contained local paths, are replaced by the file names; nothing else was changed. SHA-256 of the original report: `83c5684998aea94ddad80bc066277494bd1d00bb07cd535a75ecf0d0220121f5`.
