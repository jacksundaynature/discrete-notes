**REQ-457 — Confirmation review of paper 023**

**Verdict: CORRECT mathematically.** Section 8 faithfully reproduces the reviewed proof of Theorem D, Proposition 3 and Corollary 4. The new failures outside the parameter interval are **PROVED**, with no weakening needed. All three programs reproduced their saved standard output exactly. One minor computational-description edit and routine review-status updates are given below.

This is a confirmation review with access to ANS-409, ANS-424 and ANS-437. Mathematical conclusions below are **PROVED**; finite checks are **NUMERICAL**. Lean was not run. No novelty claim is made.

Reviewed `paper.md` SHA-256:

```text
d0a6d78538f7b03a98a8ae7d3bdf50922dd7d29552ba79076efe5957a659fb79
```

References below use the submitted files, unless otherwise specified.

**1. Section 8 — PROVED**

| Item and paper lines | Verdict | Confirmation |
|---|---|---|
| Theorem D, 93; types and representative values, 497–505 | **CORRECT** | Matches `MID.md:5,14–17`. Type U applies throughout the open interval; the other remainders are at least 2. |
| Reused digit formula, (M), (S), (X), 507–512 | **CORRECT** | The required denominators are positive. For \(b\ge2\), \(b>\theta\). In (X)(iii), the numerator factor is strictly decreasing in \(\theta\) and nonnegative at 2, hence positive below 2. |
| Reused C2–C4, 512 | **CORRECT** | Their estimates remain valid. Excluding type U supplies \(P\ge4\) in the H–H branch of C2 and \(2Q+2\le A+B<4Q\) in C3. |
| (G′), base case, 516–525 | **CORRECT** | Faithful to `MID.md:32–36` and the ANS-437 replacement text. Both \(P=2\) and \(P\ge4\) are covered. |
| (G′), difference formula and dyadic propagation, 528–538 | **CORRECT** | The difference formula includes the boundary \(r+1=J\). The cross-multiplied difference is exactly \(Kr+K(\theta-1)+\theta(r+1-\theta)>0\). |
| (G′), terminal cases, 540–543 | **CORRECT** | The polynomial in the power-remainder case is correct and positive. The other case applies induction at the smaller argument \(r\), with the stated denominator comparison. |
| Split \((a,1)\), 545 | **CORRECT** | For a nonpower \(a>P\), \(h(a,1)>h(P,1)\); (G′) gives strict positivity. |
| (G2′), noncrossing case, 547–563 | **CORRECT** | Uses only the smaller-total comparison at \((r,2)\). The increase in \(S_p\) is strictly smaller than the available increase in \(h(\,\cdot\,,2)\). |
| (G2′), crossing case, 565–577 | **CORRECT** | The initial terms have negative total, the remaining tail is below \(1/J\), and \(a\ge11\) gives \(h(a,2)>3/4\). |
| Added explanation of \(f(J-1)\ge f(3)\), 571 | **CORRECT** | The ANS-437 edit is included: for \(J\ge8\), repeated representative splits reduce the nonpower child from \(J-1\) to \(J/2-1\), adding nonnegative costs, until reaching 3. For \(J=4\), the assertion is immediate. |
| Type-U cases, 581–595 | **CORRECT** | The factorization at \(b=P\), the exchange at \(2\le b<P\), and the strict comparison for equal U parts match the reviewed argument. |
| C5 and C6, 597–615 | **CORRECT** | In C5, \(a+P+1=n\) supplies the needed correction denominator. In C6, both root numerators and the denominator bound are correct. |
| Proposition 3 and induction order, 579–615 | **CORRECT** | (G′) is independent of the main induction; (G2′) uses smaller totals. Same-total power comparisons follow decreasing exponent order. The inherited case division remains exhaustive. |
| Theorem D, 617 | **CORRECT** | Summing split defects telescopes to \(C_\theta(T)-f(n)\). Equality forces representative splits throughout, which recursively determine exactly one unordered shape. |
| Corollary 4, 619–633 | **CORRECT** | Endpoint optimality follows from A and B. Finite mass and \(1/(s-\theta)\le1\) ensure integrability. A different shape has strictly positive cost difference at every interior parameter, so positive interior mass gives uniqueness. |

The changes from (G*) to (G′), Proposition 1′ to Proposition 3, and the candidate-tree notation to \(D_n\) introduce no mathematical change. No unresolved proof **GAP** or **WRONG** step was found.

**2. The endpoint paragraph — PROVED**

The comparisons at `paper.md:635–641` follow directly from the tree costs:

\[
\begin{aligned}
C_\theta(3,2)&=\frac1{3-\theta}+\frac1{5-\theta},&
C_\theta(4,1)&=\frac3{5-\theta},\\
C_\theta(8,2)&=\frac6{10-\theta},&
C_\theta(6,4)&=\frac2{6-\theta}+\frac2{10-\theta}.
\end{aligned}
\]

Consequently,

\[
C_\theta(3,2)-C_\theta(4,1)
=\frac{\theta-1}{(3-\theta)(5-\theta)}<0
\qquad(\theta<1).
\]

Thus the five-leaf tree prescribed by Theorem D, with root split \((4,1)\), is strictly worse than a valid competitor for **every** \(\theta<1\).

Likewise,

\[
C_\theta(8,2)-C_\theta(6,4)
=\frac{2(2-\theta)}{(10-\theta)(6-\theta)}<0
\qquad(2<\theta<3).
\]

Thus the prescribed ten-leaf tree, whose root split is \((6,4)\), is strictly worse than a valid competitor for **every** \(2<\theta<3\).

All denominators are positive in the stated ranges. These arguments establish failure of the rule without needing to identify the global minimizer there. **Line 641 is CORRECT and needs no weakening.** The endpoint optimality statements also follow from Theorems B and A, respectively.

As an additional **NUMERICAL** check, I independently enumerated unordered shapes and evaluated costs from the definition:

| Parameter and size | Shapes enumerated | Cost of prescribed tree | Actual minimum | Unique minimizing root split |
|---|---:|---:|---:|---|
| \(\theta=9/10,\ n=5\) | 3 | \(30/41\) | \(620/861\) | \((3,2)\) |
| \(\theta=21/10,\ n=10\) | 98 | \(2360/3081\) | \(60/79\) | \((8,2)\) |

**3. Programs and saved data — NUMERICAL**

`programs/verify_middle.py` differs from `check_mid.py` only in:

- the module docstring;
- the printed case label `G*` becoming `G'`;
- the printed case label `G2` becoming `G2'`.

After removing the module docstring and normalizing those two labels, the complete abstract syntax trees are identical. There is no computational change.

I ran the three programs with the README arguments:

| Command | Exit code | Comparison with `data/` |
|---|---:|---|
| `python3 programs/verify_minimum.py 520` | 0 | Standard output byte-for-byte identical |
| `python3 programs/verify_cases.py 250` | 0 | Standard output byte-for-byte identical |
| `python3 programs/verify_middle.py 200 400` | 0 | Standard output byte-for-byte identical |

The observed coverage was:

- **Minimum program:** Theorem A values, complete optimal root-split sets and counts for \(3\le n\le520\); exhaustive shapes through \(n=17\), including 24,631 shapes at 17 leaves; Theorem B split sets through \(n=300\) at its eight stated parameters; Theorem D split sets through \(n=300\) at \(101/100,3/2,19/10\); the other-weight example and controls.
- **Case program:** implemented margins for \(1\le b\le a\le250\), at all nine stated valid parameters, with no unexpected nonpositive margins. The \(3/2\) control produced the expected failures.
- **Middle program:** values and complete optimal root-split sets for \(3\le n\le400\), and 20,147 strictly positive implemented margins per parameter, at
  \[
  1+10^{-6},\quad101/100,\quad5/4,\quad3/2,\quad7/4,\quad199/100,\quad2-10^{-6}.
  \]
  Its controls first disagreed at \(n=5\) for \(9/10\), and at \(n=10\) for \(21/10\).

The narrowed computation descriptions at `paper.md:484,486–489`, `README.md:44–45`, and `verify_middle.py:6–10` correctly describe the implemented comparisons. They do not claim verification of every intermediate estimate.

All **15** SHA-256 entries in `README.md:43–57` match their files. The four middle-interval Lean sources are also byte-identical to the counterparts reviewed in ANS-437; this was a file comparison, not a Lean execution.

The sandbox rejected `nice`’s priority adjustment with `setpriority: Operation not permitted`. The commands nevertheless executed the programs successfully. No workaround or alternative priority operation was attempted.

**4. Abstract, tables, attribution and status**

| Location | Verdict | Finding |
|---|---|---|
| Abstract, `paper.md:9` | **CORRECT** | The new uniqueness and mixture claims follow from D and Corollary 4. The historical sentence attributes the open-problem statement to the survey; it does not assert priority. |
| Numerical table, `paper.md:50–67` | **CORRECT — NUMERICAL** | Independently reproduced all 16 rows, \(3\le n\le18\): \(m(n)\), normalized minimum, root-split sets and counts. |
| Lean correspondence table and explanation, `paper.md:456–473` | **CORRECT relative to the reviewed sources** | Preserves the formalization limits and distinguishes unordered uniqueness from ordered-tree equality. Lean was not rerun. |
| Computation table, `paper.md:479–489` | **CORRECT** | Ranges and independent-versus-repeated checks are stated appropriately. |
| Provenance, `paper.md:656–660` | **CORRECT relative to the supplied record** | The material credited to ANS-409 and ANS-437 matches those reports. |
| Novelty/search wording, `paper.md:5,645–652` | **CORRECT as bounded reporting** | Novelty is expressly disclaimed and searches are described as nonexhaustive. This round did not repeat or independently audit the historical searches. |
| Arithmetic description, `paper.md:477` | **NEEDS EDIT — minor literal overstatement** | The comparisons are exact, but `verify_middle.py:76` converts minimum margins to floating point for display. |
| Review-status wording, `paper.md:5`, `README.md:16` | **CORRECT before this report; update when attaching it** | The final wording has now received the requested confirmation. |

Replace the sentence at `paper.md:477`:

> “All programs use rational numbers without rounding.”

with:

> All cost and margin comparisons use exact rational arithmetic. `verify_middle.py` converts its reported minimum margins to floating point only for display.

For `paper.md:5`, replace the sentence beginning “Section 8 was then written…” with:

> Section 8 was written from the reviewed proof and from text proposed in ANS-437. Confirmation report ANS-457 checked the final wording and the stated failures for \(\theta<1\) and \(2<\theta<3\), and reran all three Python programs with standard outputs identical to the saved data. Lean was not rerun in that confirmation.

For the last sentence of `README.md:16`, use:

> ANS-457 subsequently checked the corrected passages and the final wording of Section 8, confirmed the stated failures outside the parameter interval, and reran all three programs with standard outputs identical to `data/`. It did not run Lean.

For clarity, update the final cell of `README.md:14` to:

> ANS-437 (written proof and Lean statements); ANS-457 (final wording and program reproduction). Theorem D additionally checked at seven parameter values through \(n=400\).

The theorem statements and the endpoint-failure sentence require no edits.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-023](../papers/equal-weights-colless/paper.md) before its last changes. The four replacements given at the end of the report are made, and this report was added to Section 10 and to the list of changes. `MID.md` and `check_mid.py` are explained in the note to ANS-437. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `9d4ab12fe84822ab9681acc453105bde4d81b437da8d882e86888f489791a1d5`.
