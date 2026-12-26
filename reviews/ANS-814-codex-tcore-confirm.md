# ANS-814: Confirmation review

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-099](../papers/temporal-voting-core/paper.md); its line numbers refer to that draft, in which Theorem 1 had another tie-break. The program of the reviewer is not included. In this copy the request number in the title and a link to that program are replaced; nothing else was changed. SHA-256 of the original report: `e1a4fd36c337f35fc6df1dd2ccbf69abcd11351befdba7220fa3c87761a74800`.

Reviewed `review-099b/paper.md`, SHA-256  
`4a735769d55e85e2646ac772d9f9f6e74876b7f8276589bce18705f0bfad9ba7`.

**Verdict: CORRECT for all requested mathematical claims.** No mathematical GAP or WRONG statement was found. The attribution to Teh is substantially accurate; a few clarifications would make the overlap more explicit. All arguments below are **proved**; the separate computational checks are labelled **numerical**.

**1. Proposition 4: step bound and stopping rule — CORRECT (lines 96–107).**

Put \(M=nH_\ell L_\ell\), which is an integer. Every PAV score belongs to \(L_\ell^{-1}\mathbb Z\), and an (A) step increases it by at least \(1/L_\ell\). Thus there are at most \(M\) such steps.

If there are \(a\) steps of type (A), there are at most \(a+1\) blocks of consecutive (B) steps, including the initial and final blocks. Each block has length at most \(\ell\), because every (B) step strictly decreases the integer \(\min_i u_i\in[0,\ell]\). Consequently,
\[
\#\text{steps}\le a+\ell(a+1)
\le(\ell+1)M+\ell
<(\ell+1)(M+1).
\]
This supplies the counting detail omitted after “This gives the bound” on line 105.

The stopping implication is also correct. Under a hypothetical Core violation, (E1) gives positive satisfaction to every voter and places every currently approved round inside \(T\). Choose a minimum-satisfaction voter \(i\) and a round \(r\in T\) she currently approves. Since \(1\le k\le t\), a \(k\)-element \(R\subseteq T\) containing \(r\) exists. By (E2), the comparison replacement in round \(r\) preserves PAV and removes an approval from \(i\). The new minimum is therefore at most \(u_i-1\), contradicting termination.

The running-time consequences on line 107 follow. Exact comparisons use integers with polynomial bit length: multiply PAV by \(L_\ell\), whose bit length is \(O(\ell)\). Scanning all single-round replacements is polynomial per step. Together with \(L_\ell=e^{O(\ell)}\), this proves the stated \(e^{O(\ell)}\)-times-polynomial bound, including the logarithmic-\(\ell\) regime.

**2. Proposition 5 — CORRECT (lines 122–134).**

The blocking construction works for every three-round set \(R=\{r_1,r_2,r_3\}\). Put each \(r_j\) in its designated \(P_j\), then distribute the remaining twelve voters four per part. Each chosen complement excludes its round’s index and is therefore approved by its ten members. Every coalition member belongs to exactly two complements, improving from satisfaction \(1\) to \(2\).

The global PAV maximality argument covers every competing outcome:

- A candidate approved by nobody can be replaced by \(*\), strictly increasing PAV. It therefore suffices to consider the supported alternatives.
- For \(j=1\), the change is exactly \(10/2-1-60/15=0\).
- For \(j=2\), start with the sum of the two zero-valued single changes. At least five voters belong to both alternative supporter sets, each producing a correction \(-1/6\). The two changed-round indices produce corrections at most \(1/2\) each. The sixty outside voters contribute a further correction
  \[
  -60(1/14-1/15)=-2/7.
  \]
  These voter classes are disjoint, since neither changed-round index can lie in the intersection. Hence the total is at most
  \[
  1-\frac56-\frac27=-\frac5{42}<0.
  \]
- For \(j\ge3\), the coalition’s total satisfaction is \(15+9j\). Concavity of the interpolated harmonic function gives exactly the stated upper bound \(g_j\). At \(j=3\),
  \[
  \lambda_3-g_3
  =4+\frac{60}{14}+\frac{60}{13}-\frac{23}{2}
  =\frac{255}{182}>0.
  \]
  For \(3\le j\le14\), \(g_{j+1}-g_j\le3\), whereas
  \(\lambda_{j+1}-\lambda_j=60/(15-j)\ge5\).
  Thus all remaining changes are negative.

This proves global maximality, rather than merely local maximality.

**3. Proposition 6 — CORRECT (lines 142–144).**

Among three selected candidate occurrences, one group receives at most one occurrence belonging to that group.

If it receives exactly one, its current utility vector is one of
\[
a:(2,0,1),\qquad b:(1,2,0),\qquad c:(0,1,2).
\]
Respectively, replacing this benchmark by one occurrence of \(c,a,b\) strictly improves two voters. Candidates belonging to the other group contribute zero, so these comparisons use the voters’ full current utilities.

If the group receives no own candidate, all three current utilities are zero; the two voters assigning positive utility to \(a\) strictly improve from one occurrence of \(a\).

In either case the improving pair has entitlement
\[
\left\lfloor\frac{3\cdot2}{6}\right\rfloor=1.
\]
Utilities are identical across rounds, so the same deviation works for **every** singleton \(R\). This is precisely a wCore violation.

**4. Weighted voters — CORRECT (line 139).**

No rationality assumption on the positive weights is needed. Write
\[
W=w(N),\quad w_{\min}=\min_iw_i,\quad
q_r=\sum_{i\in W_r}\frac{w_i}{u_i}.
\]
Then
\[
\sum_rq_r=\sum_{i:u_i>0}w_i\le W.
\]
For a blocking pair, use \(k=\lfloor t\,w(S)/W\rfloor\). The weighted versions of (3)–(4) give
\[
w(S)\le\frac{k}{t}\sum_{r\in T}q_r
\le\frac{w(S)}W\sum_{r\in T}q_r\le w(S).
\]
Positivity of every weight yields the same individual equality consequences (E1)–(E2).

Using weighted PAV and weighted \(G\), the final averaged inequality becomes
\[
\frac1{w(S)}\sum_{i\in S}w_iK^{-(u_i+1)}
\ge
\frac1W\sum_{i\in N}w_iK^{-u_i}.
\]
For \(m=\min_i u_i\), its left side is at most \(K^{-(m+1)}\), while its right side is at least
\[
\frac{w_{\min}}W K^{-m}.
\]
Thus \(K\le W/w_{\min}\), contradicting the specified choice. This proves every mathematical assertion in the weighted-voter bullet. The unweighted iteration bound is not asserted there for weighted elections and should not be extended without qualification.

The adjacent \(0/c_i\) statement on line 140 is also **CORRECT**, provided satisfaction is normalized by \(c_i\) before applying the approval-based scores.

**5. Comparison with Teh — CORRECT, with attribution clarifications (lines 11, 101, 107, 120, 138, 158).**

I inspected [Teh, arXiv:2609.35826v1, Sections 3 and 5–6](https://arxiv.org/html/2609.35826). Proposition 5.4 contains exactly the two local stopping conditions, proves their satisfiability, and uses a minimum-satisfaction voter in the equality case. Example 5.1 supplies the three-voter local-PAV failure. Theorem 5.2 supplies polynomial computation of FJR+. The inspected text does not state the temporal Core consequence or the iteration bound of the present Proposition 4.

The attribution therefore identifies the essential overlap correctly. To make it complete:

- On line 158, replace “needs only the averaging over \(R\)” by “follows by adding the averaging and equality argument of Section 2 and the minimum-satisfaction replacement argument of Proposition 4.”
- Explicitly describe Proposition 4’s existence component as a **Core consequence of Teh’s existing local criterion**.
- Line 138’s extension to round-dependent candidate sets is also explicitly covered in Teh’s Section 5.2.

The assertion that Teh’s representation guarantee alone does not imply Core is **proved** by a small example. With two voters and two rounds, let candidate \(a\) have supporters \(\{1,2\}\) in round 1, candidate \(c\) have supporter \(\{2\}\) in round 2, and all other approvals be empty. Outcome \((b,c)\) gives \((0,1)\). For coalitions \(\{1\},\{2\},N\), the sums of maximum round support are \(1,2,3\), so
\[
\max_{i\in S}u_i\ge\left\lfloor\frac{\sum_rh_r(S)}2\right\rfloor
\]
always holds. Nevertheless, \((a,c)\) strictly improves both voters and blocks.

**6. Independent numerical checks and English corrections.**

**Numerical:** `independent_check.py`, written without importing the author’s programs, completed successfully in approximately \(0.17\) seconds using exact arithmetic. It checked:

- all \(455\) blocking witnesses and all \(j=3,\ldots,15\) inequalities for Proposition 5;
- all \(216\) outcomes against the literal wCore quantifiers for Proposition 6;
- all \(256\) two-voter, two-round, two-candidate approval elections: \(1{,}024\) unweighted search runs, and \(400\) weighted local optima for weights \((1,2)\).

These finite checks support, but do not replace, the proofs.

Suggested wording repairs:

- Line 86: “A polynomial-time guarantee for nonintegral entitlements” is clearer than “except for integral pairs.”
- Line 101: specify the displayed threshold guarantee rather than the vague “representation property for average satisfaction.”
- Line 140: explicitly say “normalize each voter’s utility by \(c_i\).”
- Line 144: say “the vectors list the three voters’ utilities for each candidate,” avoiding row/column ambiguity.
- Line 162: remove `OPENALEX-PENDING`.
- Lines 5 and 172: update the review status; the blanket Lean statement on line 5 should also be reconciled with the formalization reported in the request. I did not rerun Lean.
