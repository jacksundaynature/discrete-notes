**Verdict:** Items 1–4 are **CORRECT**, with the scope qualifications below. Item 5 has a **GAP in independent build verification**: I did not run Lean. No mathematical fidelity error was found.

References below use the submitted `Subtr041` sources, the imported `Subtr035` sources, and the published version-2 `paper.md`.

1. **CORRECT — `theorem1_041` faithfully states Theorem 1.**

   The statement at `Preperiod.lean:495–500` has precisely the paper’s parameter assumptions and condition (1). With \(k=2m\), its hypothesis
   \[
   2\bigl(2m(2m+2)+(m+8)(2m+1)\bigr)a\le c
   \]
   is equivalent to condition (1), since \(a\ge1\). The equalities defining `j` and `s` impose the paper’s canonical quotient and remainder; they are not additional restrictions.

   The conclusion gives `LeastPre g 0` when \(E=0\). When \(E\ge1\), it supplies a greatest value \(M\) of the selected expressions and a natural number \(L\) satisfying
   \[
   L=Ec+M,\qquad \operatorname{LeastPre}(g,L).
   \]
   Thus it asserts the exact preperiod, including the \(w+1\) term, rather than merely an upper bound.

   The definitions agree with the paper:

   - `Theorem2Of041.lean:14–48` defines the predecessor, normalized \(d\), classes, lives, recursion \(B\), losses, hits, and survival exactly as in `paper.md:19–29`.
   - `lastHit` is \(D\). `lastHit_spec` proves boundedness and attainment when \(D\ge1\), and explicitly handles the empty hit set (`Preperiod.lean:86–100`).
   - `topLife` is the maximum S-life. When S survives, `topLife_spec` proves attainment and \(1\le l\le m\) (`Preperiod.lean:102–128`).
   - `lastTurn` is \(\max(D,l-1)\) when S survives and \(D\) otherwise (`Preperiod.lean:20–21`). Natural subtraction causes no discrepancy because \(l\ge1\) in the S-survivor case.

   `Sel` and `Cw` dispatch to the following definitions (`Preperiod.lean:25–35`; `Visits.lean:14–28`), with \(f=f_w(E-1)\):

   | Case | Selected particles | Formalized \(C_w\) |
   |---|---|---|
   | S survives, \(E\ge l\) | S particles hit in turn \(E\) | \(2l-k-2+E+f(k-1)\) |
   | S survives, \(E=l-1\) | S particles of life \(l\) | \(E(k+2)-k-1+4\mathbf1_{m=2}\) |
   | O survives | O particles hit in turn \(E\) | \(Ek-2(l_w-f)\) |
   | Neither survives | All particles hit in turn \(E\) | \(Ek-2\) for O; \(l_w(k+1)+E-2k-1\) for S |

   These are exactly the four rows of `paper.md:39–44`. Although `selS` uses an `else` branch for \(E<l\), the definition of \(E\) forces \(E=l-1\) there. The exceptional **+4 for \(m=2\)** is explicitly present at `Visits.lean:19`.

   `LeastPre` also has the required meaning (`Preperiod.lean:38–39`): it selects the least positive eventual period, then the least starting index for that period. Positivity is included in `EvPer` (`Relations.lean:15`).

   The use of a convenient period \(c+a\), \(c+ka\), or \(Ka\) does not weaken this assertion. `EvPer.from` proves that every eventual period holds from any index from which some positive period holds (`Relations.lean:23–28`). Consequently, the last mismatch for the convenient period determines the onset of the least period, as formalized by `leastPre_of` (`Preperiod.lean:42–48`).

   **No hidden hypothesis or vacuity was found.** In particular:

   - Nonemptiness of the selected set is proved in the three cases (`Preperiod.lean:310–320`, `393–401`, and `478–480`).
   - `IsGreatest` includes membership, so the asserted maximum cannot describe an empty set.
   - Integer-valued corrections are retained in the equality for \(L\); the conversion to a natural number is justified by a nonnegativity proof (`Preperiod.lean:65–68`).
   - `IsGrundy` is the mex recurrence, with existence and uniqueness for positive moves proved in `Columns.lean:17–41`.

2. **CORRECT — `lastTurn_le` is \(E\le k-1\), with \(E\) defined, without condition (1).**

   Its complete statement is at `Preperiod.lean:485–486`. Its hypotheses are only
   \[
   m\ge2,\qquad s<a,\qquad 0\le j\le2m,
   \]
   where \(m,a,s\) are natural numbers. Hence \(0\le s<a\) and \(a\ge1\) are encoded.

   There is no hypothesis involving \(c\), a Grundy sequence, or condition (1). The proof combines the unconditional hit bound with `topLife ≤ m` (`Preperiod.lean:487–491`). The auxiliary choice \(e=j\), \(q=0\) is a proof instantiation, not an additional assumption.

   This formalizes the general \(E\le k-1\) clause of Theorem 2. It does not assert the sharper odd-\(j\) bound.

3. **CORRECT — the restricted formalizations and CORRESPONDENCE note 1 are accurately described.**

   The coverage is properly qualified as “the forms needed,” rather than the literal complete statements of both lemmas.

   For Lemma 5(1), `Rows.lean:30–54` treats \(\gamma=0\), and `Rows.lean:84–141` treats \(\gamma=1\), including the exceptional \(m=2\) case. The no-difference case \(\gamma=0,\varepsilon=1\) follows directly from the transition definitions and is used in `Visits.lean:100–108`. The \(\gamma\ge2\) formula is absent, as disclosed.

   For Lemma 5(2), `o_eq` and `o_ne` give the last difference for sign \(1\) (`Rows.lean:57–81`); the sign \(-1\) equality is handled directly in `Visits.lean:254–256`.

   For Lemma 5(3), the two output-state comparisons have last offsets
   \[
   \nu_O=K+1,\qquad \nu_S=K
   \]
   from the output state’s own anchor (`Rows.lean:144–165`). Restoring the anchor displacement gives the paper’s four values:

   | Input state and sign | Output state | Anchor displacement | Last offset from input anchor |
   |---|---|---:|---:|
   | \(\mathbf O_1,-1\) | \(\mathbf O_1\) | \(k\) | \(2K\) |
   | \(\mathbf O_2,1\) | \(\mathbf O_1\) | \(k+2\) | \(2K+2\) |
   | \(\mathbf S_{m-1,u},-1\) | \(\mathbf S_{m,0}\) | \(k\) | \(2k+1\) |
   | \(\mathbf S_{m,0},1\) | \(\mathbf S_{m,0}\) | \(1\) | \(k+2\) |

   The two remaining transitions produce the zero state and therefore no \(K\)-shift difference.

   The same comparisons cover Lemma 6. In turn 0, a life-1 O particle has anchor offset \(k-3\), giving
   \[
   (k-3)+(K+1)=2k-1.
   \]
   A life-1 S particle has anchor offset \(2-K\), giving
   \[
   (2-K)+K=2.
   \]
   These use `startAn` (`Turns.lean:19`). `N_state`, `N_visit`, and `N_sel` apply the output-state formulation uniformly, including turn 0 (`Visits.lean:277–323`).

   Thus the explanation at `CORRESPONDENCE.md:43–44` is correct.

4. **CORRECT — the expanded “checked in Lean” scope should remain explicitly limited.**

   Subject to the build-evidence qualification in item 5, the supported description is:

   > Theorem 1, including its exact preperiod formula, all four table rows, and the exceptional correction for \(m=2\), is formalized in Lean as `theorem1_041`. The quantity \(E\) is defined, and its unconditional bound \(E\le k-1\) is formalized as `lastTurn_le`. The existing formalization also supplies the preperiod bound \(\ell\le(k+2)c\) under condition (1), the survivor-dependent least-period classification, Lemma 4 in its stated reformulation, and the restricted forms of Lemmas 5 and 6 needed for Theorem 1.

   It should still explicitly exclude:

   - Corollary 3;
   - Lemma 5(1) for \(\gamma\ge2\);
   - \(E\le k-3\) for odd \(j\);
   - the sharpness family \(E=k-1\), including its formula \(\ell=(k-1)c-m\).

   The new files do not justify saying that **all of AMR-2026-041** is checked in Lean. The published status paragraph at `paper.md:5` also needs updating: its statements that \(E\) is undefined and Theorem 1 is unformalized describe the earlier scope.

5. **GAP — no fresh independent Lean build or axiom query was performed.**

   `build_all.sh:10–13` requires creating and removing the shared lock outside the permitted working directory. That location is outside this session’s write authorization; the lock was also present when inspected. I therefore did not run the script or start Lean without the lock.

   The supplied `build_log.txt:2–68` records successful compilation of all 19 imported modules and all six new modules. Its lines 67–68 report:

   ```text
   'Subtr035.theorem1_041' depends on axioms: [propext, Classical.choice, Quot.sound]
   'Subtr035.lastTurn_le' depends on axioms: [propext, Classical.choice, Quot.sound]
   ```

   These are **reported results from the supplied log**, not independently reproduced results.

   I independently verified all 13 entries of `SHA256.txt` and byte identity of the 19 imported `Subtr035` sources with the published sources. A textual scan of the 25 Lean sources found no `sorry`, `admit`, custom `axiom` declaration, or `native_decide` outside comments. That scan does not replace kernel compilation.

   **Numerical verification performed:** an independently written checker compared the paper’s recursion with a separate sign-and-life simulation, then checked the formula and least period against directly computed mex values in **1,620 games**:
   \[
   2\le m\le6,\quad1\le a\le8,\quad
   Ba\le c<(B+K)a,
   \]
   where \(B=2(k(k+2)+(m+8)K)\). It compared shifts through \(n=(k+4)c\); the largest computed Grundy index was 97,047. There were **zero discrepancies**, with all four table rows and \(E=0\) represented.

   I also reran the supplied checker: its **508 cases had zero discrepancies**, reproducing its reported row-sensitivity counts. Lean mutation tests were not rerun.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about Lean files for Theorem 1 of [AMR-2026-041](../papers/subtraction-games-a-ka-c-preperiod/paper.md), which it quotes in version 2. The files are published in [`lean/Subtr041/`](../papers/subtraction-games-a-ka-c/lean/README.md) of [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md) under the same names, with the namespace `Subtr041` in place of `Subtr035`, one more line `open Subtr035` in each file, and changed comments in `Rows` and `Preperiod`, so the line numbers for the `Subtr041` files refer to the submitted files. The code is otherwise the same. The statements about Lean in the paper, which the report calls outdated, were changed in version 3 along the lines of item 4. *On the build, which the report lists as a gap:* on 2026-12-24 Claude, in an instance other than the one that wrote the files, compiled the submitted files, together with the 19 files that they import, from scratch. All of them compiled, and `theorem1_041` and `lastTurn_le` use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The published files were compiled with their `build.sh` by the instance that wrote them, with the same result. No other AI system and no human has compiled them. `CORRESPONDENCE.md`, which is in Japanese, `build_all.sh`, `build_log.txt`, `SHA256.txt`, the supplied checker and the program written for the review are not included. One word (“frozen”) was replaced; nothing else was changed. SHA-256 of the original report: `316fff7f72c8601d0d4bf987c5d856cd9ae76e40cc3b274cfb2732f29704ab32`.
