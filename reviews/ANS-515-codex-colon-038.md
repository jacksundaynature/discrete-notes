# REQ-515 — Confirmation referee report

**Verdict: CORRECT.** The English paper agrees mathematically with `PROOF.md` and its attribution revision. The review history and Codex’s contribution are accurately described. All nine README commands completed successfully, and the distributed programs have exactly the stated changes. **No GAP or WRONG item was found.**

References below use line numbers in the submitted `paper.md` and `README.md`.

## 1. Agreement of the English proof

| Claim or step | Reference in `paper.md` | Verdict |
|---|---|---|
| Theorem 1.1, assumptions and previously established cases | Lines 15–51 | **CORRECT** |
| Order-free criterion and envelope \(B\) | Lines 55–86 | **CORRECT** |
| Remainder estimate, claims and local surplus bounds | Lines 89–190 | **CORRECT** |
| Orders whose last core has maximum degree | Lines 192–240 | **CORRECT** |
| Supplier allocation, telescoping and reduction to one core | Lines 242–311 | **CORRECT** |
| One-core statement and reduction to three values of \(a\) | Lines 313–348 | **CORRECT** |
| Added explanations in §7.3 | Lines 351–387 | **CORRECT** |
| Added explanations in §8 | Lines 389–456 | **CORRECT** |
| Added explanations in §§9.1–9.4 | Lines 458–557 | **CORRECT** |
| Small-\(M\) reduction and finite certificate | Lines 559–595 | **CORRECT** |
| Corollary 1.2, including the bridge extension | Lines 32–38 | **CORRECT** |

The notation changes are consistent: the Japanese proof’s \(T,\tau,J,q,\kappa\) in the relevant sections become \(\Phi,\psi,\Lambda,\chi,\gamma\), respectively, where those local names are used. The hypotheses and boundary cases are preserved.

In the requested focus areas:

- **§7.3:** The midpoint-error estimate and all three bounds J1–J3 agree with the Japanese proof. Writing \(E=P^c-P\), the comparison uses
  \[
  E(\zeta)-E(\zeta+n/u)\le\varepsilon.
  \]
  Thus one \(\varepsilon\), rather than two, suffices. The density calculation and the monotonicity argument for J2 are correct.
- **§8:** Lemma 8.1 preserves the three alternatives. Lemma 8.2 correctly handles both the convex minimization in \(d_f\) and intervals crossing several positive and negative half-cells. The concluding comparisons cover both \(x>0.11\) and \(x\le0.11\).
- **§9:** The expanded endpoint and concavity arguments preserve the original bounds, including the \(n=c<u\) endpoint, the exceptional loss bounded by \(0.002\), and the three endpoints in §9.4.

The earlier corrections remain present: the free-core conclusion is an inequality, the supplier is excluded after telescoping, equal-degree ties place its leaves last, and the derivative formula for \(g\) excludes integers.

**These are proved statements**, with the finite parts proved by outward-rounded computation under the stated arithmetic and software assumptions.

## 2. Status and attribution

**CORRECT:** `paper.md:3–7,603–625,638–644` and `README.md:14–27`.

The descriptions correctly distinguish the reports:

| Report | What it established |
|---|---|
| ANS-493 | The earlier envelope and charging arguments underlying §§2–5, with rational interval certification of constants and minor wording corrections. |
| ANS-505 | The conditional one-core reduction, after correcting the free-core equality and excluding the supplier; it also established the two unconditional cases. The K lemma was still conjectural. |
| ANS-509 | The remaining analytic cases and finite certificates. It identified a **GAP** in the original global floating-point error argument and supplied replacement outward-rounded interval certificates. |
| ANS-511 | The consolidated proof, consequences and bridge extension, and the author’s replacement interval programs. |

The paper appropriately treats Codex’s certificates as a **contribution to the proof**. It does not credit the original floating-point error estimate with establishing rigor, and it distinguishes the replacement certificates from the author’s later second computation.

The “English text has not been reviewed” statements accurately describe the frozen package’s status before this confirmation. This report now supplies that confirmation.

## 3. Program identity and README reproduction

**CORRECT:** `README.md:31–52`.

I compared all **19 distributed program and output files** against their reviewed sources:

- **15 files are byte-identical**, including every distributed output.
- `cert_boxes.py`, `cert_slope.py` and `consts.py` differ only in comments. Their remaining text and parsed executable structure are identical.
- `const_interval.py` differs by exactly one replacement: its absolute source path becomes `Path(__file__).with_name('consts18.py')`.
- The accompanying `consts18.py` is byte-identical to the original constant list.

All nine commands were freshly executed from a copy inside the designated working folder. The environment was Python **3.9.6**, NumPy **2.0.2**, gmpy2 **2.3.2**, and MPFR **4.2.2**.

| Command | Fresh result |
|---|---|
| `python3 iv_test.py` | All containment checks passed; controls reproduced. |
| `python3 cert_boxes.py` | All boxes certified for \(M=2,3,4\); all three controls returned `NOT CERTIFIED`. |
| `python3 cert_slope.py` | All 96 values \(5\le M\le100\) certified; controls reproduced. |
| `python3 consts.py` | All 89 lower endpoints positive. |
| `python3 final_check.py` | All reported numerical tests and controls reproduced. |
| `python3 interval_audit.py 2 3 4` | All three domains certified; counts, bounds and depths reproduced exactly. |
| `python3 interval_audit.py slope` | All 96 values certified, using 9,754 evaluations. |
| `python3 const_interval.py` | All 65 comparisons certified. |
| `python3 certify_constants.py` | All 27 rational interval checks passed. |

Every command exited with code **0**. Eight outputs were byte-identical to the supplied outputs. The remaining output, from `interval_audit.py 2 3 4`, differed **only in its three elapsed-time fields**, as the README anticipates.

The random checks are **numerical evidence only**: 20,000 occupation orders had no violations; the \(0.8N\) control produced 1,806 violating orders. The box comparisons also reproduced zero failures over 30,000 points for each \(M=2,3,4\). A control returning `NOT CERTIFIED` means failure to certify the modified assertion, not a proved counterexample.

## 4. Scope and limitations

This was a confirmation audit using the existing proof and reports, not a blind reconstruction; I read the consolidated explanations before completing the checks of the added arguments. I did not rerun the older certificates supporting the cited result from AMR-2026-024, or independently verify the historical literature-search account. No novelty claim or external literature search was made.

The sandbox denied the requested `nice` priority adjustment. No workaround was attempted; the command nevertheless launched, and all reproduction runs completed. No source files were modified.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report compares the text of [AMR-2026-038](../papers/colonization-complete-graphs-leaves/paper.md), before its last changes, with the merged proof in Japanese (`PROOF.md`, not included); its line numbers refer to that version. After the report only the statements about the review status in the paper and its README and the version number in the reference to AMR-2026-024 were changed. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `0632e18c23dbcbacf806df6a5d4471c2c3f94fe33dce28cec0e9667dc6a3689e`.
