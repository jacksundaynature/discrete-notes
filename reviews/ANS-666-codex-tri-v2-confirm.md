**ANS-666 — Confirmation review of AMR-2026-070, version 2**

Reviewed the draft of version 2 against ANS-660 and the preceding draft of version 1. Verification completed on **2026-12-25 at 07:32:16 JST**. Line references below concern the draft of version 2.

**Verdict:** the mathematics, computational range, comparison numbers, and attribution are consistent with ANS-660. One replacement at `paper.md:255` resolves the wording issues in items 1–3.

| Requested item | Verdict |
|---|---|
| 1. Section 8: scope, proof repair, and credit | **NEEDS FIX** only for the explanatory wording at line 255. The theorem and proofs are adequate. |
| 2. Theorem 1(d), table, and comparison range | **NEEDS FIX** only for the table introduction at line 255. The formulas and numbers are correct. |
| 3. Conjectural equality and limitation of the method | **NEEDS FIX** to qualify the comparison with Theorem 1(b) as asymptotic. The conjecture is correctly identified. |
| 4. Status, review records, Changes, README, and numbering | **ADEQUATE** as a record preceding this confirmation. |

**Required wording replacement**

At `paper.md:255`, replace:

> So Proposition 3 alone cannot give more than $3/2$ in the limit, and it does not improve Theorem 1(b). Some values of $k\cdot t(k)$, rounded to four places:

with:

> Thus the scaled lower bound supplied by Proposition 3 tends to $3/2$, so this method does not improve the asymptotic constant $28/17$ in Theorem 1(b). The following are lower and upper bounds for $k\cdot t(k)$, rounded to four decimal places:

The existing wording has two problems: the table gives bounds, whereas the values of \(t(k)\) remain unknown; and the finite-\(k\) bound can improve the explicit inequality in Theorem 1(b), as it does at \(k=30\).

**1. Section 8 and the repair**

Theorem 10(a)–(c), `paper.md:243–249`, correctly transfers the results established in ANS-660:

- **Proved:** the construction, \(d_k\le D_k\le k\log_\varphi k+k\), both lower bounds, and \(d_k=k\log_\varphi k+O(k)\).
- **Computer-assisted proved:** \(d_k=D_k\) for exactly \(2\le k\le60\).
- **Conjecture:** equality for every \(k\ge2\).

The construction and row arguments at lines 266–325 preserve the reviewed reasoning. In particular, lines 321–325 use only the necessary label conditions and the sandwich \(r_k\le d_k\le D_k\); they do not assume geometric realizability of arbitrary label assignments.

Lemma 14 correctly incorporates the repair at line 313. The monotonicity arguments reduce the maxima to the stated finite comparisons, giving
\[
\max A(g)=5-\sqrt5,\qquad
\max B(g,c)=27-7\sqrt5<12.
\]
Credit is explicit in the Status paragraph, line 5, and Provenance, line 370.

**2. Theorem 1(d) and numerical comparison**

The formula and range at `paper.md:45–49` agree with ANS-660. Independent exact rational calculations confirm that, within \(10\le k\le60\), the new bound strictly exceeds both earlier bounds exactly for
\[
10\le k\le55,\qquad k=57,59.
\]
The exceptions are \(56,58,60\), where Theorem 6 is stronger.

Every displayed number at lines 259–264 is correctly rounded to four decimal places. Only the introductory wording needs replacement.

**3. Conjecture and asymptotic scope**

Equality for all \(k\) is explicitly conjectural at `paper.md:251`, remains open at line 353, and is labelled “conjecture” in `README.md:19`.

The expansion at `paper.md:253` is correct and concerns the scaled lower bound from Proposition 3. It makes no assertion that \(k\,t(k)\) converges to \(3/2\). The replacement above makes the following sentence equally precise.

**4. Metadata and unchanged material**

The Status paragraph, Section 9 checks table, README evidence table, and `REPO-ROWS.md:5,9` accurately distinguish the relaxed computation through \(k=60\) from the independently written direct-bar computation through \(k=20\).

The naming correspondence in `README.md:23` and the editorial note attached to the ANS-660 copy is correct. That copy preserves the original review body apart from the two declared substitutions; its stated original SHA-256 matches.

Comparison with the draft of version 1 confirms the Changes entry at `paper.md:399`: earlier theorem declarations and numbering remain unchanged, and old Sections 8–11 become Sections 9–12. The statements that the English text had not been reviewed accurately describe the history before this confirmation.

**Verification performed**

Fresh checks completed successfully:

- Rebuilt and reran `labels.cpp` for all **59 cases**, \(2\le k\le60\): \(r_k=D_k\) throughout.
- Independently verified the comparison range, every table entry, the closed form through \(k=2999\), and the finite comparisons in the maxima repair.
- Reran `one_side.py`: all reported checks passed.
- Verified all **27** checksum entries.
- Confirmed that the reviewed C++ executable code is unchanged apart from comments, and `side_third.py` is byte-identical to the ANS-660 independent program.

I did not rerun the complete unchanged reproduction suite or the direct-bar searches from ANS-660. The scheduling adjustment requested by `nice` was denied; its child process nevertheless ran and completed. No permission workaround was attempted.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a draft of version 2 of [AMR-2026-070](../papers/triangular-lattice-bar-packings/paper.md); the line numbers are those of the draft. The replacement that it asks for was made with its wording. After it only that passage and the descriptions of the reviews were changed. In the title the request number was replaced by the number of the report, and the names of two internal folders were replaced; nothing else was changed. SHA-256 of the original report: `cefa9f92d9f9e1913134fcb8b5705077e6d8098ad391695e209ad1eb2d6e03b3`.
