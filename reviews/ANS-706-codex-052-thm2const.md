# ANS-706: Confirmation review of explicit upper constants

**Verdict: ADEQUATE for all three requested checks. No correction is required.**

References are relative to the frozen `common-subtrees-of-several-trees/` folder. I compared the changes against the snapshot reviewed in ANS-698. The four previously reviewed Lean files are byte-identical to that snapshot. I did not compile or run Lean.

The mathematical checks below are deductive source-level checks. Compilation counts, timings, resource measurements and printed axiom sets remain author-reported evidence; this review does not independently certify them.

**1. The four new theorem statements — ADEQUATE.**

| Declaration | Source lines | Statement and verdict |
|---|---|---|
| `upper_even_explicit` | `lean/Thm2Const.lean:113–114` | **ADEQUATE.** For every natural \(p\ge1\) and \(m\ge2\), \(\log_2 M_{2p}(m)\le4(32p)^p m^p\). |
| `upper_odd_explicit` | `lean/Thm2Const.lean:149–151` | **ADEQUATE.** For every natural \(p\ge1\) and \(m\ge2\), \(\log_2 M_{2p+1}(m)\le19(32(p+1))^p m^p\log_2m\). |
| `thm2_order_even_explicit` | `lean/Thm2Const.lean:188–191` | **ADEQUATE.** For \(p\ge1\) and \(m\ge8p\), it combines \(m^p\le(8p)^p\log_2M_{2p}(m)\) with the explicit even upper bound. |
| `thm2_order_odd_explicit` | `lean/Thm2Const.lean:196–201` | **ADEQUATE.** For \(p\ge1\) and \(m\ge(8p+4)^2\), it combines \(m^p\log_2m\le2(8p+4)^p\log_2M_{2p+1}(m)\) with the explicit odd upper bound. |

These agree with `paper.md:37,323–329`, `README.md:18,35`, and `lean/README.md:224–228`.

The constants are explicit functions of \(p\), independent of \(m\), and occur directly in the conclusions. The upper bounds hold for **all** \(m\ge2\); the larger thresholds belong to the combined lower-and-upper statements. Every logarithm in these declarations is `Real.logb 2`, matching `paper.md:21` and `lean/README.md:210`.

There is no weakening through natural-number arithmetic: the displayed bounds compare real quantities with natural exponents. The subtraction used inside the even proof is justified by \(p\ge1\) (`Thm2Const.lean:115–119`). The combined statements’ hypotheses imply \(m\ge2\). The previously reviewed non-vacuity argument remains applicable because `MkBasic.lean` and the definition of `Mk` are unchanged.

**Derivation from Theorem 3 — ADEQUATE.**

The paper’s recurrence and bracket (`paper.md:39–48`) match `ar` and `B7` (`SeveralTrees.lean:7211–7217,10909–10910`), and `thm3` retains precisely
\[
\log_2M_k(m)\le1+2^{k-1}B_k(m)
\]
(`SeveralTrees.lean:11010–11011`).

For \(m\ge2\), nonnegativity of \(a_r(m)\) and \(\log_2(r+3)\le r+3\) give
\[
a_{r+2}(m)+2\le4m(r+3)(a_r(m)+2).
\]
Induction from \(a_1(m)=2m\) and \(a_0(m)=\log_2m\ge1\) yields
\[
a_{2p-1}(m)+2\le(8pm)^p,\qquad
a_{2p}(m)+2\le3(8(p+1)m)^p\log_2m.
\]
These are the bounds proved at `Thm2Const.lean:18–95`.

The remainder of the bracket satisfies
\[
R_k(m):=(11+4\log_2k)\lceil\log_2m\rceil+2+\log_2k
\le(13+5k)m,
\]
using \(\lceil\log_2m\rceil\le m\), \(\log_2k\le k\), and \(m\ge2\). This matches `Thm2Const.lean:98–109`.

For \(p\ge1\), set \(X=(8pm)^p\). Then \(X\ge8pm\), so
\[
R_{2p}(m)\le(13+10p)m\le3X,\qquad B_{2p}(m)\le6X.
\]
Since \(4^pX\ge1\),
\[
1+2^{2p-1}6X
=1+3\cdot4^pX
\le4\cdot4^pX
=4(32p)^pm^p.
\]

For the odd case, set \(Z=(8(p+1)m)^p\log_2m\). Then \(Z\ge8(p+1)m\), giving
\[
R_{2p+1}(m)\le(18+10p)m\le15Z,\qquad B_{2p+1}(m)\le18Z.
\]
Consequently,
\[
1+2^{2p}18Z\le19\cdot4^pZ
=19(32(p+1))^pm^p\log_2m.
\]

Thus both constants follow consistently from Theorem 3, including its additive \(1\) and factor \(2^{k-1}\). The explanations in `paper.md:351` and `lean/README.md:233` are **ADEQUATE**.

**2. The two sentences previously marked NEEDS FIX — both fixed.**

| Previous issue | Current location | Verdict |
|---|---|---|
| `B7_even` and `B7_odd` were described as directly bounding \(a_r\). | `lean/README.md:231`; corresponding explanation at `paper.md:351` | **ADEQUATE.** The text now correctly says they bound `B7`, using the separate `ar_odd_le` and `ar_even_le` bounds. It also distinguishes the existential constants in `Thm2Order.lean` from the explicit constants in `Thm2Const.lean`. |
| “The other statements compare real numbers” was too broad. | `lean/README.md:237` | **ADEQUATE.** The replacement identifies the quantitative conclusions that compare real numbers and explicitly acknowledges the natural-number and propositional statements in `lower_mk`, `pick_h` and `MkBasic`. The added description of `Thm2Const.lean` is correct. |

**3. Statements about machine-checked coverage — ADEQUATE.**

No changed sentence in the three documents overstates the formalized coverage.

- `paper.md:3,5,37,53,264,278,323–329,351,374` correctly describes the new explicit bounds and distinguishes this addition from the seven statements reviewed in ANS-698.
- `README.md:17–18,24,30,35–39` correctly separates the earlier existential upper bounds from the new explicit bounds and does not attribute compilation to the reviewer.
- `lean/README.md:3,21,25,210,224–241,257–266` correctly identifies the five files, their imports, the theorem ranges and the remaining exclusions.

The new source contains no `sorry`, `admit`, `unsafe`, or additional `axiom` declaration. Its four final `#print axioms` commands are at `Thm2Const.lean:207–210`; I did not execute them. The documents’ compilation and axiom claims therefore remain author-reported, consistently distinguished from this source-level review.

---

*Editorial note (2026-12-26; added on publication, not part of the report).* The line numbers refer to the text of version 6 of [AMR-2026-052](../papers/common-subtrees-of-several-trees/paper.md) before the last changes. After this report only the statements about the reviews and about the number of compilations in `paper.md`, `README.md` and `lean/README.md` and the checksum files were changed; the Lean files are published unchanged. In this copy the request number in the title is replaced; nothing else was changed. SHA-256 of the original report: `4321d6d19649fae9f28735517c1dd0ad579d35e28d97dc774847216a19e77151`.
