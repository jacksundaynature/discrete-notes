**Review of a working note for AMR-2026-078 — Theorems 9–11**

**Overall verdict:** **Theorem 9 and Corollary 10 are PROVED**, with the restricted proof supplied below. **The general inequality in Theorem 11 has a GAP** in the submitted proof. Its final assertion, assuming final sign \(+\) and no disappearing kinks, is **PROVED independently of that gap**.

The decisive issue is in Lemma E: the inference
\[
U_{t+1}(j)=0\implies f_{t+1}(j)=0
\]
is false for the submitted nested-pair construction. The actual game \((a,b,r)=(13,28,34)\) supplies a counterexample to this inference. It does **not** supply a counterexample to Lemma E’s conclusion or to Theorem 11.

All line references to the note refer to the frozen `NOTE.md`. References to AMR-2026-076 refer to its text before publication. I verified all **36 manifest entries**, with no hash mismatch; the note’s SHA-256 is
`dffd8c426064b72c242f17e997146922fc7f3d266ef6b613aa73b8a2b8edf7d2`.

| Requested item | Verdict |
|---|---|
| Section 2, nested case (丙) and exclusion (丁) | **PROVED** |
| Lemma D, nested interval estimates | **PROVED locally; GAP in the general nonnegativity justification** |
| Lemma E, including nesting | **GAP**; an intermediate implication is **FALSE** |
| Lemma C(b), loss accounting | **PROVED** |
| Theorem 9 | **PROVED**, using the restricted argument below |
| Corollary 10 | **PROVED** |
| Theorem 11, general inequality | **GAP** |
| Theorem 11, final \(+\), no disappearance | **PROVED** |
| Claim that `check9.py` asserts every proof step | **NEEDS FIX** |
| Finite numerical evidence | **ADEQUATE for the stated tested ranges**, subject to the coverage distinctions below |
| Literature statement without a novelty claim | **ADEQUATE as a limited search** |

This was a non-blind review. The independent simulations use the Boolean rule directly and do not import the submitted row-generation code.

**1. Section 2 and the nested construction**

**Cases (丙) and (丁): PROVED.**  
References: note, lines 51–57.

For (丙), pull the adjacent pair back one lap. Its separation is then 3. The proposed alternative position of \(v_x\), two steps to the right of \(p_i\), is excluded by the parity of an In interval or by an adjacent pair involving \(x\). Consequently the preceding configuration contains the zero-length Out interval and the length-3 mixed In interval described at line 51.

Within the length-3 interval between \(v_i\) and \(v_{i'}\), the possible configurations are precisely:

- one In interval of length 3; or
- two interior \(p\)-marks, giving In lengths \(1,1\), separated by an Out interval of length 1.

In the second configuration the two interior kinks are adjacent and disappear by (乙). There is no room for another interior pair. This establishes the stated nesting depth and identifies the inner pair’s disappearance mechanism.

The two exclusions in (丁) also work:

- If the two \(v\)-marks occupy the two adjacent \(p\)-edges, the preceding overlap has sign \(-\), contradicting the cited positive-sign rule for an overlap whose two kinks are isolated.
- In the crossed arrangement, the preceding length-1 In interval forces the following mark-free interval of length 2 to be Out. That contradicts the required In side of \(v_x\).

The mirrored cases use the same parity and In-side arguments.

**Lemma D: the nested interval identities are correct.**  
References: lines 89–93.

With common value \(f=\phi\), the assignments are
\[
U_{\mathrm{outer}}=c,\qquad U_{\mathrm{inner}}=c-\phi.
\]
Thus the corresponding \(v\)-mark values are
\[
c-\phi,\qquad c-2\phi.
\]
These values agree across the internal mixed and \(vv\) intervals exactly as claimed. Assigning the merged interval’s future budget to the endpoint with larger \(B\) gives the required endpoint estimates without duplicating that budget.

However, **the general nonnegativity assertion needs an additional argument**. Line 89 states that both assigned \(U\)-values are nonnegative. For an inner pair this requires
\[
\min(B(\alpha),B(\beta))\ge0.
\]
Nonnegativity of \(U\) on extant kinks does not itself establish this: a \(v\)-mark has value \(U-f\), which can be negative.

The missing geometric boundary statement is that a newly assigned inner pair cannot have a negative endpoint \(B\)-value. The note does not establish it. I found no numerical violation, but I have not supplied a complete proof of this boundary statement. Accordingly, the local interval estimates are accepted, while the full general nonnegativity induction remains a **GAP**.

**Lemma E: GAP, with a concrete false intermediate implication.**  
References: lines 97–99.

Line 97 says:

> “\(f_{t+1}(j)=0\).”

This does not follow from the preceding choice \(U_{t+1}(j)=0\).

For the actual game
\[
(a,b,r)=(13,28,34),\qquad h=41,\qquad R=31,
\]
the final sign is \(+\). Number the initial kinks by their initial circular coordinates, as in the programs. At lap 1 the nested construction gives:

| Kink label | Position | Sign | Orientation | \(U_1\) | \(f_1\) | \(A_1(v)=U_1-f_1\) |
|---:|---:|:---:|:---:|---:|---:|---:|
| 27 | 18 | \(+\) | backward | 0 | 1 | \(-1\) |
| 30 | 19 | \(-\) | forward | 0 | 1 | \(-1\) |
| 36 | 27 | \(+\) | backward | 1 | 1 | 0 |
| 39 | 30 | \(-\) | forward | 1 | 1 | 0 |

The inner pair is \(27,30\); the outer pair is \(36,39\). Here \(c=\phi=1\), so the inner \(U\)-values are zero despite \(f=1\).

Both the independent implementation and an instrumented copy of the submitted `check9.py` reproduce these values. In particular,
\[
U_1(27)=0,\qquad f_1(27)=1.
\]
Moreover, \(U_0(27)=1\), \(f_0(27)=1\), and its sign does not change from lap 0 to lap 1. Thus the subsequent sign-change inference cannot handle this choice of \(j\).

This example leaves other zero-valued kinks in the cycle, so **Lemma E’s conclusion is not refuted**. What is missing is a justified choice of a suitable zero, or a separate argument for zeros belonging to inner pairs. Simply choosing a zero with \(f=0\) would require proving that such a zero always exists.

The later assertion at line 98 that a zero forces all subsequent relevant \(f_s(j)\) to vanish also requires care at the disappearance lap: an inner pair can have \(U=0,f=1\) there.

**2. Lemma C(b): PROVED**

References: lines 39 and 61–64.

The correct quantity to telescope is the decrease of total In length divided by 2.

For a cycle without deletions, the numbers of \(vv\) and \(pp\) intervals are equal. A \(vv\) interval contributes a length change \(-2\). For a \(pp\) interval, with left and right signs \(s_\ell,s_r\), the charged loss is
\[
[s_\ell=+1]+[s_r=-1]
=1+\frac{s_\ell-s_r}{2}.
\]
Together with the mixed intervals, this gives
\[
-\frac12\,\Delta(\text{total In length})
=\text{charged loss}.
\]

The deletion corrections are:

| Configuration | Actual contribution to the increase of \(L\) |
|---|---|
| (乙), including consecutive ordinary deletions | Charged loss |
| (丙), first subcase | Charged loss |
| (丙), early-removal subcase | Charged loss plus 1 |
| Nested version of that early-removal subcase | Charged loss plus 1 |
| Isolated disappearing cycle (甲) | 1 |

The apparent discrepancy in (甲) is harmless: that entire cycle disappears and contains no terminal survivor. Its actual contribution remains nonnegative.

For the nested early removal, the three internal In intervals have total length 3. Applying the same comparison with the formal motion gives the same extra contribution \(+1\); there is no additional uncharged negative term.

Therefore every cycle containing terminal survivors contributes at least its charged loss, and every other cycle contributes nonnegatively. Summing proves C(b).

My independent checker verified this **cycle by cycle**, rather than merely checking the final aggregate inequality.

**3. Theorems 9–11**

**Theorem 9: PROVED.**

References: lines 9 and 103–109.

The general nested-pair gap does not invalidate the no-overlap theorem. A complete restricted argument is available.

First, no overlap can be created. By (K2), an overlap between two image kinks must come from an overlap between their preimages. Hence no overlaps at lap 0 implies no overlaps at any later lap.

Consequently (丙), (丁), early removal, and nesting never arise. All deletions are ordinary deletions (乙), or complete disappearing cycles (甲).

In this restricted setting, Lemma D admits the stronger invariant
\[
U_t(i)\ge f_t(i)\ge0
\]
for every extant kink. Indeed:

- for a kink retained in the next lap,
  \[
  U_t(i)=U_{t+1}(i)+f_t(i);
  \]
- for an ordinary disappearing chain,
  \[
  U_t(i)=\min(B(\alpha),B(\beta))+\phi\ge\phi=f_t(i),
  \]
  because the induction hypothesis makes both endpoint mark values nonnegative.

This also gives nonnegative values at both marks of every kink.

Here is the required zero argument. Suppose a cycle has a zero at lap \(t+1\), but no zero at lap \(t\). Choose \(j\) with \(U_{t+1}(j)=0\). The stronger invariant gives \(f_{t+1}(j)=0\), while the recurrence gives \(f_t(j)=1\). Thus its sign changes.

Without overlaps, this change must arise from a length-1 mixed interval \([v_j,p_i]\) exchanging endpoints. While \(i\) remains, that interval remains length 1, and
\[
f_{s-1}(i)=f_s(j).
\]
The zero of \(U(j)\), the recurrence, and \(U\ge f\ge0\) force the relevant \(f_s(j)\) to vanish through its last extant lap.

If \(i\) survives forever, all its remaining \(f\)-values vanish, giving \(U_t(i)=0\), a contradiction.

Otherwise, let \(i\) disappear after lap \(t^*\). Kink \(j\) cannot disappear earlier: its \(v\)-mark remains an endpoint of the mixed interval rather than a \(vv\) interval. At the deletion, \(v_j\) is an endpoint of the contracted interval and has value zero. The endpoint identity in Lemma D then forces \(\phi=0\) and \(c=0\). Hence \(U_{t^*}(i)=0\), and the preceding zero \(f\)-values give \(U_t(i)=0\), again a contradiction.

Thus every relevant cycle has a zero. At such a zero, both mark values are zero.

The two-arc argument now gives, for every terminal survivor \(x\),
\[
2U_0(x)\le \operatorname{loss}(C)+Q_C
\le\Lambda-L_0+Q_C.
\]
Since
\[
Q_C\le |K_0|=\delta\le L_0,
\]
we obtain \(2U_0(x)\le\Lambda\). Finally,
\[
\Delta
=2\bigl(\max_{\mathrm{survivors}}U_0-
          \min_{\mathrm{survivors}}U_0\bigr)
\le2\max_{\mathrm{survivors}}U_0
\le\Lambda.
\]

The equivalent condition
\[
\delta\le r\le h-\delta
\]
and the sufficient condition \(a\le r\le b\) are correct: \(K_0\) is a block of \(\delta\) consecutive physical residues and \(\delta\le a\).

**Corollary 10: PROVED.**

References: note, lines 11, 17 and 113; 076, Theorem 5.

For a non-(H) class with \(\kappa>0\), Theorem 9 gives
\[
\Delta\le\Lambda
\le\Lambda+\frac{\kappa}{2}+1,
\]
which is precisely sufficient for 076’s Theorem 5. Its hypothesis \(c\ge N_1\) is retained.

For \(\kappa=0\), that theorem already applies directly. For (H), 076’s Theorem 2(1) and Lemma 2.6(1) give the class-dependent least divisor of \(h\). There is no missing rounding condition when \(N_1\) is half-integral: \(c\) is integral and the stated inequality suffices.

**Theorem 11, general inequality: GAP.**

References: lines 13 and 103–107.

The intended definition should be written explicitly:
\[
Q_0=\max_{C:\,C\text{ contains a terminal survivor}}
\left(
\#\{\text{forward kinks in }C:s_0\ne\sigma\}
+
\#\{\text{backward kinks in }C:s_0=\sigma\}
\right).
\]
This is a maximum of **sums**, including doomed kinks present at lap 0.

Given the required nonnegative construction and a suitable zero, the two-arc calculation and the conversion from \(U_0\) to \(\Delta\) are correct. Also,
\[
L_0\ge\delta-\#\{\text{initial overlaps}\}
\]
follows from Lemma A(c), used at the permitted initial row.

The unresolved points are the nested nonnegativity justification in D and the zero argument in E. I therefore do not certify the general inequality as proved.

**Theorem 11, final sign \(+\) and no disappearance: PROVED.**

Reference: line 111.

A \(vv\) interval would shrink by 2 until its two kinks disappeared. Hence none exists; there are no \(pp\) intervals either, and every kink is forward.

There are no assigned disappearing-chain values, so \(U_t\ge f_t\) throughout. The zero argument reduces to a length-1 mixed interval leading to a kink that survives forever, and is valid.

An initial overlap has sign \(+\), so it contributes nothing to \(Q_0\). Therefore
\[
Q_0\le\delta-\#\{\text{initial overlaps}\}\le L_0,
\]
giving \(\Delta\le\Lambda\). Constancy of the overlap count is not required.

**4. Programs and independent computations**

**The description of `check9.py` at note line 117 NEEDS FIX.**

The program performs useful checks, but does not literally assert every listed proof step:

- **Lemma D:** lines 92–94 assert
  \[
  \sum_I|A(m_I)-A(m'_I)|
  \le\text{total future loss}.
  \]
  It does not maintain the individual descendant budgets \(g_t(I)\). This is weaker than checking the specified allocation interval by interval.
- **Lemma C(b):** line 102 checks the aggregate inequality over cycles with terminal survivors, rather than each cycle’s actual length contribution.
- **Lemma B:** endpoint persistence is checked at lines 72 and 91, but its complete length-and-sign transition table is not separately asserted.
- **(★) and the final inequality:** lines 96 and 99 record minima with `low`; they do not assert their nonnegativity.
- **Failure exit status:** in `real` mode, lines 121–122 catch assertion failures and continue. The program can exit successfully after reporting failures. An injected assertion produced **7 failures and exit status 0**.
- **`run9.sh`:** line 3 reports unsuccessful commands with `echo` but does not reliably propagate failure.

The checks of interval parity, In sides, the computed minimum \(U=0\), and nesting structure remain valuable. They do not test the false implication used in Lemma E.

I reran `check9.py real 3 44`: **6,711 histories, 260,194 laps, 990 vanishing chains, and 4 nested-pair counter events**, with no reported assertion failure. The frozen real logs sum to the stated **17,052 histories and 35 nested counter events**; I checked that accounting but did not independently reproduce the entire range through 60.

The independent programs and outputs are retained in the assigned working folder:

- `direct.cpp`: Boolean-rule simulation;
- `inspect_direct.py`: geometry from row bits, cycle deletion, per-cycle accounting, individual \(g\)-budgets, U construction, and theorem inequalities;
- `compare_rows.py`: comparison with submitted row generation;
- `periods.cpp`: certified least-period checks;
- `author_target.log`: submitted construction’s values for the decisive nested example.

The independent geometric checker identifies In intervals from agreement of the actual row bits, rather than obtaining them by alternating from a chosen mark.

| Independent test | Inputs | Non-(H), \(\kappa>0\) histories | Audited laps | Failures |
|---|---:|---:|---:|---:|
| All coprime \(a<b\), \(3\le a+b\le44\), all residues | 8,969 | 6,711 | 293,749 | 0 |
| Random maximal-independent initial rows, \(5\le h\le40\), seed 691 | 10,000 | 6,331 | 219,287 | 0 |
| Exhaustive rooted odd kink-gap compositions, gaps \(\ge3\), \(3\le h\le24\), all no-overlap shifts | 7,304 | 3,630 | 117,532 | 0 |

For arbitrary starts, I prescribed an \(h\)-periodic prehistory and evolved the same Boolean recurrence with \(a=1,b=h-1\). These are additional initial-condition tests, not ordinary games with the usual zero prehistory.

Of the 10,000 random starts, **6,118** are not any ordinary initial row for the same \(h\), even allowing circular rotation; **3,845** of those have no initial overlap.

For the actual games:

- Theorem 9 was checked on **5,220** applicable positive-kink histories.
- The general Theorem 11 bound was checked on all **6,711** positive-kink histories.
- Its final-\(+\), no-disappearance assertion was checked on **3,456** histories.
- Four nested-chain events were audited. The negative virtual mark values above occurred at the two inner kinks of the specified example.
- Even the stronger unrestricted observation \(\Delta\le\Lambda\) held in all 6,711 histories. This remains numerical outside the proved cases.

The independent Boolean rows agree with the submitted generator on all **6,963 nonfixed histories**, including kinkless cases. I also ran `count.cpp 3 44 d`; it completed successfully, compared all **8,969** triples with the Boolean rule, and reported zero recursion discrepancies.

For Corollary 10, `periods.cpp` checked **10,590 games** from **5,295 no-overlap residue classes** with \(a+b\le40\), using the two representatives in
\[
\lceil N_1\rceil\le c<\lceil N_1\rceil+2h.
\]
All least periods were certified and had the predicted type: **3,778 plus, 4,196 minus, and 2,616 (H)** cases.

The period routine finds the smallest period of a terminal word and requires at least \(c\) consecutive agreements, which propagate indefinitely by the recurrence. Any smaller eventual period would also be a period of that terminal word, contradicting minimality.

All these are **finite numerical results**, not substitutes for the missing general proof.

**5. Literature and execution record**

**Literature: ADEQUATE as a limited search; no novelty claim warranted.**

On **2026-12-25**, I searched for subtraction-game period bounds, the fixed-two-moves/varying-third-move problem, the \(\Delta,\Lambda\) terminology, and no-overlap kink arguments. Searches included arXiv, OEIS, and targeted web searches of `the-omega-institute/trureturing` and `lefttosolve2/open-math-agents`.

Relevant sources inspected were:

- Ward’s three-move period conjecture, which supplies the broader classification context. [Ward, arXiv:1606.04029](https://arxiv.org/abs/1606.04029)
- Zhang’s fixed-set/varying-move results, including the July 30, 2025 version and its explicit special-family formulas. These establish relevant prior work but do not supply the present general kink estimate. [Zhang, author’s version](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)
- Low’s equality of outcome and Grundy least eventual periods for at most three moves, relevant to transferring the period conclusion. [Low, arXiv:2612.36820](https://arxiv.org/abs/2612.36820)
- Manabe’s classification of purely periodic three-move games; its abstract expressly distinguishes the unresolved determination of general positive-preperiod least periods. [Manabe, arXiv:2609.05358v3](https://arxiv.org/abs/2609.05358v3)

I found no matching proof of the no-overlap inequality in this limited search. That is not a priority determination. The attempted opening of arXiv:2612.40476 failed, so its contents were not reviewed. No MathOverflow or Stack Exchange API was accessed.

At most two computational jobs ran concurrently. Their arrays and per-history graph storage were far below 4 GB per job. No Lean process ran. The environment denied the attempted priority adjustment with `nice`; no permission change was attempted. Frozen sources were not modified.

**Required disposition:** retain Theorem 9 and Corollary 10 with the restricted proof above; retain Theorem 11’s no-disappearance positive-sign assertion; mark its general inequality unproved pending repairs to D/E; correct the checker’s coverage description and failure handling.

**Final verification: 2026-12-25 21:57:48 JST.**

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The note is not published. Theorem 9 of the note is Theorem 1 of AMR-2026-078, and the general inequality of Theorem 11 is Corollary 5 in version 1 of it, with a different proof; version 2 has a stronger inequality instead. SHA-256 of the original report: `68c6fc6342624f5c7606a1e5f5f1a1e46e53b2d9d3919ea1d4f0579574dc0519`.
