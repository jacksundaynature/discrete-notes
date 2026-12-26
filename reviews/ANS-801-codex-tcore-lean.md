**ANS-801 — Verdict: ADEQUATE, with an explicit qualification about empty coalitions.**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier version of the Lean file of [AMR-2026-099](../papers/temporal-voting-core/paper.md), before the theorem `stable_of_PAV_max` was added; the links lead to the published files, so line numbers can differ. The programs of the reviewer are not included. In this copy the request number in the title and links to local files are replaced; nothing else was changed. SHA-256 of the original report: `fea9bf132676cb845688ab60c3b451c1cf45df848fb4616cbdf344cff08b8fce`.

The four requested declarations state the results attributed to them by the README and the supplied report. The formalization correctly implements the intended temporal Core and wCore conditions for **nonempty** coalitions. It does not literally reproduce Definition 6.1’s unrestricted coalition quantifier: read literally, that definition makes both properties impossible because it includes the empty coalition. The README expressly discloses this correction.

This is a source-level fidelity review, supplemented by independent finite computations. **I did not run Lean or independently verify compilation or the printed axiom dependencies.**

References below use:

- **L**: [TemporalCore.lean](../papers/temporal-voting-core/lean/TemporalCore.lean), 383 lines.
- **R**: [README.md](../papers/temporal-voting-core/lean/README.md), 60 lines.
- **P**: [the supplied report](../papers/temporal-voting-core/paper.md), 172 lines.

The reviewed Lean file has SHA-256 `b8b95d9ae57686f7ce807176b2fe8dc5a0b902445156215f36aa7926e8e533dc`.

**Statements obtained from the Lean code alone**

Let \(N\) be the voter type, \(\rho\) the round type, and \(C\) the candidate type. The ambient assumptions are finite enumerations of voters and rounds, together with decidable equality on rounds and candidates (L27). An approval profile assigns a finite candidate set \(a_{i,r}\) to every voter and round.

An outcome is an unrestricted function \(o:\rho\to C\). Put
\[
u_i(o)=|\{r\in\rho:o(r)\in a_{i,r}\}|.
\]
For \(R\subseteq\rho\), a partial outcome is a function \(x:R\to C\), and its satisfaction is
\[
s_i(x)=|\{r\in R:x(r)\in a_{i,r}\}|.
\]

For \(n=|N|>0\), `Core a o` means
\[
\forall\,\varnothing\ne S\subseteq N\;\forall\,T\subseteq\rho\;
\exists\,R\subseteq T,\quad
|R|=\left\lfloor\frac{|T||S|}{n}\right\rfloor
\quad\text{and}\quad
\forall\,x:R\to C\;\exists\,i\in S,\ s_i(x)\le u_i(o).
\]
`WCore a o` imposes this condition only for \(T=\rho\) (L33–50). If \(N\) is empty, both predicates are vacuous.

The PAV score is exactly
\[
\operatorname{PAV}(o)=\sum_{i\in N}\sum_{v=1}^{u_i(o)}\frac1v,
\]
represented as a rational number (L53–59). For nonempty \(N\), `least a o` is the minimum voter satisfaction (L62).

| Declaration | Statement in words | Verdict and correspondence |
|---|---|---|
| `Stable.core` | Every outcome for which no single-round replacement increases PAV, and no PAV-preserving replacement lowers minimum voter satisfaction, satisfies Core. | **CORRECT / ADEQUATE.** L65–67, L213–351; matches R25, R31 and the correctness-at-termination argument of P98–103. |
| `exists_PAV_max_core` | For every approval profile over finite, nonempty \(C\), there is one outcome that both maximizes PAV over all outcomes and satisfies Core. | **CORRECT / ADEQUATE.** L363–365; matches R33 and the existence conclusion of P31. |
| `exists_core` | Every such approval profile has an outcome satisfying Core. | **CORRECT / ADEQUATE.** L368–369; matches R34 and P31. |
| `exists_wCore` | Every such approval profile has an outcome satisfying wCore. | **CORRECT / ADEQUATE.** L375–376; matches R35 and P33–35. |

The existence quantifier selects **one outcome that works for every coalition and round set**. These are not separate outcomes chosen after the coalition is known.

`exists_PAV_max_core` asserts that **some** PAV maximizer satisfies Core. It does not assert that every PAV maximizer does.

**Definitions, quantifiers, and boundary cases**

| Item | Assessment |
|---|---|
| Outcomes | **CORRECT.** `ρ → C` chooses exactly one candidate in every round, permits repeated candidates, and permits choosing candidates approved by nobody (L37). No approval or distinctness constraint is silently imposed. |
| Approval sets | **CORRECT.** `a : N → ρ → Finset C` allows arbitrary round-dependent approvals, including empty sets (L33, L37). When \(C\) is finite, every subset of \(C\) can be represented this way. |
| Quantifier order | **CORRECT.** L43–47 gives \(\forall S\ne\varnothing\,\forall T\,\exists R\,\forall x\,\exists i\). The selected \(R\) cannot depend on \(x\); the witness voter may depend on \(x\). |
| Size of \(R\) | **CORRECT.** The expression at L43 is natural-number division of the product, hence the required floor when \(n>0\). It requires exact cardinality, not an upper bound. No divisibility assumption appears. |
| Partial outcomes | **CORRECT.** L33 uses the subtype `{r // r ∈ R}`. Alternative choices exist only on \(R\). Their satisfaction is compared with the voter’s satisfaction over the **entire current outcome**, not merely its restriction to \(R\). |
| Extending partial outcomes in the proof | **CORRECT.** L232 fills rounds outside \(R\) using the existing outcome. L204–208 and L233 establish that this does not change satisfaction counted on \(R\). It introduces no additional restriction on partial alternatives. |
| Empty coalitions | **Explicit correction to the source.** L47 and L50 exclude them; R22 discloses this. See the argument below. |
| Empty \(T\), or floor equal to zero | **CORRECT.** Choose \(R=\varnothing\). Every partial satisfaction is zero, and any member of nonempty \(S\) witnesses the required inequality. The proof establishes \(k\ge1\) only after assuming a violation (L239–244). |
| Empty approval sets | **CORRECT.** There is no nonemptiness hypothesis on any `a i r`. If every approval set is empty, every outcome satisfies both predicates. |
| Zero voters | **Harmless extension.** There is no `[Nonempty N]` assumption. Core and wCore are vacuous. For a nonempty coalition encountered in the proof, positivity of \(n\) is derived locally (L220–222). |
| Zero rounds | **Harmless extension.** There is no `[Nonempty ρ]` assumption. All utilities and partial satisfactions are zero, so Core and wCore hold. The existence theorems retain `[Nonempty C]`, although it is unnecessary specifically in this boundary case. |
| Empty candidate type | **Excluded from the existence theorems** by `[Nonempty C]` (L354, L363, L368, L375). Without this restriction, a nonempty round type has no outcome. |
| Arbitrary finite labels | **CORRECT.** No ordering or arithmetic on voter or round labels is used. Relabeling by bijections preserves approvals, cardinalities, utilities and replacements. `Fin n` and `Fin ℓ` cover the indexed presentation; their zero-based labels are immaterial. |

The source’s election model and individual satisfaction agree with these encodings. Definition 6.1 has the same round quota, partial alternatives and quantifier order, except that it writes the coalition quantifier without excluding the empty set. The end of Section 6 leaves Core and wCore satisfiability open. [Phillips–Elkind–Teh–Wąs, arXiv:2505.22513v1, §§2 and 6](https://arxiv.org/html/2505.22513v1#S6).

**Proved qualification concerning the empty coalition.** Take even a one-voter, one-round election with one candidate. Substituting \(S=\varnothing\) into the literal source condition forces \(R=\varnothing\). There is a unique function from this empty set of rounds to the candidate set. The remaining requirement is an existential witness in the empty coalition, which is false. Thus neither literal Core nor literal wCore can hold.

Consequently:

- The Lean definitions are **not literally equivalent** to the unrestricted printed definition.
- They are **adequate for the explicitly corrected definition in the README and report** (R22; P17).
- The exclusion should remain visible whenever fidelity to the source is claimed.

**Hypotheses and instances**

The ambient `[Fintype N]` and `[Fintype ρ]` provide actual finite enumerations. A caller possessing only `[Finite N]` and `[Finite ρ]` must first supply corresponding `Fintype` instances. This is an interface requirement, not a mathematical restriction on finite elections.

The existence declarations use `[Finite C]`, **not** `[Fintype C]`, and `[Nonempty C]`. Finiteness and nonemptiness ensure a finite, nonempty outcome space for the maximization at L355.

`Stable.core` has neither candidate-finiteness nor candidate-nonemptiness as an additional hypothesis: it starts with a given outcome and stability assumption. Its approvals are still finite sets.

The decidable-equality instances at L27 are also part of the interface. They are classically available and impose no extra mathematical condition on finite elections. There is no hidden assumption of nonempty approvals, positive utility, divisibility, static ballots, or a bound on electorate size.

The source contains no `sorry`, `admit`, `native_decide`, or explicit axiom declaration. However, the commands at L380–383 are **requests to print dependencies**, not recorded output. I therefore do not independently certify R5’s exact three-axiom assertion.

**Proof correspondence**

I found no mathematical gap in the argument represented by the code.

| Step | Assessment |
|---|---|
| Single-round PAV comparison | **CORRECT**, L98–156. The update identity accounts for voters approving both candidates. Equality forces unchanged PAV and disjoint old/new supporter sets. This is the comparison needed in P45–51. |
| Negating Core | **CORRECT**, L224–236. Every admissible \(R\) obtains a partial choice making every coalition member strictly better off. Integer satisfaction converts strict improvement into improvement by at least one. |
| Averaging subsets | **CORRECT**, L175–201 and L245–264. Each round occurs in exactly \(\binom{t-1}{k-1}\) of the \(\binom tk\) subsets. The argument preserves the floor rather than assuming integrality. |
| Total round charge | **CORRECT**, L266–281. A voter with positive utility contributes exactly one in total; a zero-utility voter contributes zero. |
| Equality case | **CORRECT**, L283–326. Summing the subset inequalities forces equality throughout, positive utility for every voter, and no currently approved winner outside \(T\). |
| Minimum-satisfaction contradiction | **CORRECT**, L328–351. A voter of minimum satisfaction approves a current winner in some round of \(T\). An admissible \(R\) containing that round yields a PAV-preserving replacement that lowers this voter’s satisfaction, hence lowers the minimum. |
| Existence and wCore | **CORRECT**, L354–376. Maximizing PAV and then minimizing minimum satisfaction produces stability. Core follows; wCore is obtained by taking all rounds. |

For clarity, the central equality argument can be written as follows. Put
\[
c=\binom tk,\qquad B=\binom{t-1}{k-1},\qquad
q_r=\sum_{i:o(r)\in a_{i,r}}\frac1{u_i}.
\]
A hypothetical violation gives
\[
cs\le B\sum_{r\in T}q_r
   \le B\sum_rq_r
   \le Bn
   \le cs.
\]
Thus every inequality is equality. This justifies the final replacement argument; the proof does not discard the integral boundary case.

**The README’s exclusions are accurate.** R37 correctly excludes:

- The report’s first Theorem 1 statement concerning local optimality for \((\mathrm{PAV},G)\): \(G\) is absent, and `Stable` uses minimum satisfaction instead.
- The executable algorithm, its termination proof and step bound.
- Proposition 3, the Section 5 examples, the Section 6 extensions, and sCore.

In particular, `Stable.core` formalizes the correctness of a Section 4 stopping point, not every assertion of Proposition 4. The PAV-maximizing existence conclusion is nevertheless covered.

**Independent finite computation**

I wrote `check_semantics.py` directly from the definitions, without using the report’s checking programs.

**Numerical result:** for two candidates, all approval profiles with
\[
0\le n,\ell\le3,\qquad n\ell\le6
\]
were enumerated, including empty approvals, zero voters and zero rounds:

- 8,619 profiles and 50,938 outcome instances.
- All 16,114 stable outcome instances satisfied Core.
- Every profile had a PAV-maximizing Core outcome.
- Every Core outcome satisfied wCore.
- The checker also detected 11,694 non-Core outcome instances.

The recorded results (`semantics-results.json`) support these finite claims only. They do not replace proof or Lean checking.

**Existing-record search**

**Search observation:** I found no external record establishing universal satisfiability of the temporal Core or wCore condition reviewed here. This is a bounded search result, **not a proof of novelty**.

Searches were conducted on **2026-12-26**, between the recorded times **11:11:57 JST and 11:16:33 JST**.

| Source | Actual search and coverage | Result |
|---|---|---|
| DataCite API | `"temporal voting"`: all 45 returned records; `("temporal voting" OR "temporal election" OR "temporal elections") AND core`: one record; `PAV AND ("local optimum" OR "local optimality" OR "local optima")`: two records. | No matching universal temporal Core result identified. |
| Zenodo API | `"temporal voting"`: seven records; `"temporal voting" AND core`: zero records. | No matching result identified. |
| arXiv API and full text | `"temporal voting"`: 20 records; conjunction with `core`: one record. Inspected the source and the relevant passages of arXiv:2609.35826 and arXiv:2609.11912v2. | Important related work described below. |
| GitHub | Global code/issue searches using temporal voting, Core, wCore and PAV; targeted searches in `the-omega-institute/trureturing`; Left to Solve PR searches. | No matching proof identified. Global searches were noisy and only returned result pages were inspected; they were not exhaustive. |
| Web | Queries combining temporal voting/elections, core, proportionality, satisfiability/existence, PAV/local optimum, Zenodo and GitHub; also the report’s exact title. | No matching universal temporal Core result identified. |

A broader DataCite query, `temporal AND proportionality AND core`, timed out with incomplete JSON and is **not counted as a completed search**. One Zenodo landing-page fetch failed; its DataCite metadata was available. I did not reproduce the report’s citation-index search.

There are two important distinctions in the prior work:

1. **The minimum-satisfaction tie-break already appears in closely related temporal work.** Nicholas Teh’s Proposition 5.4 uses precisely the conditions “no PAV increase” and “no PAV-preserving decrease of minimum satisfaction,” and selects a PAV maximizer with minimum satisfaction as small as possible. Its stated conclusion is the aggregate representation condition (2), rather than Core or wCore. The report’s P157 mention of future work should be expanded to acknowledge this specific overlap. [Teh, arXiv:2609.35826v1, §5.3](https://arxiv.org/html/2609.35826v1#S5.SS3).

   **Proved distinction:** that aggregate condition alone does not imply wCore. Consider four voters and four rounds, with supporters:

   | Rounds | Candidate \(a\) | Candidate \(b\) |
   |---|---|---|
   | 1, 2 | \(\{2,3,4\}\) | \(\{1,2,3\}\) |
   | 3, 4 | \(\{4\}\) | \(\{2,3\}\) |

   Choosing \(a\) throughout gives utilities \((0,2,2,4)\). For every nonempty coalition \(S\), it satisfies
   \[
   \max_{i\in S}u_i\ge
   \left\lfloor\frac14\sum_r\max_c|\{i\in S:c\in a_{i,r}\}|\right\rfloor.
   \]
   Indeed, coalitions containing voter 4 have utility maximum 4; other coalitions containing voter 2 or 3 have maximum 2 and total attainable satisfaction at most 10; the remaining singleton has total 2.

   Nevertheless, \(S=\{1,2,3\}\) violates wCore: its quota is three rounds, and every three-round subset contains round 1 or 2. Choosing \(b\) on that subset gives voter 1 at least one approval and voters 2 and 3 three approvals, strictly improving all three. Independent check (`check_related_guarantee.py`) confirmed all 15 aggregate coalition conditions and all four blocking round sets.

2. **Committee-core existence does not directly supply temporal-core existence.** Becker–Greger–Peters prove existence for approval-based committee elections. Their unconstrained committee model does not enforce one candidate-round pair from each round. No temporal result was identified there. [Becker–Greger–Peters, arXiv:2609.11912v2](https://arxiv.org/html/2609.11912v2).

**Final assessment:** the four requested declarations are **ADEQUATE for the README and report’s stated, nonempty-coalition interpretation**. Preserve the explicit empty-coalition qualification, distinguish the minimum-satisfaction theorem from the unformalized \(G\)-theorem, and acknowledge Teh’s prior use of the same stability condition. Compilation and exact axiom dependencies remain unverified by this review.
