# ANS-698: Faithfulness of the version 6 Lean statements

**Verdict: ADEQUATE for all seven requested theorem statements, the definition of \(M_k(m)\), and non-vacuity. Two minor documentation sentences NEED FIX; no Lean statement needs changing.**

References below are relative to the frozen `common-subtrees-of-several-trees/` folder. All logarithms are to base 2.

I inspected the source and documentation without compiling or running Lean, as requested. Compilation results, resource measurements and printed axiom sets remain author-reported evidence. The mathematical conclusions below are deductive source-level checks, not numerical extrapolations.

**1. The seven theorem statements — ADEQUATE.**

| Declaration | Source lines | Verdict and correspondence |
|---|---|---|
| `thm3_loglog` | `lean/Thm3LogLog.lean:79–80` | **ADEQUATE.** For every natural \(k,m\ge2\), it states \(\log\log M_k(m)\le4k\log(km)\). The constant \(4\) is directly in the statement and independent of both parameters. |
| `lower_even` | `lean/Thm2Order.lean:49–50` | **ADEQUATE.** For \(p\ge1\) and \(m\ge8p\), it states \(m^p\le(8p)^p\log M_{2p}(m)\). |
| `lower_odd` | `lean/Thm2Order.lean:72–73` | **ADEQUATE.** For \(p\ge1\) and \(m\ge(8p+4)^2\), it states \(m^p\log m\le2(8p+4)^p\log M_{2p+1}(m)\). |
| `upper_even` | `lean/Thm2Order.lean:113–114` | **ADEQUATE.** For each \(p\ge1\), there exists \(C>0\) such that \(\log M_{2p}(m)\le Cm^p\) for every \(m\ge2\). |
| `upper_odd` | `lean/Thm2Order.lean:125–127` | **ADEQUATE.** For each \(p\ge1\), there exists \(C>0\) such that \(\log M_{2p+1}(m)\le Cm^p\log m\) for every \(m\ge2\). |
| `thm2_order_even` | `lean/Thm2Order.lean:147–150` | **ADEQUATE.** It states the eventual two-sided bound with existential \(c,C>0\) and natural threshold \(m_0\). This is the claimed \(\Theta_p(m^p)\) statement. |
| `thm2_order_odd` | `lean/Thm2Order.lean:160–163` | **ADEQUATE.** It states the corresponding eventual two-sided bound for \(m^p\log m\). |

These agree with `paper.md:37,53,314–319` and `lean/README.md:214–223`.

The quantifier order is correct: in the upper bounds, \(C\) is chosen before the universal quantifier over \(m\). It may depend on \(p\), but not on \(m\). The even and odd parametrizations cover exactly the intended \(k\ge2\).

The explicit lower constants occur directly in **`lower_even` and `lower_odd`**. The two `thm2_order_*` declarations existentially quantify their constants and thresholds; their proofs choose
\[
(c,m_0)=((8p)^{-p},8p)
\]
and
\[
(c,m_0)=\left(\frac1{2(8p+4)^p},(8p+4)^2\right),
\]
respectively (`Thm2Order.lean:154,167–168`). The documentation correctly distinguishes these facts.

There is no hidden weakening through arithmetic:

- The seven displayed conclusions compare real quantities. Their powers have natural exponents; there is no truncated division in those conclusions.
- `lower_mk` uses natural subtraction `k - 1`, safely under \(k\ge2\) (`Thm2Order.lean:20–21`).
- `pick_h` deliberately uses natural division, \(h=\lfloor m/(2k)\rfloor\), and explicitly proves all required properties under \(m\ge4k\) (`Thm2Order.lean:35–46`).
- The subsequent proof rewrites involving `p - 1` are justified by \(p\ge1\).
- All inequality directions match the paper.

In particular, the floor choice is sound: \(h\ge2\), \(k(h+1)<m\), and \(m\le4kh\). In the odd case, \(m\ge(4k)^2\) then gives \(h\ge\sqrt m\), hence \(\log h\ge\frac12\log m\). This yields precisely the stated lower constants.

**2. `Mk` and non-vacuity — ADEQUATE.**

`MkBasic.lean` imports the existing definition; it does not introduce another `Mk`.

The relevant definitions are:

- `MkProp`, `SeveralTrees.lean:11000–11003`: every tuple of \(k\) well-formed trees with leaf set `range n` has an \(m\)-element common agreement set.
- `Mk`, `SeveralTrees.lean:11006`: the infimum over natural \(n\) satisfying **both** \(n\ge1\) and `MkProp k m n`.
- `mast`, `SeveralTrees.lean:11054`: the greatest \(m\le n\) satisfying `MkProp k m n`.

These definitions quantify over arbitrary well-formed binary trees, without a plane-tree or caterpillar restriction. Rooted representations are compared as unrooted induced trees through `AgreeTT` (`SeveralTrees.lean:8488–8489`); the quartet equivalence is stated at lines 8499–8503.

The possible sources of vacuity are addressed:

1. For every \(n\ge1\), an admissible tree exists (`MkBasic.lean:16–18`). Thus the universal tree hypothesis is not empty.
2. `mkprop_le` proves `MkProp k m n → m ≤ n` for \(n\ge1\) (`MkBasic.lean:20–24`).
3. `mkprop_exists` constructs a positive admissible \(n\) for \(k,m\ge2\), using `thm3_main` (`MkBasic.lean:95–107`). Thus the defining set of the infimum is nonempty.
4. `mk_spec` proves membership at `Mk` itself (`MkBasic.lean:110–113`).
5. `mkprop_iff_mast`, `mk_least` and `mk_le_iff_mast` establish the paper’s characterization as the least positive \(n\) with \(\mathrm{mast}_k(n)\ge m\) (`MkBasic.lean:79–88,126–135`).

Consequently, for all parameters used in the seven theorems,
\[
M_k(m)\ge m\ge2.
\]
Neither an empty-infimum value nor the convention `Real.logb 2 0 = 0` trivializes their conclusions.

For the iterated logarithm, the inner logarithm is at least \(1\). Its being exactly \(1\) is harmless: the outer logarithm is then the ordinary value \(\log 1=0\). The extra zero branch in the proof of `thm3_loglog` is unreachable for these parameters, as `lean/README.md:234` correctly explains.

**3. Existential upper constants — ADEQUATE, with one documentation correction.**

The formal statements honestly provide only existential upper constants. The proofs choose
\[
C_{\mathrm{even}}=1+2^{2p-1}D,\qquad
C_{\mathrm{odd}}=1+2^{2p}D,
\]
where \(D\) is obtained from the existential statements `B7_even` or `B7_odd` (`Thm2Order.lean:115–117,128–130`). These are expressions in an existential witness, not explicit functions of \(p\) exposed by the theorem statements.

**NEEDS FIX — minor attribution imprecision.** `lean/README.md:226` says:

> “`B7_even` and `B7_odd` … bound a_(2p−1)(m) by A m^p and a_(2p)(m) by A m^p log m”

Those lemmas directly bound **`B7`**, the whole bracket of Theorem 3 (`SeveralTrees.lean:11085–11086,11106–11107`). Their proofs use the bounds on `ar` supplied by `ar_odd_le` and `ar_even_le` (lines 8161–8162 and 8192–8193).

A precise replacement is:

> The upper constants are existential in the statements. The proofs obtain an existential \(D\) from `B7_even` and `B7_odd`, which bound `B7 (2*p) m` by \(Dm^p\) and `B7 (2*p+1) m` by \(Dm^p\log m\). These lemmas use `ar_odd_le` and `ar_even_le`, whose constants are also existential.

The underlying explanation is correct. This correction identifies the intermediate lemmas accurately; it does not affect any bound. `paper.md:341` can use the same distinction for precision.

**4. Sentences about Lean — ADEQUATE, subject to one further minor wording fix.**

The coverage descriptions in the following locations match the source:

- Status and theorem notes: `paper.md:3,5,37,53`.
- Section 12: `paper.md:276,314–323,341–342`.
- Changes: `paper.md:364–366`.
- Root README: `README.md:3,17,29,34–38`.
- Lean README: `lean/README.md:3,21,25,208–238`.

The accounts correctly distinguish the unchanged main file from the three additional files, explicit lower constants from existential upper constants, and the version 4 results from the version 6 additions.

**NEEDS FIX — overly broad arithmetic description.** `lean/README.md:232` concludes:

> “The other statements compare real numbers.”

Read literally across the version 6 files, this is false: several `MkBasic` statements concern natural-number inequalities or propositions, such as `mkprop_le`, `mk_spec` and `mk_le_iff`.

Replace that sentence with:

> The seven main quantitative theorem conclusions compare real numbers. `lower_mk`, parts of `pick_h`, and several `MkBasic` lemmas concern natural numbers or propositions.

The preceding statements about safe subtraction and floor division are correct.

The source scan found no `sorry`, `admit`, `unsafe`, or additional `axiom` declarations in the four Lean files. I did not independently regenerate the printed axiom sets or verify compilation timings. The frozen documentation’s “compiled once” and “not reviewed” wording accurately records its pre-review status; it should not be changed to imply that this review recompiled the files.

**5. Internal consistency and unchanged material — ADEQUATE.**

No remaining passage incorrectly says that the two final sentences are absent from the **Lean development**.

- `paper.md:345–350` has removed them from “Not in Lean.”
- `lean/README.md:25` says they are absent from **`SeveralTrees.lean`**, then explicitly identifies the separate files proving them. That is correct.
- `lean/README.md:128` says the `MkProp`/`mast` equivalence is not proved “in the file,” within its description of the version 4 main file. This remains literally correct; version 6 proves it in `MkBasic.lean`. An added cross-reference would help, but is not required for correctness.
- The remaining exclusions for Section 7’s particular proof, literature bounds, computations and the quoted AMR-2026-053 results are consistent with this development.

As finite file checks, all **18 entries** in the root checksum manifest and all **5 entries** in the Lean checksum manifest matched. `SeveralTrees.lean` is byte-identical to the version 5 snapshot, and `MkBasic.lean` is byte-identical to the AMR-2026-053 copy checked. The paper comparison shows documentation changes, with the mathematical theorem statements and handwritten proofs unchanged.

**No false mathematical statement or hidden weakening was found in the requested version 6 additions. The required fixes are confined to the two documentation sentences identified above.**

---

*Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of version 6 of [AMR-2026-052](../papers/common-subtrees-of-several-trees/paper.md), which was not published; the line numbers and the numbers of manifest entries refer to it. The draft did not have the file `lean/Thm2Const.lean`. After the report the two sentences marked NEEDS FIX were changed and `lean/Thm2Const.lean`, with explicit constants in the upper bounds, was added; ANS-706 is about these changes. The four Lean files that this report covers are published unchanged. In this copy the request number in the title is replaced; nothing else was changed. SHA-256 of the original report: `a29c09b14c4c8901a6aa2bac9d7d776d515289e8fd4b048f7fb140c9db80041b`.
