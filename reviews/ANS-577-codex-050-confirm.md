**Confirmation review of AMR-2026-050**

References below are to the submitted files, unless another version is named.

| Requested item | Verdict |
|---|---|
| 1. Comparison of the three upper bounds | **CORRECT** |
| 2. Lemma 6 and passage from strips to the plane | **CORRECT** |
| 3. Theorem 4 and the constant \(C\) | **CORRECT** |
| 4. English programs, reproduction and failure exits | **GAP:** one small omission from the earlier test coverage; all executed checks and failure exits are **CORRECT** |
| 5. Status note and README against the earlier reviews | **CORRECT** |

The GAP concerns regression-test coverage, not a mathematical proof. No **WRONG** mathematical claim was found among the requested items.

**1. Upper-bound comparison — CORRECT, proved**

At `paper.md:64–70`,
\[
b(ab+1)-(a+b)(2b-1)
=(b-1)\bigl((a-2)(b-1)-2\bigr).
\]
Both denominators in the density comparison are positive. For integers \(a,b\ge3\),
\[
(a-2)(b-1)\ge2.
\]
Equality requires \(a-2=1\) and \(b-1=2\), hence \(a=b=3\). Consequently,
\[
\frac{a+b}{ab+1}\le\frac b{2b-1},
\]
with equality only at \((3,3)\). Exchanging \(a,b\) proves the comparison with \(a/(2a-1)\), including the same equality condition.

Thus the conclusion at the end of Section 2 is correct. The stated strict comparison for \(a=2\) is also correct.

**2. Lemma 6 and its use in Section 5 — CORRECT, proved**

The boundary accounting in `paper.md:126–140` is valid.

For clarity, let \(Q_+=Q+(0,1)\), and let \(T\) be the sum of the full lengths of empty runs whose last cell lies in \(Q\). With the notation of the proof, the following identities are exact:
\[
h+i=X_h(Q_+),\qquad
k+\varrho+i=X(Q_+).
\]
Indeed, a covered destination cell is preceded either by an empty cell, a cell of another bar, or its preceding cell in the same horizontal bar. Therefore
\[
k+\varrho-h=X_v(Q_+).
\]
The cost definition gives
\[
\sum_Q\gamma
=2A(k+\varrho-h)-2T-Au.
\]

The required boundary estimates are uniform over the packing and square:

- Shifting the square changes its vertical covered-cell count by at most \(2N\).
- At most two empty runs per row can cross its boundaries, so
  \[
  |T-E|\le2AN.
  \]
- Complete vertical bars contribute exactly two endpoints per \(b\) covered cells. Only bars crossing the upper or lower edge create discrepancies, giving
  \[
  \left|u-\frac2bX_v(Q_+)\right|\le4N.
  \]

Hence
\[
\sum_Q\gamma=\frac{2AB}{b}X_v-2E+O_{a,b}(N).
\]
Transposition gives
\[
\sum_{Q'}\gamma'=\frac{2AB}{a}X_h-2E+O_{a,b}(N).
\]
Dividing by \(a,b\), respectively, and adding proves the displayed identity in Lemma 6. These conservative estimates even permit \(c_1(a,b)=24\).

The application at `paper.md:214–228` is also correct:

- Each cost occurs with multiplicity three, apart from fixed boundary translations.
- The pattern contributions cancel under transposition after those translations.
- The \(F\)-terms telescope horizontally.
- The \(S\)-terms telescope vertically.
- For fixed \(a,b\), all functions involved are uniformly bounded.

Thus
\[
0\le
\frac{6D}{ab}\bigl((ab+1)X-(a+b)N^2\bigr)+O_{a,b}(N),
\]
which establishes the claimed lower density for arbitrary maximal plane packings, without assuming periodicity.

**Numerical check, separate from the proof.** A new geometric checker importing no author modules tested the Lemma 6 expression on 72 generated maximal torus packings, covering all \(2\le a,b\le7\), and 692 translated squares. Every error was at most \(24N\).

**3. Theorem 4 and \(C\) — CORRECT, computer-assisted proof**

The finite-square argument at `paper.md:259–272` has the correct signs and factors.

Write
\[
R_i=\max F_i-\min F_i,\qquad
M_\varphi=\max|\varphi|,\qquad M_S=\max|S|.
\]
The four boundary contributions are bounded by
\[
DQh(h-1)N,\quad
(R_1+R_2)N,\quad
2M_SN,\quad
2(h-1)(h-2)M_\varphi N,
\]
respectively.

For the pattern contribution, the upper-left corners in the original coordinates are
\[
(r+j,c-1),\qquad (r-1,c+j).
\]
Their relative displacement is \((j+1,-j-1)\), giving the factor \(4(j+1)\). Summing over \(j=0,\ldots,h-3\) gives exactly the coefficient in the paper.

Dividing the resulting inequality by \(DQh\) yields
\[
C=h-1+
\frac{R_1+R_2+2(h-1)(h-2)M_\varphi+2M_S}{DQh}.
\]

I recomputed the table extrema and rational constants directly from the certificate records, without importing the author’s checker:

| Pair | \(R_1\) | \(R_2\) | \(M_\varphi\) | \(M_S\) | \(C\) |
|---|---:|---:|---:|---:|---:|
| \((4,5)\) | 124,241 | 146,855 | 117,980 | 0 | \(32709/875<38\) |
| \((3,4)\) | 14,728,182 | 10,644,186 | 6,233,964 | 9,197,232 | \(28603/1300<23\) |

Together with the verified local inequalities and Theorem 1, this proves Theorem 4 as stated.

**4. Programs — successful reproduction; minor coverage GAP**

All four certificates are byte-identical to their previously reviewed versions. All nine SHA-256 values listed in `README.md:43–51` match the supplied files.

I ran byte-identical local copies from their `programs` directory, with assertions enabled. Every README command completed successfully:

| Command | Exit status |
|---|---:|
| `python3 check_ratio.py ../data/certificate_ratio2.txt ../data/certificate_ratio5.txt` | 0 |
| `python3 check_pair.py ../data/certificate_4_5.txt` | 0 |
| `python3 check_pair.py ../data/certificate_3_4.txt` | 0 |
| `python3 test_pair.py ../data/certificate_4_5.txt` | 0 |
| `python3 test_pair.py ../data/certificate_3_4.txt` | 0 |
| `python3 test_ratio.py` | 0 |
| `python3 check_packings.py` | 0 |

The seven commands took approximately 137 seconds in total.

The reported counts agree with the paper and earlier reviews:

- Both ratio certificates reproduced all base counts and all 516,874 shrinking comparisons, with minimum zero and no violations.
- Both reproduced the direct checks at lengths 11, 12 and 14.
- Both pair certificates reproduced every state, step and equality count in Section 6; no state was missing or removed by predecessor pruning.
- The ratio tests passed on 34 generated packings across 17 parameter pairs, plus 12 standard constructions.
- Each pair test passed on 13 packings.
- The packing tests passed on 128 constructions, 63 generated \((2,b)\) packings and 1,260 squares.
- Every supplied negative control detected its intended violation.

The two certificate checkers preserve the reviewed computations. `test_ratio.py` preserves its earlier checks. `test_pair.py` strengthens the earlier controls by asserting detection and failing if no suitable control is found; it also prints \(C\) exactly.

**GAP: literal preservation of the earlier positive V tests.** The earlier `a2.py:18–21` tested both the intact V construction and its deletion control for every \(b=2,\ldots,12\). Its positive assertion was:

```python
assert len(own)==b*W and steps(own,B,H,W)
```

In the English version, the construction tests at `programs/check_packings.py:28–31` stop at \(b=9\). The later loop at lines 44–45 immediately deletes a bar through:

```python
B=[[((r+t)%H,c) for t in range(b)] for _,r,c in L][1:]
```

Thus \(b=10,11,12\) receive deletion controls but no intact-construction positive test. This is a small test-coverage omission; it does not affect the hand proof.

**Repair:** replace lines 45–46’s loop body with the following, retaining the existing final print:

```python
H,W,L=packing_V(2,b)
B=[[((r+t)%H,c) for t in range(b)] for _,r,c in L]
own={x for p in B for x in p}
need(len(own)==b*W and section3(own,B,H,W)==(True,True),
     'positive V control')
B=B[1:]
need(section3({x for p in B for x in p},B,H,W)!=(True,True),
     'control of Section 3')
```

I ran supplemental positive checks for every \(b=2,\ldots,12\); all passed. The submitted files were left unchanged.

**Failure exits — CORRECT.** I additionally exercised each executable’s failure path:

| Program | Injected failure | Exit status |
|---|---|---:|
| `check_ratio.py` | Falsely increased the ratio parameter | 1 |
| `check_pair.py` | Deleted one required \(F_2\) state | 1 |
| `test_ratio.py` | Decreased evaluated local inequalities by one | 1 |
| `test_pair.py` | Forced its checker to miss a negative control | 1 |
| `check_packings.py` | Inserted a duplicate overlapping bar | 1 |

These tests used separate corrupted inputs or runtime fault injection, without changing the submitted programs.

**5. Status note and README — CORRECT**

The descriptions at `paper.md:5`, `paper.md:338–344` and `README.md:7–21` agree with ANS-533, ANS-547 and ANS-572:

- ANS-533 verified the constructions, pair certificates and finite-square constants, using a checker written before reading the supplied implementation.
- ANS-547 verified the \(a=2\) hand proof, including its boundary estimate.
- ANS-572 verified the ratio-limited results and again the \(a=2\) result. Its separate certificate implementation followed reading the submitted material.
- The computer-assisted results, hand proofs, conjecture and unchecked numerical evidence are distinguished appropriately.
- The earlier reviews do not constitute reviews of the present English text or programs; the submitted status wording correctly says so.

The reproduction instructions and assertion warning are accurate. The small coverage omission described above should be repaired before claiming that every earlier test was retained.

This review does not audit Section 7’s floating-point evidence, the literature searches, citations or novelty.

Execution logs and supplemental verification scripts remain in the designated working folder. Priority adjustment through `nice` was denied by the environment and was not retried; the same invocation nevertheless launched the checks, which completed. Peak memory was not independently profiled.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text and the programs of [AMR-2026-050](../papers/two-length-bar-packings/paper.md) before the last changes; its line numbers and hashes refer to that version. In `paper.md` the lines up to line 343 have the same numbers in versions 1 and 2, but not in later versions. `a2.py` is the program of the earlier note, see [ANS-547](ANS-547-codex-tromino-a2.md). After the report the missing test was put back in `check_packings.py`, as the report proposes, one row of the table in Section 8 was adapted, and the statements about the review status, the provenance and the list of hashes were changed. These changes were not reviewed. Version 2 of the paper added a Lean proof of Theorems 1 and 2, version 3 added Theorem 10, and version 4 added Section 14; this report does not cover them. For Theorem 10 see [ANS-609](ANS-609-codex-bars-ratio6.md) and [ANS-626](ANS-626-codex-050v3-confirm.md), and for Section 14 [ANS-624](ANS-624-codex-bars-ratio7.md) and [ANS-640](ANS-640-codex-050v4-sec14.md). The programs and logs written for the review are not included. The request number and the names of internal folders were removed, and the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `c0d513e75c9981649ed8ebeffbfe4f94b3d7ac836f7bcffc649b2d716183492a`.
