**All 142 stored certificates passed fresh verification.** The certificate-replay gap in ANS-669 is closed for all 90 P₅ instances. All 52 P₄ instances were also replayed successfully. The principal qualification is that `lratmain` ignores the DIMACS header; its text comparison establishes equality with the **body after the first line**. An additional independent audit found valid headers and literal bounds in all 142 regenerated files.

Review completed on **2026-12-25 at 23:13:17 JST**.

**1. Meaning of `verified` and trust in proof processing — PROVED**

`LratMain.lean:8` states exactly the required implication:

\[
\operatorname{LRAT.check}(\text{proof},\text{cnf})=\text{true}
\quad\Longrightarrow\quad
\forall a:\mathbb N\to\mathrm{Bool},\ \text{cnf.eval}(a)=\text{false}.
\]

Its proof at `LratMain.lean:10` directly applies the library theorem `LRAT.check_sound`.

The connection to `main` is correct:

- `LratMain.lean:85` calls that same `LRAT.check`.
- `LratMain.lean:86` prints `UNSAT (verified)` precisely when its result is true.
- `LratMain.lean:89` returns status 0 precisely in that case.

In the library, `Checker.lean:30` defines this function using `CNF.convertLRAT` and `compactLratChecker`. The theorem at `Checker.lean:39` proves soundness for that function, including its conversion of the CNF. This is the relevant checker implementation.

The claim that `readProof`, `compact`, and `trim2.cpp` need not be trusted **for certificate soundness** is correct. The theorem quantifies over **every** `Array LRAT.IntAction`. Whatever array the reader produces must pass the sound checker against the same internal CNF. Neither faithful parsing of the original proof bytes nor correctness of trimming is needed for this implication.

This does not prove that the original proof file was faithfully translated, nor that every valid certificate will be accepted. It establishes unsatisfiability of the internal CNF whenever the checker accepts.

**Compilation qualification:** this verdict concerns the reviewed source. I used the supplied executable and did not independently establish its correspondence to that source by rebuilding it; see item 4.

**2. Formula reader and text comparison — GAP in whole-file validation; PROVED body correspondence**

The unconditional whole-file wording at `LratMain.lean:77` is **FALSE**:

> `text of the formula read is the file`

The comparison excludes the entire first line. `afterLine` at `LratMain.lean:13` searches for the first LF without examining the preceding bytes. Neither `readCNF` nor `sameText` validates the header.

I confirmed that each of the following headers, followed by the contradictory body `1 0\n-1 0\n` and a suitable certificate, produces `UNSAT (verified)` with exit status 0:

```text
this is not a DIMACS header
```

```text
p cnf 0 2
```

```text
p cnf 1 0
```

An empty first line is also accepted. Thus the program accepts malformed DIMACS files, including incorrect variable bounds and clause counts. These examples are **not satisfiable, well-formed DIMACS counterexamples**: their bodies are contradictory, and their headers are invalid.

The narrower body-correspondence argument is correct, as an ordinary source-level argument under the stated execution assumptions:

1. `sameText` serializes each internal literal `(v, s)` as the signed decimal integer with absolute value `v + 1`.
2. Every serialized literal therefore has positive absolute value; the token `0` unambiguously terminates a clause.
3. Each clause ends with `0\n`.
4. `LratMain.lean:46` compares every serialized byte with the corresponding input byte.
5. `LratMain.lean:48` requires the comparison to finish exactly at EOF.

Consequently, successful comparison identifies the complete suffix after the first line with the canonical serialization of the internal CNF. If the header is valid and consistent with that suffix, this is the file’s formula, under the renaming \(v\mapsto v-1\). For a DIMACS assignment \(A\), setting \(a(i)=A(i+1)\) preserves every literal’s truth value.

The relevant edge cases are:

| Case | Finding |
|---|---|
| Variable numbering | Correct. Zero is handled separately; positive `x` becomes `x - 1`, and serialization restores `x`. |
| EOF inside a number or clause | Rejected. A missing final LF after the terminating zero is also rejected. |
| Trailing lone minus | `readCNF` can return success, but `sameText` detects the unmatched suffix and `main` returns 2. |
| Empty clause | Preserved as `0\n`. A test with an appropriate clause hint was accepted with one internal clause. |
| Empty formula or missing header LF | The tested examples were not accepted as UNSAT. An empty internal CNF cannot be accepted by the sound checker. |
| Leading zeros and extra data | The tested leading-zero representation, trailing blank line, NUL, and trailing number were rejected. |
| Very large literal numbers | The accumulator is arbitrary-precision `Nat`; there is no fixed-width overflow in its decimal accumulation. However, no explicit resource limit is enforced. |

For the last point, the downstream checker sizes assignment arrays according to the largest variable label: see `CNF/RelabelFin.lean:92` and `Formula/Implementation.lean:92`. Extremely large labels can therefore require infeasible allocations.

I tested literal **18446744073709551617** through parsing and text comparison; comparison returned true. I deliberately supplied a malformed proof so execution stopped before checker allocation. **I did not run the checker on these enormous-label formulas.**

For the actual artifacts, my additional independent parser audit verified **all 142 regenerated files**: canonical header and body syntax, exact clause count, literal bounds, completed clauses through EOF, and agreement with the recorded SHA-256. No generated formula contained an empty clause.

**Repair:** validate `p cnf n m`, require exactly `m` clauses and literal absolute values at most `n`, and describe the round-trip comparison as equality with the file body. The input and comparison routines would still require formal proofs before claiming an end-to-end verified reader.

**3. Proposed list of remaining assumptions — GAP in wording, readily repairable**

Items (i)–(iii) are substantively correct, but the statement should identify the following qualifications explicitly:

- “Correctness proved in Lean” applies to the **checker function’s soundness**. The complete executable, including input handling, is not formally verified.
- The unformalized mathematical bridge includes the encodings and completeness of the case families, as well as the handwritten reduction.
- The formula comparison excludes the header. The successful header audit reported here is additional computational evidence, not a formal parser proof.
- Native execution relies on correspondence between executable and source, the Lean and C compilation toolchains, runtime, operating system, and machine.
- These runs did not produce kernel-checked Lean proofs of the individual file instances or of the combinatorial bounds.

The normal Lean foundations and library proofs are also part of the logical trust basis. The supplied `data/build.log:3` reports the axioms `propext`, `Classical.choice`, and `Quot.sound`; I did not independently rerun that axiom report.

Item (iv) can now say:

> An independent review replayed all 142 stored certificates using the supplied executable, reproduced all recorded formula hashes, checked all certificate hashes, and independently audited the regenerated DIMACS headers and literal bounds.

It should also state that this review **did not independently compile the executable**.

**4. Verification of stored proofs — NUMERICAL**

I ran the supplied `recheck.py` with `all`, using the frozen paper, executable, manifest, and stored certificates. It finished with exit status **0** and:

```text
verified 142 of 142
```

For every instance:

- the regenerated formula hash matched its paper record;
- the stored certificate hash matched `proofs.sha256`;
- the formula text comparison returned true;
- `lratmain` printed `UNSAT (verified)` and returned 0.

| Family | Certificates accepted | Sum of printed replay times | Longest replay | Largest reported peak RSS |
|---|---:|---:|---:|---:|
| P₅(4) ≤ 39 | 90/90 | 333.5 s | 12.2 s, `81` | 2759 MB, `81` |
| P₄(4) ≤ 19 | 52/52 | 341.7 s | 39.1 s, `a865_44_43` | 2726 MB, `a766_CBACB` |

These times exclude formula generation and hashing. The supplied script uses OS-recorded `wait4` peaks but prints memory rounded to whole decimal MB. An additional successful replay of `81`, retaining the unrounded measurement, recorded **2,759,131,136 bytes** peak RSS.

**Exactly which certificates were verified:** every entry of the 142-entry manifest:

- P₅: `01` through `90`, inclusive.
- P₄: `k883`, `k874`, `k775`, `cover766`, `cover865`; all 30 `a766_` identifiers whose suffix is a distinct permutation of `ABBCC`; the eight `a865_i_j` identifiers with \(i,j\in\{34,43,44\}\) except \((43,43)\); and the nine `a865_43_43_X_Y` identifiers with \(X\in\{\text{BBC},\text{BCB},\text{CBB}\}\), \(Y\in\{\text{A},\text{B},\text{C}\}\).

**Certificates not verified: none.**

I checked that this manifest is exactly the disjoint union of the 90 P₅ identifiers and the 52 recorded P₄ identifiers. Its entries have unique names and total **6,123,779,443 bytes**. All **13 entries** in the frozen folder’s `SHA256SUMS` also matched.

The executable used had SHA-256:

```text
e4f0db6708a905292fec6d7dd90fead40d12fd54575f5a221f33c7acb8179b42
```

**Mutation control:** I independently located and removed the sole final empty-clause addition from a local copy of `k883.bin`. This removed 18 bytes and left a syntactically readable proof:

| Input | Parsed steps | Result | Exit status |
|---|---:|---|---:|
| Original stored certificate | 8593 | `UNSAT (verified)` | 0 |
| Final empty-clause addition removed | 8592 | `NOT VERIFIED` | 1 |

The original file was unchanged. This tests rejection by the checker rather than merely rejection of malformed proof syntax.

The boundary and mutation harness completed **24 executions**. One instructive result was that an empty-clause addition with no hints was rejected, whereas citing the original empty clause was accepted; soundness does not imply acceptance of an insufficient certificate.

**Environment limitation:** `pgrep -x lean` returned status 3:

```text
sysmon request failed with error: sysmond service not found
pgrep: Cannot get process list
```

I stopped the independent-compilation line and used the supplied binary. I ran no Lean process, solver, `nice`, guard script, or shared-lock operation. Certificate checks were sequential.

Evidence remains in the working folder in `recheck-all.log`, `audit-all.log`, `controls.log`, `controls/results.jsonl`, and `peak.json`, with the audit and control programs.

**5. Conclusion and permissible paper wording**

The **certificate-replay gap in ANS-669, item 5, is completely closed for all 90 relevant instances**, at the documented trust level. All 52 stored P₄ certificates were also freshly verified. Header validation remains absent from `lratmain`, but the separate audit found no header or body-format problem in any of the 142 actual regenerated inputs.

The paper may say:

> All 142 stored LRAT certificates—90 used for \(P_5(4)\le39\) and 52 used for \(P_4(4)\le19\)—were accepted by a native executable of the Lean 4.33.1 standard-library checker `Std.Tactic.BVDecide.LRAT.check`, whose soundness is formally proved by `check_sound`. An independent review replayed every check using the supplied executable, reproduced every recorded formula hash, checked every certificate hash, and separately audited the regenerated DIMACS headers and literal bounds.

This should be followed by:

> The mathematical reductions, encodings, case coverage, and formula input and text-comparison routines are not formally verified. These computations rely on the executable’s correspondence to the reviewed source and on native compilation and execution. The bounds \(P_5(4)\le39\) and \(P_4(4)=19\) have not thereby been established as Lean theorems.

I did **not** re-review the combinatorial reductions, encoding correctness, completeness of the mathematical case families, or lower-bound constructions; independently rebuild the executable; or attempt checker execution with enormous variable labels.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a short note, programs and records for the verification that is now Section 11 of version 5 of [AMR-2026-068](../papers/common-quartets-caterpillars-and-a-tree/paper.md). `LratMain.lean`, `trim2.cpp`, `recheck.py` and `proofs.sha256` are, unchanged, in `programs/lrat` and `data/lrat` there; the line numbers refer to them. The statement that the report finds false, in line 77 of `LratMain.lean`, is left in the file, and the paper and its README say that it is wrong and what the comparison covers. The list of remaining assumptions (item 3) was made more exact as the report asks. The stored proofs, the compiled program, `data/build.log` and the programs and logs of the review are not included. The text of the report is unchanged. SHA-256 of the original report: `75105b13ac0f3d99274c407c76ebda171a7f5de6f2886d2db5077811a3b590f6`.
