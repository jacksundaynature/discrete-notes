# Fidelity Review

**Verdict:** The definitions and claimed mathematical scope are **CORRECT**, with qualifications about the statements named `lemma4` and `theorem2_first`. Independent Lean compilation remains **GAP / unverified**.

References below use the frozen-stage filenames.

1. **CORRECT — definitions and Lemma 4, with a scope qualification.**

   `SFour.lean:13–48` faithfully implements 041 §1: `nx` is \(w'=(w+s)\bmod a\); `dd` includes the identification \(K=0\); `clO` and `life` give the stated classes and lives. `B` implements (2), including the essential \(+1\) in its S branch. `loss`, `Hit`, `SurvS`, and `SurvO` match the paper. In particular, survival quantifies over **all** turns for one fixed particle.

   The named `lemma4` (`SFour.lean:125–136`) is **not literally the paper’s two-clause statement**. It identifies the number of positive signs encountered by \(w\) through turn \(t\) with \(B_{w'}(t)\). `QLife.lean:26–32` defines these sign counts. Since
   \[
   vcol(t+1,w)=vcol(t,w'),
   \]
   and \(w\mapsto w'\) permutes the particles, this equality also identifies \(B_w(t)\) with the number of S signs among the first \(t\) terms of \(\Sigma_w\).

   The loss interpretation additionally uses `state_w`, `alive_iff`, and `loss_succ` (`SFour.lean:138–166`), together with `QLife.lean:34–62`. Thus the **combined formalization** covers Lemma 4 and (2); attributing both clauses solely to the declaration `lemma4` would be imprecise.

2. **CORRECT — `theorem2_first` and `surv_iff`, as a reformulation.**

   `theorem2_first` (`SFour.lean:260–267`) uses exactly condition (1), after multiplying by \(a>0\) and substituting \(k=2m\). Its residue hypotheses give the paper’s \(j\) and \(s\). It concludes:

   - no hits after turn \(k-1\), and every life is at most \(m\);
   - S and O do not both survive;
   - existence of the **least positive eventual period** \(p\);
   - periodicity with this \(p\) from \((k+2)c\), hence \(\ell\le(k+2)c\);
   - \(p=c+a\) iff S survives, \(p=c+ka\) iff O survives, and \(p\mid Ka\) if neither survives.

   Positivity of eventual periods is explicit in `RPer.lean:15`; the preperiod bound is expressed by tail periodicity rather than a separately defined \(\ell\).

   **The \(E\) bridge is mathematically complete but not separately formalized.** The hit bound makes the paper’s \(D\) well-defined and gives \(D\le k-1\). When S survives, its largest life \(l\) exists and satisfies
   \[
   l-1\le m-1\le k-1.
   \]
   Consequently \(E=\max(D,l-1)\le k-1\); otherwise \(E=D\le k-1\). Given the automatic life bound, \(D\le k-1\) and \(E\le k-1\) are equivalent here. The pair “bounded hits and lives” is not an abstract logical restatement of the \(E\)-bound alone.

   `surv_iff` (`SFour.lean:215–253`) matches all three rows of 035’s table (`paper.md:27–33`). The definitions in `QStable.lean:29–34` preserve the strict inequalities, equality boundaries, and the exceptional row \(j=k\). No additional game-size hypothesis is needed for this recursion-level classification.

3. **GAP — independent build and axiom report unavailable.**

   I did **not** execute `build_041.sh` or Lean. The mandatory shared lock requires writing outside the working folder authorized for this task. I therefore could not acquire it and did not bypass the restriction.

   Accordingly, I obtained **no fresh `#print axioms` output**. The four commands are present at `SFour.lean:288–291`; the expected axioms are `propext`, `Classical.choice`, and `Quot.sound`, but that dependency list is not independently confirmed here.

   **Verified static/numerical evidence:** all five submitted SHA-256 entries match. A scan of 19 production Lean sources found no `sorry`, `native_decide`, extra axiom declarations, `unsafe`, or `implemented_by`. My independent sign/life simulation checked all **4,680** cases with \(2\le m\le7\), \(1\le a\le12\), and all valid \(j,s\): zero discrepancies in sign counts, losses, survivor classification, or the \(D,E\) bounds. Every simulation reached a repeated complete state. These checks do not replace compilation.

4. **CORRECT — restricted description of Lean coverage.**

   Following a successful kernel build, the accurate claim is: **041’s Lemma 4 and recurrence (2), the universal \(E\le k-1\) consequence, the bound \(\ell\le(k+2)c\) under (1), and the associated survivor/least-period classification have Lean formalizations.** The \(E\)-claim uses the elementary bridge above; there is no declaration directly mentioning \(E\).

   Do **not** extend that claim to Theorem 1’s explicit preperiod formula, Lemmas 5–6, Corollary 3, the odd-\(j\) bound \(E\le k-3\), or the sharpness example \(E=k-1\).

   This review establishes source fidelity and the stated numerical checks, **not an independent successful Lean rebuild**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about Lean files for parts of [AMR-2026-041](../papers/subtraction-games-a-ka-c-preperiod/paper.md); the paper is quoted in version 1, and [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md) in version 2. The files are published in [`lean/`](../papers/subtraction-games-a-ka-c/lean/README.md) of AMR-2026-035 under other names, with the namespace `Subtr035` in place of `Subtr` and with changed comments, so the line numbers refer to the submitted files. New names: `SFour` is `Theorem2Of041`, `QLife` `SignCounts`, `QStable` `Stability`, `RPer` `Relations`. `build_041.sh` was replaced by a new script `build.sh`. *On the build, which the report lists as a gap:* the reviewer could not run Lean. On 2026-12-24 Claude, in an instance other than the one that wrote the files, compiled the submitted files from scratch. All of them compiled, five deliberately wrong files were rejected, and `theorem1`, `theoremF`, `theorem2_first`, `lemma4` and `surv_iff` use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The published files were compiled with their `build.sh` by the instance that wrote them, with the same result. No other AI system and no human has compiled them. The programs written for the review are not included. The request number and names of internal folders and files were removed or replaced; nothing else was changed. SHA-256 of the original report: `76fabe50514f6145db373da2206b282e3dbbd68c640f02689f0c338059cb13a6`.
