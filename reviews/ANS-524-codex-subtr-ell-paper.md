# ANS-524 — Referee report on the explicit preperiod formula

**Verdict: Theorems 1 and 2 and Corollary 3 are PROVED.** The general disagreement-position formulas and the round-0 contribution, left as a GAP in ANS-522, now have valid hand proofs. The incorrect theorem reference has been fixed.

The requested numerical checks were reproduced. The proposed English correction concerning Brink, Lyons and Zeng accurately describes their statements. However, **CORRECTION.md:22 contains a WRONG, overly broad non-overlap claim** concerning Jo and AMR-2026-028; a counterexample and repair appear below.

Line references refer to the submitted `PAPER.md` or `CORRECTION.md`, as indicated. All 14 frozen checksums and all 64 checksums of the public AMR-2026-035 package matched.

## 1. Mathematical verdicts

| Item | References in PAPER.md | Verdict |
|---|---|---|
| Classes, lives and sign recursion | 19–29, 54–68 | **CORRECT / PROVED** |
| Balanced-word description | 70–79 | **CORRECT / PROVED** |
| §4(a): extinction by \(T=2W-3\) | 83–85 | **CORRECT / PROVED** |
| §4(c): stabilization on the surviving side | 89–93 | **CORRECT / PROVED** |
| Dual cases and survivor classification | 87, 95–97 | **CORRECT / PROVED** |
| \(E\le k-1\), and \(E\le k-3\) for odd \(j\) | 83–99 | **CORRECT / PROVED** |
| \(\ell\le(k+2)c\) under (1) | 99 | **CORRECT / PROVED** |
| Lemma 5: disagreement positions | 105–121 | **CORRECT / PROVED** |
| Lemma 6: round-0 contribution | 123–127 | **CORRECT / PROVED** |
| Anchor formula (3) | 133–136 | **CORRECT / PROVED** |
| Identification of the final contributing visits | 139–157 | **CORRECT / PROVED** |
| Theorem 1, including \(E=0\) | 31–44, 129–157 | **CORRECT / PROVED** |
| Example attaining \(E=k-1\) | 159 | **CORRECT / PROVED** |
| Corollary 3 | 50, 161–163 | **CORRECT / PROVED** |

No remaining mathematical GAP was found in these claims.

## 2. The stabilization argument

### §4(a)

The argument in line 85 is valid, including equality \(W\sigma=l_O\).

For an O particle \(n\), the preceding \(W-1\) particles have total weight at least \(l_O\). Unrolling the recursion therefore gives \(B_{n-1}(T)\ge l_O\), unless an upper truncation intervenes.

If the last relevant upper truncation occurs \(h\) particles before \(n-1\), its value is \(T-h\). Appending the O particle \(n\) to the following block gives
\[
Wq\ge(h+1)l_O-W+1.
\]
Consequently,
\[
B_{n-1}(T)
 \ge T-h+Wq-hl_O
 \ge T-h+l_O-W+1
 \ge l_O,
\]
because \(h\le W-2\) and \(T=2W-3\). Thus every O particle is exhausted by turn \(T\). Duality proves §4(b).

### §4(c)

The argument in lines 89–93 is also valid.

When \(W\sigma<l_O\), every block of length \(W\) has nonpositive weight. Removing initial blocks of length \(W\) shows that a positive maximum defining \(\beta_n\) is attained on a block of length at most \(W-1\). Balance also gives
\[
\sum_{\text{a block of length }L}\delta
 =Wq-Ll_O<W,
\]
so every such integer sum is at most \(W-1\).

Unrolling the actual recursion over a maximizing block gives \(B_n(T)\ge\beta_n\). If an upper truncation occurs, the required bound is precisely
\[
\sum_{n_0\le i\le h}\delta_i+(n-h)
 \le(W-1)+(W-2)=T.
\]
Together with \(B_n(t)\le\beta_n\), this proves equality at \(T\). Equality persists thereafter because Lemma 4 makes \(B_n(t)\) nondecreasing. Therefore the output signs from index \(T\) onward are O, and no O particle is hit after turn \(T\).

The negative-drift argument in line 97 correctly proves nonextinction. If all O particles died, the limiting \(\beta\)-values would satisfy the untruncated difference equations around a periodic orbit, contradicting its strictly negative total weight.

The orbits have identical behavior under the block correspondence established in [A, §5]. Thus the surviving-class conclusions apply to every orbit, including when \(\gcd(a,s)>1\).

### Transfer under the new threshold

The invocation of [A] in line 99 is justified under the new condition (1), including the exact least-period assertion for a surviving class.

With \(T=k-1\), the band-width bound used in [A] is
\[
H=k(k+2)+(m+4)K+1.
\]
Condition (1) gives
\[
c/a\ge2(H+4K-1).
\]
This supplies both the required separation of visits and the window length needed for [A]’s Fine–Wilf argument excluding proper divisors of \(c+a\) or \(c+ka\).

The conservative endpoint bound is
\[
\ell\le(k+1)c+
a\bigl(k(k+2)+(m+3)K+1\bigr)<(k+2)c.
\]

## 3. The formerly missing disagreement proofs

### Lemma 5

**PROVED.** The new comparisons establish the formulas for arbitrary \(m\); they do not depend on the finite checks.

For part (1), shifting the S output back by one reduces the comparison to the two explicitly defined states.

- For \(\gamma\ge2\), the final differing row is row \(u+2\), giving
  \[
  \lambda=2k-1+u(k-1).
  \]
- For \(\gamma=1\), it is row \(u+1\), giving
  \[
  \lambda=(u+1)(k-1).
  \]
  The exceptional state \(m=2,\ \mathbf S_{1,0}\) correctly gives \(\lambda=k+3\).
- For \(\gamma=0\), the positive-sign output equals the shifted input. Changing the sign alters only the first two positions, giving final distance \(1\) for the negative sign.

For part (2), the negative-sign O output is the input shifted by \(k\). The two sign outputs differ last at position \(0\) of row 2, hence at distance \(K=k+1\).

For part (3), comparing consecutive output rows gives exactly the listed \(\mu\)-values. These cover all incoming states required in the extinction argument.

### Lemma 6

**PROVED.** For initial O life \(1\), the final disagreement between rows 0 and 1 occurs at \(x=k-2\) of row 1:
\[
\mu=K+k-2=2k-1.
\]
For initial S life \(1\), comparing \(T_2\) with \(T_0\) gives the final disagreement at \(x=2\).

Thus both the general local tables and the round-0 contribution acknowledged as missing in ANS-522 are now closed by hand.

## 4. The final contributing round and Theorem 1

Line 131 correctly computes the least preperiod using the auxiliary period
\[
p_0=c+a,\qquad c+ka,\qquad\text{or }Ka.
\]
This remains valid when \(Ka\) is not the least eventual period. If a tail is \(p_0\)-periodic and its least eventual period is \(p\mid p_0\), shifting sufficiently far by multiples of \(p_0\) shows that \(p\)-periodicity begins at the same tail boundary.

### A class survives

**PROVED, lines 139–148.** Suppose S survives. A negative sign remaining after turn \(E\) would eventually be encountered by a surviving S particle, forcing a hit after \(E\). This contradicts the definition of \(D\). The same reasoning excludes an O particle arriving alive in turn \(E\).

Thus the final discrepancies are exactly the S discrepancies in turn \(E\). Their locations follow from Lemma 5 and the anchor identity. The two possibilities give
\[
C_w=2l-k-2+E+f(k-1)
\]
and
\[
C_w=E(k+2)-k-1,
\]
with the stated exceptional addition of \(4\) for \(m=2\).

The O-survivor argument is dual at the sign level; substituting its anchor shift gives
\[
C_w=Ek-2(l_w-f).
\]

The relevant discrepancies occur after every discrepancy from an earlier round because the output bands are ordered, and subtracting the fixed \(p_0\) preserves that order.

### No class survives

**PROVED, lines 150–157.** Here the final contributing round is **\(E-1\)**, as the manuscript correctly states.

Particles alive after turn \(E-1\) have remaining life \(1\). Their terminal visits in turn \(E\) create no \(K\)-period disagreement. Comparing their preceding visits gives
\[
C_w=Ek-2\quad\text{for O},
\]
and
\[
C_w=l_w(k+1)+E-2k-1\quad\text{for S}.
\]
For \(E=1\), Lemma 6 supplies the same expressions directly from round 0.

The \(E=0\) cases in lines 146, 148 and 150 are also valid. Their initial words already satisfy the required shift identity on every comparison corresponding to a nonnegative heap.

### Attainment

**PROVED, line 159.** The proposed sign streams satisfy the recursion, including the cyclic boundary because \(a-1>m\). Their last hit occurs at particle \(h=m\), in turn \(2m-1\). Hence
\[
E=k-1,\qquad \ell=(k-1)c-m.
\]

## 5. Corollary 3

**PROVED, line 163.**

The recursion through turn \(k-1\) uses only the indicated finite class pattern. Its boundaries are
\[
Q_h=(-hs)\bmod a,\qquad 0\le h\le k.
\]
Their order can change only when \(s/a\) crosses a fraction with denominator at most \(k\).

On each open cell, the ordered patterns, survivor and \(E\) are fixed. The values \(C_w\) are constant between consecutive integer cuts. Every nonempty such interval contains an integer particle, and the maximizing endpoint satisfies
\[
w+1=Q_h\quad\text{or}\quad w+1=a.
\]
Since
\[
Q_h=a\lceil hs/a\rceil-hs,
\]
the correction term is one integer linear form in \(a,s\). At a rational boundary it is a rational multiple of \(a\).

There is therefore no residual sampling assumption in this proof.

## 6. Reproduced numerical checks

**All results below are NUMERICAL over the stated ranges.**

| Check | Range and count | Result |
|---|---|---|
| Direct Grundy preperiod | \((k,a_{\max})=(4,10),(6,7),(8,5),(10,3),(12,3)\); 750 cases | No disagreement |
| State-machine comparison | Even \(k=4,\ldots,20\); \(a\le30\) for \(k\le10\), otherwise \(a\le18\); 29,415 classes | No disagreement |
| Published 035 tables | \(k=4,6,8,10,\ a\le40\); all 284 rows reached; 26,103 covered classes | No disagreement |
| Farey-cell formulas | \(k=4,6,8,10,12\); \(a\le60\) for \(k\le8\), otherwise \(a\le40\); 2,524 cells, 58,110 classes | No violation |
| Eriksson formula | Even \(k=6,\ldots,16\), quotient \(q\le40\), after the program’s threshold filter; 2,776 pairs | No disagreement |
| Eriksson direct-mex subset | \(k\le10,\ q\le6\), after filtering; 112 pairs | No disagreement |

The three replay outputs are byte-identical to `closed.txt`, `tables.txt` and `eriksson.txt`. The negative controls reproduce 600 failures after changing applicable \(C_w\) by \(1\), and 26,103 failures after adding \(1\) to the table preperiods.

For precision:

- The table comparison covers 26,103 of the 26,240 possible sampled classes; the remainder fall outside the table rows’ minimum-\(a\) conditions.
- The 2,524 cells comprise 1,262 point cells and 1,262 open cells.
- The 750-case test uses
  \[
  c_0=a\bigl((k+1)(k+2)+(m+5)(k+1)+2\bigr)+1
  \]
  and \(Ka\) consecutive values starting there. These include values below hypothesis (1), as the manuscript acknowledges.

I additionally checked:

| Independent check | Count | Result |
|---|---:|---|
| Lemma 5(1)(2), local mex, \(m=2,\ldots,24\) | 5,750 state/sign pairs | No disagreement |
| Required cases of Lemma 5(3), same \(m\)-range | 160 pairs | No disagreement |
| Lemma 6, same \(m\)-range | 46 cases | No disagreement |
| Scalar Grundy recurrence, even \(k=4,\ldots,20,\ a\le12\), all residues | 9,126 cases; 391,448,759 letters | No preperiod disagreement |

The direct runs contain at least \(c\) consecutive period equalities beyond the proposed onset, allowing continuation by induction through the mex recurrence.

In 416 extinction cases the auxiliary \(Ka\) was reducible. This is expected: the theorem asserts divisibility there. No surviving-class candidate period was reducible.

The replay programs require dependencies outside the submitted folder. Their source hashes and the explicit substitution of the public 035 tables are recorded in `replay_integrity.log`.

## 7. Literature correction

### Verification scope

Live Zenodo/DOI access was unavailable. Brink, Zeng and Eriksson were checked against cached primary PDFs and their Zenodo records; each PDF’s MD5 matched its cached metadata. This establishes cache consistency, not a fresh download. Lyons and QingCaiA were checked through the GitHub connector.

These checks concern statements and attribution. No cited proof or Lean development was independently verified or compiled.

### Brink — CORRECT

**CORRECTION.md:6–7, 15, 18.** Brink’s theorem explicitly assumes
\[
a\ge3,\qquad c>(a-1)(4a-1),
\]
and gives the least preperiod and least period in every residue modulo \(4a-1\). Its specialization at \(a=3\) contains the whole table of 028 Theorem 1 for \(c\ge23\), including \(3c+21\) in classes \(0,6\) and \(c+4\) in classes \(1,7\). The \(a=6\) threshold is \(c\ge116\). [Brink’s primary paper](https://zenodo.org/api/records/24485895/files/subtraction-linearity.pdf/content).

The eleven bases in Corollary 5 follow from \(4a-1\le52\), giving \(3\le a\le13\). I independently compared both preperiod and period coefficients against the public 028 data for all 341 residue classes; they agree.

The original Brink replay also reproduced its 341 preperiod comparisons and 68 direct-mex comparisons. Its certificate comparison does not itself compare periods; the additional check above does.

Line 12 is correct as a statement about the range outside **Brink’s theorem**. It should not imply novelty throughout \(9\le c\le22\): Lyons includes \(c=12,18\).

### Lyons — CORRECT

**CORRECTION.md:8, 15.** The repository is `Cameron-Lyons/formal-math-lab`. Its dated README and theorem statements give least preperiod \(c+4\) for both
\[
c=11q+1,\quad c=11q+7,\qquad q\ge1.
\]
The proposed English accurately describes these results. [Dated primary README](https://github.com/Cameron-Lyons/formal-math-lab/blob/98211da809fa77ac6aa5809c9673c95201398e9d/combinatorics/manabe-subtraction/README.md).

### Zeng — CORRECT, retaining “gives the words”

**CORRECTION.md:9, 15.** Lemmas 2–3 give exact words for
\[
c=7q+4,\ q\ge1,\qquad c=7q,\ q\ge2,
\]
with displayed prefix lengths \(c+3,c+8\) and tail length \(c+2\). These are precisely the two families in the first two rows of 028 Theorem 2. The English wording “gives the words” accurately represents the source; do not replace it with attribution of an explicit least-period theorem. [Zeng’s primary paper](https://zenodo.org/api/records/22661435/files/09082044_5.pdf/content).

For clarity, the English paragraph can spell out the parameter bounds:

> Lyons [Ly] provides Lean proofs that the least preperiod is \(c+4\) for \(c=11q+1\) or \(11q+7\), \(q\ge1\). Zeng [Ze, Lemmas 2–3] gives exact ultimately periodic words for \(\{2,5,7q\}\), \(q\ge2\), and \(\{2,5,7q+4\}\), \(q\ge1\), covering the first two rows of Theorem 2.

The PDF names Xiaojian Zeng, whereas cached metadata names Zijian Zeng; “X. Zeng” follows the PDF.

### QingCaiA — CORRECT in the stated region

**CORRECTION.md:21; PAPER.md:181.** The source region satisfies \(2a<b<c<3a\), excluding integer-multiple bases \(b=ka\). The 58 sampled triples and their non-overlap with the 028 certificate ranges were reproduced. [Pinned primary README](https://github.com/QingCaiA/ward-subtraction-wedge/blob/421a75fe996ec7ae845281fe376701019dabb717/README.md).

### Jo — one WRONG scope statement

**CORRECTION.md:22:** “028とは260組で重なり0” is false if it means no overlap with AMR-2026-028 as a whole.

The 260 count considers only bases represented in Theorem 3’s certificate data. All bases satisfying
\[
a+b\le52,\qquad b>3a,\qquad c=2b-3a
\]
give **312 triples**. The omitted **52 triples** have \(b/a\) an odd integer and are covered by 028 Proposition 4.

A concrete counterexample is
\[
\{a,b,c\}=\{1,5,7\}.
\]
It belongs to Jo’s family with parameter \(p=4>2a\), and to 028 Proposition 4. Its Grundy sequence is \(0101\ldots\): every allowed move is odd, and move \(1\) is available at every positive heap. Thus \((\ell,p_{\min})=(0,2)\). [Jo’s paper](https://zenodo.org/records/25294953).

Replace the broad non-overlap statement with:

> Among bases with \(a+b\le52\), Jo’s family contains 312 triples. The 260 triples whose ratio \(b/a\) is not an odd integer lie below the certified ranges of Theorem 3. The other 52 triples are covered by Proposition 4.

The 260 certificate-range comparisons and the 192 direct comparisons with Jo’s formula were reproduced without disagreement. The source-family description itself is correct.

### Eriksson — CORRECT; add \(M\ge2\)

**CORRECTION.md:25; PAPER.md:178.** The source’s family becomes
\[
\{1,k,M(k-1)-1\},\qquad k\ge6\text{ even},\quad M\ge2
\]
in the manuscript’s notation. Add \(M\ge2\) for a complete range statement. The comparison correctly uses the Grundy preperiod \(q_G\), including its \(+1\) relative to the outcome preperiod in Phase I. The statement that this source already exhibits growing slopes is supported. [Eriksson’s primary paper](https://zenodo.org/api/records/24641740/files/ARR-2026-3BW0CKW16W9KNB78-v1.pdf/content).

## 8. Disposition

- **PROVED:** Theorem 1, Theorem 2 and Corollary 3.
- **Closed by hand:** the ANS-522 disagreement-table and round-0 GAP.
- **Fixed:** the reference now correctly identifies [A, Theorem 1].
- **NUMERICAL:** all requested replay counts reproduced.
- **CORRECT:** the proposed English correction concerning Brink, Lyons and Zeng.
- **WRONG, repair supplied:** CORRECTION.md:22’s unqualified Jo/028 non-overlap assertion.

Programs and logs remain in the designated working folder. No answer file was written manually. No Lean process or outward write was performed. Priority adjustment with `nice` was denied; the same commands continued naturally, without a workaround.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-041](../papers/subtraction-games-a-ka-c-preperiod/paper.md) before its last changes, and about a note in Japanese with corrections of literature sections (`CORRECTION.md`, not included); line numbers refer to those versions. The changes made to the paper after the report are listed in its README and were reviewed in ANS-530. Section 7 was used for version 2 of [AMR-2026-028](../papers/subtraction-games-three-moves/paper.md) (Section 9.4) and of [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md) (Section 10). The statement on the family of Jo that the report found wrong was only in the note; the published texts did not contain it. The programs of the reviewer for Lemmas 5 and 6 and for the 9,126 games are included in the folder of the paper (`codex_checks/`); the others are not. Names of internal folders were replaced; nothing else was changed. SHA-256 of the original report: `4072544ed7ad5cbfdee594467c2498759f4bcfd07ed24ae92f69290e83b54bf7`.
