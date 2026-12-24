# Lean fidelity review

**Verdict: items 1–5 are CORRECT, with the scope qualifications below. No mathematical fidelity error was found. Independent Lean compilation remains GAP / unverified; I did not start Lean.**

New-source references below refer to the submitted files; imported-source references refer to the files published with version 3. Paper references are to the published version-3 texts.

Write
\[
k=2m,\qquad K=k+1,\qquad
C_m=2\bigl(k(k+2)+(m+8)K\bigr).
\]
Thus condition (1) of 041 is \(C_ma\le c\).

**1. CORRECT — `linear_even` proves the even-\(k\ge4\) part of 035 Corollary 2.**

**PROVED / source fidelity.** The statement at `Subtr041/Linear.lean:192–195` has the required quantifier order:
\[
\forall m,a,r,\quad
\exists A,B,A',B'\in\mathbb Z,\quad
\forall c,g,\quad \cdots .
\]
The coefficients therefore depend only on \(m,a,r\), and are chosen before both \(c\) and \(g\).

Its conclusion supplies the **least positive eventual period** \(p\), the least starting index \(L\) for that period, and
\[
L=Ac+B,\qquad p=A'c+B'.
\]
Positivity is part of `EvPer` (`Subtr035/Relations.lean:15`). The two minimality assertions at `Linear.lean:194` identify precisely the paper’s \(p\) and \(\ell\).

The restriction \(C_ma\le c\) leaves no asymptotic gap. For fixed \(m,a\), take
\[
N_0=C_ma,\qquad\text{modulus }Ka.
\]
The result then holds for every \(c\ge N_0\) in every residue class. This proves the paper’s “for all sufficiently large \(c\)” conclusion, with an explicit threshold and modulus. It is not merely a result along a sparse subsequence. Although the declaration permits arbitrary natural \(r\), every genuine residue \(0\le r<Ka\) is included; larger \(r\) gives only a harmless vacuous case.

There is also no hidden existence assumption: `IsGrundy` is the mex recurrence, and existence for positive moves is proved at `Subtr035/Columns.lean:30–41`. The threshold ensures positive moves and \(c>ka\).

The preperiod argument is sound. `InClass.js` fixes \(j=r/a\) and \(s=r\bmod a\) throughout a class (`Linear.lean:120–125`). Consequently \(E\), the selected particles and the correction maximum in `theorem1_041` are independent of \(c\). `preperiod_linear` uses uniqueness of that maximum and of the least preperiod (`Linear.lean:128–142`). Its fallback branch cannot discard an admissible game: such a game would supply the supposedly nonexistent maximum.

**The neither-survives case is fully supported.** Divisibility \(p\mid Ka\) alone would not prove constancy of \(p\), but the development supplies the missing argument:

- `run_shift` preserves states and signs when \(e'=e+Ki\), and changes the turn-\(t\) anchor by \(Ki(t+1)\) (`Linear.lean:17–36`).
- `tail_form` expresses each dead column by its final type (`Linear.lean:42–93`).
- `same_tail` therefore proves actual equality of the two sequences beyond a common index, rather than equality only after a phase shift (`Linear.lean:96–104`).
- In `period_linear`, neither surviving class implies that all particles are dead after \(T=k-1\); condition (1) supplies the required delay bounds (`Linear.lean:164–182`).
- Equal tails have identical sets of eventual periods, hence identical least periods (`Linear.lean:183–186`).

Thus the least period is \(c+a\), \(c+ka\), or a class-dependent constant. The formal proof does not require Pan’s theorem.

**2. CORRECT — `lastTurn_le_odd` states \(E\le k-3\) without condition (1).**

**PROVED / source fidelity.** The complete hypotheses at `Subtr041/OddBound.lean:98–99` are
\[
m\ge2,\qquad s<a,\qquad 0\le j\le2m,\qquad j\bmod2=1,
\]
with \(m,a,s\) natural. They encode \(a\ge1\) and \(0\le s<a\), including \(s=0\). There is no hypothesis about \(c\), a Grundy sequence, or condition (1).

The quantity `lastTurn` is exactly the paper’s \(E\): it is \(D\) unless S survives, and \(\max(D,l-1)\) otherwise (`Subtr041/Preperiod.lean:18–26`).

The proof establishes both necessary bounds:

- `hit_le_odd` uses the odd-\(j\) stream family with weight \(W=m\), obtaining no hits after \(2W-3=k-3\) (`OddBound.lean:58–95`).
- If S survives, its largest life satisfies \(l\le m-1\). Hence
  \[
  l-1\le m-2\le2m-3.
  \]
  This is handled at `OddBound.lean:111–114`.

The auxiliary instantiation \(e=j,\ q=0\) is a proof choice, not an additional size assumption.

**3. CORRECT — `slope_family` proves the sharpness family under (1).**

**PROVED / source fidelity.** `Subtr041/Families.lean:101–103` assumes exactly
\[
m\ge2,\quad a\ge m+2,\quad C_ma\le c,\quad
\lfloor c/a\rfloor\bmod K=k-2,\quad c\bmod a=1,
\]
together with the mex recurrence, and concludes
\[
E=k-1,\qquad \operatorname{LeastPre}\bigl(g,(k-1)c-m\bigr).
\]

Moreover, `slope_lastTurn` proves \(E=k-1\) **without** condition (1), or any \(c\), at `Families.lean:76–98`.

The recursion calculation and correction term agree with the paper. The particle \(w=a-1\) is O with life \(m-1\); all other particles are S with life 1 (`Families.lean:42–48`). Put \(h=a-1-w\). The formula proved for \(B_w(t)\) at `Families.lean:51–63` counts the signs in
\[
\Sigma_w=
\begin{cases}
S^{2h}O^{m-h}S^\infty,&0\le h<m,\\
S^\infty,&h\ge m.
\end{cases}
\]
For \(h=0\), this reads \(O^mS^\infty\).

The last hit is in turn \(2m-1\), uniquely at
\[
w=a-1-m.
\]
S survives and its largest life is 1. At the selected particle, the correction is \(C_w=-1\), so
\[
\max_w(w+1+aC_w)=(a-1-m)+1-a=-m.
\]
These are precisely the calculations at `Families.lean:110–126`.

The natural-number subtraction in the conclusion does not truncate a negative integer: `Families.lean:127–131` proves \(m\le(2m-1)c\) before converting the subtraction to integers.

**4. CORRECT — `last_family` proves 035 Theorem 3’s formulas only under (1).**

**PROVED / source fidelity.** `Subtr041/Families.lean:160–162` gives
\[
p=c+a,\qquad
\ell=
\begin{cases}
c+6a,&m=2,\\
(m-1)(c+ka)-2a,&m\ge3,
\end{cases}
\]
under condition (1), \(j=k\), and \(0<c\bmod a<a\).

Its apparent assumption \(a\ge1\), rather than the paper’s \(a\ge2\), does not enlarge the family: the positive remainder forces \(a\ge2\).

The proof correctly specializes the recursion:

- every particle is S, with life \(m\) or 0;
- \(B_w(t)=t\) and every loss is zero;
- \(D=0\), S survives, \(l=m\), and \(E=m-1\).

See `Families.lean:139–155` and `174–186`. The selected correction is constant, and \(w=a-1\) attains the maximum (`Families.lean:192–199`). Substitution gives both formulas, including the exceptional extra \(4a\) when \(m=2\). Natural subtraction is justified at `Families.lean:203–207`.

**The narrower scope is accurately disclosed** in `Families.lean:8–9`, its theorem comment at line 159, and `CORRESPONDENCE.md:11`.

This restriction is substantial. Since
\[
C_m=K(6m+18)-2,
\]
within \(j=k,\ 0<s<a\), condition (1) is equivalent to \(q\ge6m+17\). The paper assumes only \(q\ge m-1\) (`035/paper.md:47`). Therefore this declaration does **not** formalize Theorem 3 throughout its published range, nor does it supply the whole-sequence word of Section 7.

**5. CORRECT — the combined development supports the following qualified coverage claims.**

**PROVED / source fidelity**, subject to the compilation-evidence distinction in item 6:

| Paper statement | Supported coverage |
|---|---|
| **035 Theorem 1** | Full statement under its own condition (1), including the least-period table and preperiod bound, as reviewed previously. |
| **035 Corollary 2, even \(k\ge4\)** | Fully represented by `linear_even`, with modulus \(Ka\) and explicit threshold \(C_ma\). |
| **035 Theorem 3** | Its period and preperiod formulas under **041 condition (1)** only. |
| **041 Theorem 1** | Full explicit preperiod formula under (1), including all four table rows and the \(m=2\) correction, via `theorem1_041`. |
| **041 Theorem 2** | All stated clauses are now represented: unconditional \(E\le k-1\); unconditional odd-\(j\) bound \(E\le k-3\); preperiod bound under (1); and the family attaining \(E=k-1\), with its preperiod formula under (1). |
| **041 Lemma 4 and survivor classification** | Covered by the previously reviewed reformulation and its supporting interpretation lemmas, together with `surv_iff`. |

Accordingly, `CORRESPONDENCE.md:15` is correct in saying that **041 Theorems 1 and 2** are present in the combined formalization. This does not mean that every lemma or proof argument in 041 is formalized.

The exclusions should remain explicit:

- 035 Corollary 2 for \(k=2\) and odd \(k\);
- 035 Theorem 3 for the remaining smaller \(c\);
- 035 Theorem 4 and the original Lemma 8 argument;
- 041 Corollary 3;
- 041 Lemma 5(1) for \(\gamma\ge2\), and the complete statements of Lemmas 5–6 as published.

The imported `theoremF` should still not be described as a formalization of the entire report 041.

**6. GAP — independent kernel compilation was not performed; the supplied build evidence is consistent.**

The shared lock was present when inspected. Acquiring it also requires writing outside this task’s permitted working folder. I did not acquire or bypass it, execute either build script, or start a Lean process.

The supplied `build_log.txt:2–75` records successful compilation of all **28 production modules**. Lines 69–75 record the three new modules and report exactly
```text
[propext, Classical.choice, Quot.sound]
```
for `linear_even`, `lastTurn_le_odd`, `slope_family`, and `last_family`. These are **supplied-log results**, not fresh axiom queries from this review.

**Verified source integrity:** all **10** entries in `SHA256.txt` match. All **25 imported production sources** are byte-identical to their published counterparts. A textual scan of all **28 production Lean sources**, after removing comments, found no `sorry`, `admit`, custom `axiom`, `native_decide`, `unsafe`, or `implemented_by`. This scan does not replace compilation.

**GAP — mutation-build evidence.** `CORRESPONDENCE.md:37` says that nine damaged copies fail and three unchanged copies compile. The replacements are specified in `gen_bad.py:3–12`, but the supplied build log contains production-module results, not those mutation results. I did not independently verify that claim. This is an evidence limitation, not a mathematical gap in the four main statements.

**NUMERICAL — independent checks completed successfully.** My checker imports no author program. It compares the paper’s \(B\)-recursion with a separate sign-and-remaining-life simulation, running the latter until a complete state repeats. Direct game calculations use the mex definition.

| Check | Executed range | Result |
|---|---|---|
| Odd-\(j\) bound | \(2\le m\le10,\ 1\le a\le40\), every \(s<a\) and odd \(1\le j<2m\): **44,280 cases** | No violation of \(E\le k-3\). |
| Sharpness-family recursion | \(2\le m\le20,\ m+2\le a\le m+12\): **209 cases** | \(E=k-1\), S survives, and the final hit is uniquely at \(a-1-m\). |
| Affine formulas and least periods | Every residue for \((m,a)=(2,1\ldots5),(3,1\ldots3),(4,1\ldots2)\), three successive admissible \(c\) per residue: **144 classes, 432 games** | Both quantities affine; preperiod slope equals \(E\). |
| Neither-survives tails | **53 classes, 106 adjacent-\(c\) comparisons** from the preceding check | Equal tails; least periods constant. In 15 classes, \(p\) is a proper divisor of \(Ka\). |
| Sharpness-family games | \(2\le m\le8,\ a\in\{m+2,m+3,m+6\}\), two successive admissible \(c\): **42 games** | Exact preperiod and period agree. |
| \(j=k\) family | \(2\le m\le8,\ 2\le a\le8,\ 1\le s<a\), first admissible \(c\): **196 games** | Both formulas agree. Omitting the \(m=2\) exception fails in all 28 sampled \(m=2\) games. |

The **670 direct game calculations** computed **19,878,298 Grundy values**, with largest heap **355,369**. Each periodic tail was certified using a full \(c\)-position window, which propagates indefinitely through the deterministic mex recurrence. Primitive repeating words determine the least periods; preceding mismatches determine the least preperiods.

I also reran `check_cor2.py`, resolving its relative input at line 2 to the supplied `check_thm1.py`. Its output matched `check_cor2_out.txt` exactly, including the numerical controls. That replay is distinct from the independent checks above.

Reproduction files in the designated working folder are `audit.py`, `audit_results.json`, `audit_run.log`, `replay_supplied.py`, and the supplied-check replay logs.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* “035” is [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md) and “041” is [AMR-2026-041](../papers/subtraction-games-a-ka-c-preperiod/paper.md), both quoted in version 3. The new files `Linear.lean`, `OddBound.lean` and `Families.lean` are published without any change in [`lean/Subtr041/`](../papers/subtraction-games-a-ka-c/lean/README.md) of AMR-2026-035, and the files that they import are the same as in version 3, so the line numbers for the Lean files refer to the published files. *On item 6:* on 2026-12-24 Claude, in an instance other than the one that wrote the files, compiled the submitted files, together with the 25 files that they import, from scratch. All of them compiled, and the four theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The instance that wrote the files compiled the published folder with its `build.sh`, with the same result. No other AI system and no human has compiled them. The test builds of damaged copies, the second gap, are not used as evidence in the papers. After the report the statements about Lean in both papers, their README files and `lean/README.md` were changed; these texts were not reviewed. `CORRESPONDENCE.md`, which is in Japanese, `build_log.txt`, `SHA256.txt`, `gen_bad.py`, `check_cor2.py` with its output, `check_thm1.py` and the programs written for the review are not included. The request number was removed and names of internal folders were removed or replaced; nothing else was changed. SHA-256 of the original report: `c7017c95a1b94409044f49676ee677cf28c7586160a2aa5f9edcca6efdd74e04`.
