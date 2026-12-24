# ANS-534 — Fidelity review of the Lean formalization of AMR-2026-035

**Verdict: CORRECT for the mathematical statements and their correspondence with the papers. GAP for independent build and axiom verification: the required shared lock could not be created in this sandbox.**

I found no mathematical mismatch or hidden hypothesis in `theorem1` or `theoremF`. The latter is a distinct Theorem-F-type result; it does not formalize all of AMR-2026-041.

References below use the file names of the submitted version. “035” and “041” mean the supplied published `paper.md` files.

| Requested item | Verdict |
|---|---|
| 1. Definitions and theorem fidelity | **CORRECT**, with the scope distinctions below |
| 2. Hidden hypotheses, vacuity and quantifier order | **CORRECT**; no defect found |
| 3. Independent build and `#print axioms` | **GAP — execution blocked**, not a mathematical gap |
| 4. Permissible “checked in Lean” claims | **CORRECT within the stated scope**, subject to the build qualification |

## 1. Definitions and statements

### The game and its Grundy sequence — CORRECT

035:13 defines
\[
g(n)=\operatorname{mex}\{g(n-d):d\in S,\ d\le n\}.
\]

`PCol.lean:17` defines:

```lean
def IsGrundy (S : Finset ℕ) (g : ℕ → ℕ) : Prop :=
  ∀ n, g n = sInf {v | ∀ s ∈ S, s ≤ n → v ≠ g (n - s)}
```

This is the same definition: the set inside `sInf` consists of the natural numbers absent from the legal successor values. It is nonempty because there are finitely many legal moves. The guard `s ≤ n` correctly excludes illegal subtraction; natural-number subtraction therefore introduces no boundary error.

The final theorems instantiate this predicate with exactly `{a, 2 * m * a, c}`.

`PCol.lean:19–41` supplies uniqueness and existence for positive moves. Thus `hg : IsGrundy … g` specifies the actual game sequence; it does not assume the desired periodicity.

The negative-index convention is also correct. `PCol.lean:43` extends `g` by the sentinel value `4`, and `ext_rec`, at lines 53–80, proves that this gives the ordinary three-move mex recurrence. A mex of three values is at most `3`, so the sentinel correctly represents an omitted predecessor.

### Types, states and columns — CORRECT

The definitions in `SState.lean:42–91` agree with 035’s types and state rows. In particular,
\[
\operatorname{val}(m,X,z)
=\operatorname{cell}\!\left(m,X,\left\lfloor z/K\right\rfloor+1,z\bmod K\right),
\]
so distance zero is the first position of row 1, as required.

The correspondence with the paper’s words is not limited to the finite check in `SWords.rows_ok`. Stage (ii) supplies universal correspondence theorems:

- `PWord.lean:35–62`: `Tw_eq`, `Tw_typ`;
- lines 75–145: `row_zero`, `row_O`;
- lines 148–184: `row_S`.

The column definition, predecessor column and delay in `PCol.lean:82–111` give exactly
\[
G_x(y)=g(ya+x),\qquad x'=(x-s)\bmod a,
\]
and the paper’s recurrence (2).

### Eventual period, least period and preperiod — CORRECT

`RPer.lean:15` defines:

```lean
def EvPer (g : ℕ → ℕ) (p : ℕ) : Prop :=
  0 < p ∧ ∃ N, ∀ n, N ≤ n → g (n + p) = g n
```

This is a **positive eventual period**, not a period required to begin at heap zero. In particular, zero cannot become the least period.

`IsLeast {q | EvPer g q} p` therefore means exactly the least eventual period used in 035.

`RMain.lean:271–275` defines `Table m a c g B` to assert that there is one such least period `p`, that
\[
g(n+p)=g(n)\quad\text{for every }n\ge B,
\]
that both table biconditionals hold, and that otherwise \(p\mid Ka\).

There is no separate Lean definition of a number named \(\ell\). This is **not a gap in the preperiod bound**: periodicity with the least period from \(B\) implies that the least preperiod exists and is at most \(B\). The definition does not claim that \(B\) is the exact preperiod.

`EvPer.from`, at `RPer.lean:23–28`, also proves the relevant equivalence of onset conventions: an eventual period holds from every boundary from which another positive period holds.

### The table predicates — CORRECT

The predicates are defined in `QStable.lean:29–34`. Their equivalence with the paper’s displayed conditions is explicitly established in `RMain.lean:389–403`.

| Residue | `tabS`: \(p=c+a\) | `tabO`: \(p=c+ka\) |
|---|---|---|
| \(j=2i<k\) | \((m+1)s<(m-i)a\) | \((m+1)s>(m+1-i)a\) |
| \(j=k\) | \(s>0\) | False |
| \(j=2i+1\) | \(ms>(i+1)a\) | \(ms<ia\) |

These are exactly 035:27–33. All inequalities are strict. Equality boundaries belong to the remaining, divisibility case.

`Table` correctly leaves the least divisor unspecified in that case. It does **not** assert \(p=Ka\).

### `theorem1` versus 035 Theorem 1 — CORRECT

`RMain.lean:355–357` states, for natural parameters and any game sequence `g`:

\[
m\ge2,\quad a\ge1,\quad
N=\frac{a}{\gcd(a,c\bmod a)},\quad T=N(N+m),
\]
and
\[
2\bigl((T+1)(2m+2)+(m+8)(2m+1)\bigr)a\le c
\]
imply
\[
\operatorname{Table}(m,a,c,g,(T+3)c).
\]

Put \(k=2m\), \(K=k+1\), and
\[
s=c\bmod a,\qquad
j=\lfloor c/a\rfloor\bmod K.
\]
Then this is precisely 035 Theorem 1, including condition (1), both “if and only if” assertions, the remaining divisibility assertion, and \(\ell\le(T+3)c\).

There are no rounding differences: because \(a>0\), the cross-multiplied Lean hypothesis is equivalent to the paper’s inequality for \(c/a\).

For \(s=0\), Lean obtains \(N=a/\gcd(a,0)=1\), agreeing with the paper’s convention.

The proof differs from 035’s original proof. `theorem1` uses the later balanced-word argument through `theoremF` when \(s>0\), and `tri_zero` when \(s=0\). This changes the proof route, not the statement.

### Exactly what `theoremF` states — CORRECT

`RMain.lean:341–352` proves
\[
m\ge2,\quad a\ge1,\quad
g\text{ is the Grundy sequence of }\{a,2ma,c\},
\]
\[
c\ge4m(3m+4)a
\quad\Longrightarrow\quad
\operatorname{Table}(m,a,c,g,(2m+1)c).
\]

Equivalently, its condition and preperiod conclusion are
\[
\frac ca\ge3k^2+8k,\qquad \ell\le(k+1)c.
\]

Its period conclusions are the **exact least-period table**, not merely divisibility by the surviving-class candidate.

This must be distinguished from two other statements:

1. **The earlier NOTE6 Theorem F.**  
   `NOTE6.md:8–10` uses
   \[
   c>a\bigl((k+1)(k+2)+(m+5)(k+1)+2\bigr)
   \]
   and asserts stabilization, period divisibility and \(\ell\le(k+2)c\). Lean’s `theoremF` uses a stronger size hypothesis, determines the least period, and improves the preperiod bound. It does not establish the earlier theorem over its entire smaller-threshold range.

2. **Published 041.**  
   041:15–17 assumes
   \[
   \frac ca\ge2\bigl(k(k+2)+(m+8)(k+1)\bigr).
   \]
   This threshold equals \(12m^2+42m+16\), whereas Lean’s threshold is \(12m^2+16m\). Thus the published condition implies Lean’s condition. Consequently, Lean’s result mathematically implies the published coarse bound \(\ell\le(k+2)c\), and actually gives \(\ell\le(k+1)c\), throughout that range.

Calling Lean’s `theoremF` “the complete formalization of 041” would nevertheless be **WRONG**. It contains neither the explicit preperiod formula nor all the sharper stabilization assertions.

## 2. Hidden hypotheses and vacuity

**CORRECT — no hidden restriction or vacuous final theorem found.**

The following points were checked.

- **The move ordering is automatic.** Although the final declarations do not separately assume \(c>ka\), both size conditions imply it. Together with \(m\ge2\) and \(a\ge1\), all three moves are positive and distinct.
- **There is no coprimality assumption.** Neither theorem requires \(\gcd(a,c)=1\) or \(\gcd(a,s)=1\).
- **The residue ranges are automatic.** Natural remainders give \(0\le s<a\) and \(0\le j\le2m\). The decomposition is established by `RMain.ej`, lines 336–337.
- **`N` and `T` are determined parameters.** Their equality hypotheses do not allow arbitrary convenient choices.
- **The period is uniform.** In `Table`, the quantifier order is \(\exists p\), followed by the least-period assertion and \(\forall n\ge B\). The period cannot vary with `n`.
- **The sequence assumption is satisfiable.** `exists_isGrundy` constructs the sequence; uniqueness identifies it with the ordinary subtraction game.
- **Alive-state hypotheses are discharged.** The existential hypothesis in `least_per`, `RMain.lean:39`, is derived from the survivor theorem when that lemma is used. It is not an additional assumption of either final theorem.
- **All three branches occur.** The finite calculations below exhibit S, O and extinction cases. The false `tabO` predicate for \(j=k\) expresses the paper’s “never”; it does not invalidate the theorem.

The important proof bridges are substantive statements, rather than unproved assumptions:

| Bridge | Source | Verdict |
|---|---|---|
| State transitions and starting states | `SMain.lean:131–253` | **CORRECT** |
| Actual game columns agree with `run` over the required visits | `PRun.lean:212–282` | **CORRECT** |
| Sign-count recursion, including zero lifetime | `QLife.lean:55–137` | **CORRECT** |
| Survivor classification and stabilization from turn \(k-1\) | `QStable.lean:275–307` | **CORRECT** |
| Finite-window relations extend indefinitely | `RPer.lean:65–79, 86–185` | **CORRECT** |
| Surviving-class candidate is the least period | `RMain.lean:36–167` | **CORRECT** |
| Assembly of the least-period table | `RMain.lean:277–334` | **CORRECT** |

In particular, the time-dependent hypothesis in `turns` is not incorrectly assumed for infinitely many turns at a fixed \(c\). The final argument uses finitely many turns and then `extend` propagates the resulting relation by the game recurrence.

The least-period proof also does not assume its conclusion. It obtains a least eventual period, proves divisibility, and rules out a proper divisor by extending \(Ka\)-periodicity from a sufficiently long stable window. An alive state then gives a contradiction: its anchor has value `2`, while the corresponding position \(mK\) later does not.

## 3. Integrity, build and axioms

### Frozen-source integrity — CORRECT

I verified all **18 production Lean files, totalling 2,895 lines**, against their manifests.

Across the manifests, 38 entries matched in their listed directories. The remaining entry, `gen_bad.py`, is supplied in another submitted folder; its hash also matches the manifest. There were no content mismatches.

A lexical scan of the production modules found no occurrences of:

```text
sorry  admit  axiom  native_decide  unsafe  implemented_by  extern
```

The custom row tactic constructs proofs using the stated row specifications and ordinary tactics. The finite checks in `SWords` use `decide +kernel`, not `native_decide`.

These are **source-inspection results**, not a substitute for kernel checking.

### Independent build and axiom output — GAP: blocked

The required command to acquire a shared lock failed with:

```text
Operation not permitted
```

The working rules require this shared lock around every Lean run and prohibit bypassing sandbox restrictions. I therefore ran **no Lean process**.

Accordingly:

| Check | Result |
|---|---|
| Fresh complete build | **Not performed** |
| Fresh `#print axioms Subtr.theorem1` | **Not obtained** |
| Fresh `#print axioms Subtr.theoremF` | **Not obtained** |
| Claimed maximum memory usage | **Not independently measured** |

The requested commands are present at `RMain.lean:407–408`. The expected standard axioms are `propext`, `Classical.choice` and `Quot.sound`, but I cannot report that this run obtained those lists.

### Build-wrapper reproducibility — GAP, repairable

`build_all4.sh:4–6` assumes an assembled build directory containing earlier-stage modules and generated `Bad13`, `Bad14`, `Bad15`, `Good4` files. That folder alone does not contain those inputs.

Furthermore, line 4 pipes `mk.sh` through `grep` without propagating the compiler command’s failure status. Therefore, the wrapper’s exit status alone is insufficient evidence of a successful build.

The repair is procedural: assemble the frozen inputs, generate the control files, acquire the shared lock, and verify every production-module compilation status and the actual axiom output. This does not require a mathematical change.

## 4. Scope of “checked in Lean”

The following table describes the scope of the submitted formalization. **This review confirms fidelity by source inspection; it does not independently recertify compilation.**

| Paper statement | Formalization coverage |
|---|---|
| **035 Theorem 1**, including condition (1), the exact least-period table and \(\ell\le(T+3)c\) | **Fully represented** by `Subtr.theorem1` |
| 035 Lemmas 5–7 and their state/type definitions | Represented by stage (i), with universal word correspondence supplied in stage (ii) |
| 035’s original Lemma 8 and lifetime-total proof route | Not the route formalized; do not describe every intermediate argument of 035 as checked |
| **035 Corollary 2**, Zhang’s affine-linearity conclusion | **Not formalized**; the external results used in its proof are absent |
| **035 Theorem 3**, exact preperiod and whole sequence in the \(j=k\) family | **Not formalized** |
| **035 Theorem 4**, computer-assisted tables | **Not formalized** |
| NOTE6 Lemma A / 041 Lemma 4 sign-count recursion | Represented by `lemmaA`, `lemmaA_rec`, after translating the column/particle indexing |
| Survivor criterion and state stabilization by turn \(k-1\) | Represented by `survivors` and its supporting lemmas |
| Earlier NOTE6 Theorem F at its original threshold | **Not fully represented** by the differently stated Lean `theoremF` |
| **041 Theorem 1**, explicit formula for \(\ell\) | **Not formalized** |
| **041 Theorem 2 in full** | **Not formalized in full** |
| 041’s coarse preperiod bound under its published condition | A mathematical consequence of Lean’s stronger bound; no separate published-condition wrapper is supplied |
| 041’s named \(E,D\), sharp odd-\(j\) bound, and example attaining \(E=k-1\) | Not exported as those formal statements |
| **041 Corollary 3**, finite rational partition and affine formulas | **Not formalized** |

In particular, `survivors` uses the uniform time \(k-1\). It does not state the sharper odd-\(j\) time \(k-3\). The general stream lemmas provide relevant ingredients, but that should not be reported as an exported sharp theorem.

Once a successful build and the expected axiom lists have been recorded, accurate publication wording would be:

> Theorem 1 of AMR-2026-035 has been formalized in Lean. The development also formalizes the sign-count recursion and a uniform stabilization result used in AMR-2026-041, and proves the same least-period classification under \(c/a\ge4m(3m+4)\), with \(\ell\le(k+1)c\). It does not formalize AMR-2026-041’s explicit preperiod formula.

## 5. Independent finite calculations

**NUMERICAL — all checks below were executed independently from the mex definition.** No author program or state-machine implementation was imported.

For each sampled game, I computed the Grundy values, checked a full \(c\)-letter periodic window at the claimed boundary, found the primitive root of the repeating word to determine the least period, and located the last preceding mismatch to determine the preperiod. The deterministic recurrence propagates the checked window indefinitely.

| Check | Range | Result |
|---|---|---|
| Lean predicates against the paper’s table | \(2\le m\le24,\ 1\le a\le30\), all \(j,s\): **288,765 cases** | No discrepancy; **4,463 equality-boundary cases** lie in the remaining branch |
| `theoremF` | \(2\le m\le6,\ 1\le a\le6\), every residue modulo \(Ka\), smallest admissible \(c\): **945 games** | No period or preperiod-bound failure |
| `theorem1` | \(2\le m\le5,\ 1\le a\le5\), every residue modulo \(Ka\), smallest admissible \(c\): **480 games** | No period or preperiod-bound failure |
| Special \(s=0\) branch of `theorem1` | \(m=9,10,\ a=1\), every residue: **40 games**, all below the `theoremF` threshold | No failure |

The 1,465 game calculations used **68,612,143 Grundy values**. The largest sampled heap was **418,169**.

For example, under `theoremF` with \(m=2,a=1\):

| \(c\) | Branch | Least period | Least preperiod |
|---:|---|---:|---:|
| 80 | S | 81 | 86 |
| 81 | Remaining | 5 | 0 |
| 83 | O | 87 | 0 |

The checks include non-coprime games and extinction cases where the least period is a proper divisor of \(Ka\). They support the fidelity audit but do not replace the blocked Lean build.

Reproduction files are `audit_sources.py`, `source_integrity.txt`, `check_independent.py`, `independent_results.jsonl` and `targeted_results.json` in the designated working folder.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about Lean files for Theorem 1 of [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md) and compares them also with [AMR-2026-041](../papers/subtraction-games-a-ka-c-preperiod/paper.md). The files are published in [`lean/`](../papers/subtraction-games-a-ka-c/lean/README.md) of AMR-2026-035 under other names, with the namespace `Subtr035` in place of `Subtr` and with changed comments, so the line numbers refer to the submitted files. New names: `SState` is `States`, `STac` `RowCases`, `SLem5` `Lemma5`, `SLem6O` `Lemma6O`, `SLem6Sp` `Lemma6SPlus`, `SLem6Sm` `Lemma6SMinus`, `SLem7` `Lemma7Rows`, `SMain` `Lemmas6And7`, `SWords` `RowWords`, `PCol` `Columns`, `PRun` `Turns`, `PBand` `Bands`, `PWord` `RowWordsAll`, `QLife` `SignCounts`, `QStream` `BalancedWords`, `QStable` `Stability`, `RPer` `Relations`, `RMain` `Theorem1`. `NOTE6.md` is a note in Japanese that is not included, and the numbers of lines with 035 and 041 refer to version 2 of the one and version 1 of the other. `build_all4.sh` was replaced by a new script `build.sh`, which stops at the first file that fails. *On the build, which the report lists as a gap:* the reviewer could not run Lean. On 2026-12-24 Claude, in an instance other than the one that wrote the files, compiled the submitted files from scratch. All of them compiled, five deliberately wrong files were rejected, and `theorem1`, `theoremF`, `theorem2_first`, `lemma4` and `surv_iff` use only the axioms `propext`, `Classical.choice` and `Quot.sound`. The published files were compiled with their `build.sh` by the instance that wrote them, with the same result. No other AI system and no human has compiled them. The programs written for the review are not included. The request number and names of internal folders and files were removed or replaced; nothing else was changed. SHA-256 of the original report: `057ad191847b1b976f1ac4a5e0566820aaccd9d961a96751c9815cc0302e002e`.
