**Review of the extension of AMR-2026-050, Theorem 3**

The strip-to-plane argument is correct, including cancellation without a transpose condition on \(\phi_a\). The checker implements the required finite inequalities and covers every stated integer \(a\).

The supplied exhaustive log supports the claimed computer-assisted theorem. **A fresh complete C++ replay was blocked**, so this review does not independently reproduce all 7,447,864,923 inequality evaluations. The Python tests and the bounded independent checks described below completed successfully.

References below use line numbers in the submitted files unless otherwise specified.

| Requested item | Verdict |
|---|---|
| 1. Cancellation without a transpose condition | **PROVED** |
| 2. Checker coverage and evaluation of the required inequalities | **PROVED** by source audit; **GAP** in fresh full-run reproduction |
| 3. Agreement with 050’s clock and cost definitions | **PROVED** |
| 4. Interpretation and limits of the controls | **PROVED**, with one minor documentation **GAP** |
| 5. Separation of observations from proofs | **PROVED** |

No **WRONG** mathematical claim affecting the stated extension was found.

**1. Cancellation and passage to the plane — PROVED**

The relevant claims are `NOTE_ratio6.md`, lines 59–71, especially line 67:

> “Only the fact that \(\phi_a\) is the same function on both sides is used.”

This is correct.

Fix a certificate interval \([a_0,a_1]\) and an integer \(a\) in it. Write
\[
\phi_a(p)=\xi_0(p)+\frac{L}{a}\xi_1(p).
\]
Choose \(\lambda\in[0,1]\) satisfying
\[
\frac1a=\frac{\lambda}{a_1}+\frac{1-\lambda}{a_0}.
\]
The convex combination of the two column inequalities is
\[
D\,\operatorname{cost}(e)-b\phi_a(\operatorname{TR}p)
+\lambda T_1(e)+(1-\lambda)T_2(e)\ge0.
\]
The row inequality is
\[
D\,\operatorname{cost}(e)+a\phi_a(p)+T_0(e)\ge0.
\]

After division by \(a\) and \(b\), respectively, corresponding patterns contribute
\[
+\phi_a(p),\qquad
-\phi_a\bigl(\operatorname{TR}(\operatorname{TR}p)\bigr)
=-\phi_a(p).
\]
Thus they cancel for an arbitrary function \(\phi_a\). Neither transpose invariance nor transpose antisymmetry is needed.

The finite-box displacement is also harmless. A row strip indexed by its upper row \(r\) and present column \(c\) has pattern centre \((r+1,c)\). The corresponding indexing in the transposed square gives centres \((r,c+1)\) in the original coordinates. The two sets of centres differ by a fixed translation, so their symmetric difference contains \(O(N)\) cells. Since \(\phi_a\) is bounded for fixed parameters, the unmatched contribution is \(O(N)\).

The other cancellations are valid:

- \(F(s)-F(s')\) telescopes horizontally, leaving two boundary values per strip.
- The upper-pair and lower-pair \(S\) terms telescope between vertically adjacent strips.
- Convex combinations of the column potentials retain these properties.

All clocks and tables are bounded for fixed \(a,b\), uniformly over packings. Consequently the boundary constants depend only on the parameters and certificate.

The factor \(6D/(ab)\) at line 69 is correct. Each strip cost contains three row costs. Applying 050’s Lemma 6 therefore gives
\[
0\le
\frac{6D}{ab}\bigl((ab+1)X-(a+b)N^2\bigr)+O(N).
\]
It follows that
\[
(ab+1)X\ge(a+b)N^2-CN.
\]
Together with 050’s packing \(S\), this proves the desired density equality once Proposition A’s finite inequalities are established.

**2. What `chk.cpp` checks — PROVED coverage; incomplete fresh replay**

The required inequalities are stated at `NOTE_ratio6.md`, lines 35–42.

Their implementation is exact:

| Required operation | Implementation |
|---|---|
| Row inequality \(D\,\mathrm{cost}+a\xi_0+L\xi_1+T_0\) | `chk.cpp`, lines 49, 54–57 and 60 |
| Column inequality at \(1/a_1\) | Line 60: bank 1, coefficients \(-b,-bL/a_1\), transposed pattern |
| Column inequality at \(1/a_0\) | Line 60: bank 2, coefficients \(-b,-bL/a_0\), transposed pattern |
| Every integer \(a\in[a_0,a_1]\) | Inclusive loop at line 60 |
| Every admitted previous, current and next column | Lines 40 and 45–48 |
| Every admitted current clock tuple | Lines 26–29 and 52 |
| Valid successor clocks and costs | Lines 30–32 and 52 |
| Missing required pattern or \(F\) entry causes failure | Lines 21 and 44 |
| Missing \(S\) entry means zero | Lines 54–55 |
| Nonempty enumeration and no negative values | Lines 58–61 |

The preliminary test at line 48 skips a type triple only when some row has no valid transition for any of its clocks. For every remaining type triple, line 52 still enumerates the full Cartesian product of clocks and tests each transition. It does not replace that enumeration with representative clocks.

The caches are valid. Their scope fixes the relevant types. The \(F\) cache key encodes all three clipped clock differences and absent-clock indicators; the \(S\) cache key encodes the relevant pair difference. The actual free-clock values are still used in the affine evaluations at lines 55 and 57.

The arithmetic is safe for these files. My scan found every stored coefficient smaller than \(10^{17}\) in absolute value, \(L\le650\), and horizontal lengths at most 120. The evaluated expressions are comfortably within signed 128-bit range. The actual header products also fit in signed 64-bit arithmetic. These are bounds for the supplied files, not a claim that the parser safely accepts arbitrary hostile input.

The script’s intervals cover the theorem exactly, with the stated overlaps:

| Certificate | Checked row lengths | Conditions in supplied log |
|---|---:|---:|
| `b4_9_24` | 9–24 | 8,744,032 |
| `b4_24_28` | 24–28 | 7,756,988 |
| `b5_26_50` | 26–50 | 119,738,382 |
| `b5_50_60` | 50–60 | 139,107,263 |
| `b6_30_90` | 30–90 | 1,217,679,384 |
| `b7_35_105` | 35–105 | 2,218,105,066 |
| `b8_40_120` | 40–120 | 3,736,733,808 |
| **Total** | **270 row runs and 14 column runs** | **7,447,864,923** |

**Recorded exact computation.** I parsed the entire submitted `check_out.txt`. Every expected run occurs in order, with a positive condition count, minimum zero and zero negative conditions. All seven success summaries occur. This verifies the contents and consistency of the recorded output; it is not a fresh execution of those inequalities.

**Fresh independent count check.** From complete empty runs, whole horizontal bars and individual vertical-bar cells, I constructed row transitions separately from the checker. For lengths 4–10, their complete sets agreed with 050’s Python transitions.

For \(m\ge4\), row-type-triple multiplicities are affine in \(m\). The variable cases are:

- `...`: \(m-3\);
- `..t`, for \(t\in\{<,\hat{\ },|,v\}\): \(m-2\);
- `===`: \(m-4\).

Every other admissible row-type triple has multiplicity one. Summing products of these multiplicities over compatible three-row type triples gives
\[
C(m)=67m^3+408m^2+2368m+12176.
\]
This independently derived count agrees with **all 284 per-length counts** in the supplied log. It checks enumeration counts, not inequality signs.

**Fresh full-run limitation — GAP in reproduction.** I attempted `run_all.sh` on a copy inside the authorized working folder. The attempt reported
```text
nice: setpriority: Operation not permitted
ld: open() failed, errno=13 for 'chk'
clang++: error: linker command failed with exit code 1
```
and exited with code 1 before checking certificates. Following `AGENTS.md`, I did not bypass these failures.

Accordingly, the exhaustive nonnegativity result for the remaining 269 row runs is supported here by the supplied log and audited implementation, rather than a fresh full replay.

**3. Clocks and costs faithfully rewrite 050 — PROVED**

The reference definitions are in 050’s `paper.md`, lines 106–116; its strip rules are at lines 148–156. The submitted `check_ratio.py` is byte-for-byte identical to the public program.

Put \(M=m-1\). The physically possible row states have precisely the following clocks:

| Previous type | Current type | Clock |
|---|---|---|
| `.` | `.` | \(0,\ldots,M-2\) |
| `>`, `^`, `|`, `v` | `.` | \(M-1\) |
| `.`, `>`, `^`, `|`, `v` | `<` | \(M\) |
| `<` | `=` | \(M-1\) |
| `=` | `=` | \(1,\ldots,M-2\) |
| `=` | `>` | \(0\) |
| `.`, `>`, `^`, `|`, `v` | `^`, `|`, `v` | absent |

These are exactly `clocks`, lines 26–29.

The transition function, lines 30–32, likewise agrees with the definitions:

- Inside a horizontal bar, the clock decreases by one and determines whether the next type is `=` or `>`.
- An empty run continues only while its clock permits.
- A new horizontal bar starts with clock \(M\).
- The first empty cell after a covered cell has clock \(M-1\).

For cost, transitions internal to one horizontal bar have zero cost. Otherwise, a transition to a covered cell first contributes \(2x\) from an empty cell or \(2M\) from a covered cell. The code then subtracts \(2M\) for a new `<`, or \(M\) for a new `^` or `v`. This is exactly 050’s definition of \(\gamma\).

The column rules at line 40 are a relaxation of actual vertical-bar geometry. Every actual strip is included: the original vertical length is \(b\ge4\), and the transposed vertical length is \(a\ge9\). Additional unrealizable steps only strengthen the required inequalities.

The underlying cost identity also checks algebraically. With \(E=N^2-X\),
\[
\sum_Q\gamma
=\frac{2(a-1)(b-1)}bX_v-2E+O(N).
\]
Transposing, dividing by \(a,b\), and adding gives
\[
\frac1a\sum_Q\gamma+\frac1b\sum_{Q'}\gamma'
=\frac2{ab}\bigl((ab+1)X-(a+b)N^2\bigr)+O(N).
\]

**Fresh bounded computations.** My construction from complete runs and bars produced these strip counts and cost moments:

| Horizontal length | Steps | Sum of costs | Sum of squared costs |
|---|---:|---:|---:|
| 4 | 32,464 | 80,516 | 1,040,740 |
| 9 | 115,379 | 239,366 | 19,196,180 |
| 10 | 143,656 | 243,776 | 29,061,788 |

All agree with 050’s Python enumerator.

This was not a blind review: the scratch implementation was written after reading the supplied material. Its construction starts from complete runs and bars, but it does not establish independence of the project’s underlying modeling choices from 050.

**4. Controls and their limits — PROVED interpretation; minor documentation GAP**

The qualified interpretation in `NOTE_ratio6.md`, lines 84–90, is appropriate.

**Freshly reproduced exact computations.** Running `test_strip.py` for all seven certificates exited with code 0. Its output matched submitted `test_out.txt` byte-for-byte. This reproduced:

- all 14 column-side enumerations;
- the row-side enumeration for `b4_9_24`, \(a=9\);
- the exact identity
  \[
  b\sum f+a\sum f^{T}
  =6D\bigl((ab+1)X-(a+b)\,\mathrm{cells}\bigr)
  \]
  on 56 generated maximal torus packings;
- zero total on the six listed instances of packing \(S\);
- detection of the four targeted one-unit changes at tight inequalities.

For those targeted changes, the negative counts were respectively
\[
36,\quad36,\quad6,\quad53
\]
for \(\xi_0,\xi_1,F,S\).

As disclosed at lines 76–81, this evaluator reuses 050’s transition and cost functions. It independently evaluates certificate expressions, rather than independently validating the complete geometric model.

**Recorded controls, not freshly rerun.** `controls.py`, lines 4–17, implements the experiments summarized in `controls_out.txt`. The recorded totals support the note’s statements:

- all 96 sampled locations detect at least one direction of the large perturbation;
- both directions fail at all 72 sampled \(F,S\) locations;
- both directions fail at 5 of 12 \(\xi_0\) locations and 4 of 12 \(\xi_1\) locations;
- only one sampled location detects a one-unit perturbation.

These are sensitivity experiments, not completeness proofs. In addition, `controls.py` counts any nonzero exit as detection: rejection can arise from structural validation as well as a negative inequality.

A small coefficient change can preserve a valid certificate. Potentials also have genuine freedom—for example, adding a common constant to every value of an \(F\) bank leaves its telescoping difference unchanged. Thus failure to reject every perturbation does not indicate omitted inequalities.

**Minor documentation GAP.** Line 89 additionally reports:

> “An \(F\) value remained accepted after changes of \(+1000D\) or \(-10D\).”

The supplied controls script and output do not identify that entry or record those particular experiments. I could not reproduce this individual anecdote from the supplied information.

The repair is to provide the certificate, bank, complete table key, coefficient position and tested interval, preferably as an explicit control. This documentation gap does not affect Proposition A or the theorem.

**5. Observations remain separate from proof — PROVED**

`NOTE_ratio6.md`, lines 92–110, explicitly classifies this material as floating-point LP results or bounded searches and excludes it from the theorem.

The separation is respected:

- `run_all.sh` uses only the checker and seven rational certificates.
- No observation file supplies an assumption to the density proof.
- The \(b=7\), \(35\le a\le140\) LP result does not extend the certified theorem beyond \(a=105\).
- The single-pair observations at \((96,6)\), \((128,8)\), and the \(b=12\) pairs are not included in the theorem.
- Cylinder-search results are stated with their restricted periods and interrupted runs.

The reported positive LP deficits are **numerical evidence** about limitations of the chosen certificate forms. Without exact infeasibility certificates, they do not prove infeasibility, and they do not refute the density formula. Line 109 should continue to be read under the section’s explicit numerical qualification.

I inspected the observation records for this separation; I did not rerun the LPs or cylinder searches.

**Review outcome**

The mathematical reduction, transpose cancellation, clock/cost translation, and coverage of the stated intervals are **PROVED**. The supplied exhaustive output supports the claimed computer-assisted extension:
\[
d(a,b)=d(b,a)=\frac{a+b}{ab+1}
\]
for the five requested ranges.

The material limitation of this review is the blocked complete C++ replay. Fresh exact checks cover all column runs, one complete row run, the stated packing tests, and independent bounded transition checks. They do not constitute an independent exhaustive evaluation of the other 269 row runs.

Scratch code and verification records were retained in the authorized working folder as `independent_checks.py`, `independent_checks.log`, `rerun_test_strip.log`, and `rerun_all.log`. No novelty claim is made; no external prior-work search was performed.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese (`NOTE_ratio6.md`, not published), its program and its certificates. They are the basis of Theorem 10 and Section 13 in version 3 of [AMR-2026-050](../papers/two-length-bar-packings/paper.md). “050’s Theorem 3” and the line numbers of 050’s `paper.md` refer to version 2. The program `chk.cpp` is published as `check_fixed_b.cpp`, `run_all.sh` as `run_fixed_b.sh` and `test_strip.py` as `test_fixed_b.py`, with English comments and messages; the line numbers of `chk.cpp` are unchanged. The certificates are published unchanged under the names `certificate_fixed_b4_9_24.txt` and so on. The number called \(L\) in the report is called \(r\) in the paper. After the report the full C++ run was reproduced by a second run of the submitted program, by the coordinating instance of Claude, with output identical to the submitted log. The remark about one entry of \(F\), which the report could not reproduce, was replaced by a control with two named entries in `controls_fixed_b.py`. The English text and these changes were reviewed in [ANS-626](ANS-626-codex-050v3-confirm.md). The programs and logs written for the review are not included. The request number was removed, and the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `151d7bc212f061038a0bc6b73017fc6f186fb3daaa7e691e2f29bee75f088f72`.
