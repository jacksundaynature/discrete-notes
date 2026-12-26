> **Editorial note.** Review of version 1 of AMR-2026-102 by OpenAI Codex, 2026-12-26, reproduced below this note; only the request number in the title is replaced. On the quotation in line 56: the review first calls it wrong and then corrects this verdict in Section 1; its summary was not adjusted. We compared the sentence with the TeX source and the PDF of arXiv:2605.04612v1. It agrees, and it was not changed. The other two points were corrected in version 2. The program `independent.py` is not included. SHA-256 of the original file: `6546f4500b1022877dd5dc9f87542ede9ce0b57a5671f0bf164c50c0fdded538`.

# ANS-871 — Referee report on *The axioms for PJR+ and EJR+ work for every monotone quota*

**Overall verdict — CORRECT on the mathematics.** Theorems 1–3, Lemma 4, the Hare and Droop corollary, and both objections in §7 hold. I found one incorrect direct quotation at line 56 and an overcount of *additional* tests at line 166. Line 153 would benefit from a different example for its parenthetical generalization.

Line numbers refer to `paper.md` version 1, SHA-256 beginning `b4e7230b`, in the review package whose top-level `SHA256SUMS` begins `1d0791e3`. I use the report’s abbreviations. **PROVED** marks mathematical arguments, **COMPUTED** marks finite checks, and **SOURCE** marks comparisons with Dong and Peters [DP], arXiv:2605.04612v1.

## 1. Faithfulness to the source

**CORRECT — SOURCE and PROVED, lines 13–43, 47–54.** The report faithfully translates the source axioms and the two notions. The arbitrary function \(d\) is the report’s generalization. The source specifies group-size thresholds.

- **Lines 13–30.** In [DP] §2, Definition 3, a group of size \(s\) approving a common loser qualifies at level \(\ell\) when \(s\ge \ell n/k\). The largest qualifying level, including zero by default, is \(\lfloor ks/n\rfloor\). The union and individual-maximum tests give exactly \(P_d\) and \(E_d\). In Appendix D.1.1, Definition 18, the Droop inequality is strict, \(s>\ell n/(k+1)\). The largest qualifying level is \(\lceil(k+1)s/n\rceil-1\) for \(s>0\). The separate convention \(d(0)=0\) is essential. The party partition in §2 requires nonempty parties and one whole party per voter. It permits zero supporters. [DP, §§2–3](https://arxiv.org/html/2605.04612v1#S2) · [DP, Appendix D](https://arxiv.org/html/2605.04612v1#A4)
- **Lines 30–37.** Definitions 4–9 give lower quota with the party-size cap, equality for lower quota extension, deletion of a loser, restriction of changed ballots to previously approved winners, addition of winner approvals, and preservation of each loser set and winner count under swaps. Iteration gives arbitrary loser deletion. The change from “lower quota extension” to LQE and the shorter axiom names preserve the content. [DP, §3](https://arxiv.org/html/2605.04612v1#S3)
- **Lines 39–43.** Definitions 10–14 require a nonempty witness, a bijection onto its voter image, an injection on the committee and locally approved candidates, and preservation of incidence in both directions. The ambient electorate has the same size. The report’s injection of voters is a bijection onto its image. New loser approvals are allowed only outside the mapped candidate domain. Coh, ID and MP agree with the source, including copying **any** one member and allowing simultaneous additions from the group union. [DP, §4](https://arxiv.org/html/2605.04612v1#S4)
- **Lines 47–54.** For Hare, the six statements correspond in order to [DP] Theorems 2, 4, 10, 13 and Corollaries 11, 14. Fixing \(n,k\) is legitimate because the axioms never connect different pairs. [DP, PDF](https://arxiv.org/pdf/2605.04612)

**WRONG as a verbatim quotation — SOURCE, line 56.** The report writes “We would suspect our characterizations to also work when replacing the Hare quota by the Droop quota.” The v1 HTML in §5 reads as follows.

> We would suspect our characterizations to also work when replacing the Hare quota by the Droop quota.

The quoted wording above matches the v1 HTML. The **PDF** instead reads as follows.

> We would suspect our characterizations to also work when replacing the Hare quota by the Droop quota.

**Correction to this verdict — CORRECT.** The two accessible renderings agree with the report’s actual line 56, “We would suspect our characterizations to also work when replacing the Hare quota by the Droop quota.” The source raises this as an expectation. Theorem 1 proves it and extends the result to all the stated monotone quotas. [DP, §5](https://arxiv.org/html/2605.04612v1#S5) · [DP, PDF, p. 18](https://arxiv.org/pdf/2605.04612#page=19)

## 2. Theorem 1 and Lemma 4

**CORRECT — PROVED, lines 90–119.**

| Lines | Verdict | Reason |
|---|---|---|
| 90–92, Lemma 1 | CORRECT | A deficient party has a loser and at least one supporter. Conversely, a cohesive group is contained in one party’s supporters, and that party has a loser. The inequality \(d(s_B)\ge d(|S|)\) is the monotonicity step. |
| 94–96, Lemma 2 | CORRECT | Local embedding preserves winner incidence and a common loser. R removes changed voters from every possible cohesive group. MP preserves the group union, and ID cannot increase the maximum. |
| 98, list 1 | CORRECT | After IL and M, the group has the common ballot \(U\cup\{c\}\). R and M give outsiders \(W\setminus U\). The first party is short one winner and the second is nonempty, even if unsupported. |
| 100, list 2 | CORRECT | Nested initial segments preserve each count and make the union size equal to the former maximum. |
| 102–109, Lemma 3 | CORRECT | For an empty ballot with zero entitlement, locality permits adding a common fresh loser. For nonempty \(B\), the complementary party is fully elected, or all voters can join \(B\) when \(W\subseteq B\). In the latter case the changed support count is harmless because \(d(n)\le k\). |
| 111, lists 3–4 | CORRECT | Coh supplies a common loser, so the copied ballot or full union is nonempty. ID or MP produces a homogeneous witness forbidden by Lemma 3. |
| 113–115, Lemma 4 | CORRECT | The argument below excludes every witness meeting the complement of \(S\). |
| 117–119, lists 5–6 | CORRECT | Locality implies IL by lifting a witness from the smaller election. M homogenizes the deficient group for \(P_d\), and S first aligns winner approvals for \(E_d\). Lemma 4 then applies. |

### Lemma 4 in detail

Write \(B=U\cup\{c\}\) and \(H=W\setminus U\). Since \(|U|<d(|S|)\le k\), \(H\ne\varnothing\). In the election on \(W\cup\{c\}\) with ballots \(B\) on \(S\) and \(H\) elsewhere, party \(B\) is entitled to \(|U|+1\) seats and gets \(|U|\). LQE forces rejection and hence a nonempty witness \(T\).

If \(T\) contains an outsider, ID permits copying that outsider’s ballot \(H\) throughout \(T\). Under MP, give everyone in \(T\) its full ballot union. That union is \(H\) if \(T\cap S=\varnothing\), and \(W\cup\{c\}\) otherwise. In each case Lemma 3 forbids the resulting witness. Thus \(T\subseteq S\). Its local data embed into every target election of the lemma, regardless of outsider ballots. The proof also covers \(S=N\).

This establishes the upper inclusions without R or Coh. For \(E_d\) the argument retains S. For either notion it retains LQE, locality, M and the applicable ID or MP.

## 3. Theorem 3

**CORRECT — PROVED, lines 70–78 and 142–160.** The conditions are exact for single-axiom deletions. The most delicate point is that the witness after erasing winner approvals in line 149 may be a different group.

### When the condition fails

**Line 146, ID and MP — CORRECT.** For \(n=1\), every witness is a singleton. Copying or merging leaves its ballot unchanged.

**Line 147, S — CORRECT.** The lower inclusion is \(E_d\subseteq f\) by list 3. Lemma 4 and M give \(f\subseteq P_d\). If \(d(n)\le1\), both tests detect exactly an empty winner union at positive entitlement. If \(d(n)=d(1)\), every E-violation gives a singleton P-violation. In either case the inclusions coincide.

**Line 148, M — CORRECT, step by step.**

1. The reverse inclusion still follows from list 3 or 4. For the upper inclusion, locality supplies IL with M omitted.
2. Fix a common loser \(c\) of the violating group \(S\), and put \(a=d(1)\). If some member approves fewer than \(a\) winners, deleting the other losers gives precisely the singleton ballot required by Lemma 4.
3. Otherwise every member approves at least \(a\) winners. Both violation tests bound every individual count strictly below \(d(|S|)\le a+1\). Integrality forces all counts to equal \(a\) and \(d(|S|)=a+1\).
4. In the P case the union contains each \(a\)-set and has size at most \(a\). All sets coincide. In the E case S permits replacing each set by the same \(a\)-set while preserving acceptance.
5. Delete all other losers. The group now has a common ballot with exactly \(a<d(|S|)\) winners, contradicting Lemma 4. This includes \(a=0\). For \(a=k\) there is no possible violation in step 3.

**Line 149, Coh — CORRECT, step by step.**

1. Failure of the condition means \(d(1)=0\) and, for \(n\ge2\), \(d(2)=\cdots=d(n)=e\). The upper inclusion follows independently from lines 113–119.
2. A singleton witness is impossible by Lemma 3, including when its ballot is empty. This disposes of \(n=1\).
3. For \(s=|S|\ge2\), use ID to copy each member in turn, or MP to give everyone the union. If \(e=0\), even the empty homogeneous ballot is excluded by Lemma 3. For \(e>0\), a copied or merged ballot containing at least \(e\) winners is excluded by the same lemma. Thus the E case gives the individual bounds and the P case gives the union bound. Each list uses only its own witness axiom.
4. Two members sharing a loser would violate the corresponding target criterion at entitlement \(d(2)=e\). Hence the loser sets on \(S\) are pairwise disjoint.
5. Blank the outsiders by locality of \(S\). Now erase all winner approvals. Acceptance of the erased profile would imply acceptance before erasure by M. Thus rejection persists. Choose a fresh witness \(T\) of this rejection.
6. Every remaining nonempty ballot is disjoint from every other one. Deleting globally unapproved losers preserves the entire local domain of \(T\). Add a distinct new loser to each empty ballot. These additions preserve all old incidences on \(T\), even when an empty voter belongs to \(T\).
7. The resulting parties are the nonempty loser ballots and \(W\) as an unsupported party. Each supported party has one voter. Both \(d(1)\) and \(d(0)\) vanish, so LQE forces acceptance, contradicting \(T\).

The change of witness in step 5 and the fresh candidates in step 6 are both legitimate. A fixed candidate bound could obstruct the latter step.

### When the condition holds

| Lines | Verdict | Verification |
|---|---|---|
| 151–153, LQE | CORRECT | No witnesses give universal acceptance for \(d(n)>0\). For \(d(n)=0\), constant positive-group entitlement \(k\) separates the notions. More generally this stronger entitlement implies LQ for \(d\). |
| 154, M | CORRECT | Equal winner sets persist under MP, and equal winner counts persist under ID and S as required. In the example the two homogeneous classes have sizes \(1,s-1\) and scores \(D-2,D-1\). The whole group fails both target tests. |
| 155, S | CORRECT | Copying one ballot preserves a common loser and can only shrink the union. Line 138 separates the notions. |
| 156, Coh | CORRECT | A supported nonempty party must obtain a winner when \(d(1)>0\). A singleton approving no winner therefore adds no rejection on quota-compliant party lists. Empty ballots separate the notions. |
| 157, Coh | CORRECT | The voter approving both losers forces them into one party on a party list. Copying any member creates an ordinary cohesive E-witness. Merging preserves the two-loser condition and the winner union. The two endpoint voters prevent a common loser for the full group. |
| 158–160, ID and MP | CORRECT | Unequal loser sets with a common loser survive local embeddings because an old distinguishing candidate retains its incidence. Party-list supporters sharing a loser have identical ballots. The displayed pair approves all winners, so the extra rejection is strict. |

**Clarification for line 153.** For the parenthesis “This works whenever \(d(1)<k\),” take one voter approving \(c\) and exactly \(d(1)\) winners, with all other ballots empty. This separates the constant-\(k\) notion from both targets for every such \(d\). The preceding unanimous \(c\)-only profile separates them when \(d(n)=0\).

## 4. Theorem 2, corollary and quota examples

**Theorem 2 — CORRECT, PROVED, lines 60–68 and 123–140.**

| Axiom | Redundancy | Necessity |
|---|---|---|
| LQ, 125, 133 | Zero top entitlement makes every committee satisfactory. | Universal acceptance separates on a unanimous loser-only profile. |
| IL, 126, 134 | Constant positive-size entitlement reduces failure to a singleton. R then M create the complementary party. Unused candidates form an unsupported party if needed. | Equal loser sets are preserved by M and S. R removes changed voters from possible cohesive groups. A common loser plus distinct private losers leaves only singleton tests. |
| R, 127, 135 | Only \(N\) can violate, so there are no outsiders to reset. | Testing all supporters of each loser agrees on party lists by monotonicity of \(d\). The voter approving all winners raises both scores to \(k\). |
| M, 128, 136–137 | For one voter IL already produces the required party. In the other case a violation needs all voters and zero winner approvals. | The empty-ballot exception survives IL, R and S. In the second parameter range \(d(1)=0\), so line 154 applies and preserves IL and R. |
| S, 129, 138 | The two equality cases are exactly those used at line 147. | At the first size attaining \(D\), the two overlapping winner sets have union size \(D\) and maximum \(D-1\). Every smaller cohesive group gets at least its entitlement. |

For line 134 take \(c,c_1,\ldots,c_n\) pairwise distinct. Line 140 correctly associates these examples with the universal, difference and weak notions of [DP], subject to the correction in §7. [DP, Appendix D](https://arxiv.org/html/2605.04612v1#A4)

**Corollary — CORRECT, PROVED, lines 80–82.** Both quotas have \(d(n)=k\). For \(n,k\ge2\), \(d(1)<k\) and \(d(n-1)\ge1\). For \(n\ge3\), \(2(k+1)/n\le k\) and \(2k/n<k\), giving \(d(2)<k\). For \(n=2\), \(d(1)\ge1\). The exact-list M condition reduces to \(k/n<k-1\) for Hare and \((k+1)/n\le k-1\) for Droop. Among \(n,k\ge2\) both fail only at \((2,2)\). If \(n=1\) or \(k=1\), S already fails the necessity condition. The same tables imply the corresponding assertions for the P lists in the abstract.

**Nonmonotone quotas — CORRECT, PROVED, lines 9 and 84.** In the reported example \(W\) meets both party requirements, but a singleton approving only \(c\) violates both tests. More generally, take any drop \(d(s)>d(t)\) with \(1\le s<t\le n\). Give \(t\) voters a party with \(d(t)\) winners and one loser, and the others the complementary winner party. The latter is nonempty because \(d(t)<k\). The committee meets quota, while any \(s\) voters in the first party violate both tests. This proves the general statement about failure of exact characterization. The upper-inclusion transformations in lines 98–100 only use the entitlement of the chosen group.

## 5. The two appendix errors

### Difference-EJR+

**CORRECT — SOURCE and PROVED, lines 176–178.** [DP] Appendix D.1.2, Definition 21, ends with

\[
\left|\bigcup_{i\in N'} A_i\cap W\right|<\ell .
\]

Proposition 23 explicitly claims “independence of approval swaps.” The union is visible in the [v1 HTML, Appendix D](https://arxiv.org/html/2605.04612v1#A4) and the definition and proposition appear on [PDF p. 29](https://arxiv.org/pdf/2605.04612#page=30).

With \(n=k=2\), both singletons have one winner and the pair initially has two in its union. After the second voter changes \(b\) to \(a\), the pair has one. Both loser sets remain \(\{c\}\), and both winner counts remain one. The printed notion therefore violates S. The maximum formulation in §4 makes this statistic swap-invariant. With the equal-loser-set restriction it also has M, R and LQ. Adding a private loser to one of the two identical ballots \(\{a,c\}\) makes the committee pass the restricted test while failing ordinary EJR+. Deleting that private loser witnesses failure of IL. Thus the proposed correction recovers the proposition.

### Empty notion

**CORRECT — SOURCE and PROVED, lines 176 and 179.** Appendix D.1.1 proposes the empty notion with a witness function “selecting all subsets of \(N\).” Appendix D.3 repeats that “the empty notion satisfies everything except being a lower quota extension.” [DP, Appendix D](https://arxiv.org/html/2605.04612v1#A4) · [PDF pp. 27 and 30](https://arxiv.org/pdf/2605.04612#page=28)

Take \(C=W\). No nonempty group can point to a common loser. Coh forces the witness family to be empty, and Definition 11 forces acceptance. This rules out every cohesive witness function for the empty notion. Selecting *all* subsets also includes the prohibited empty group. The Droop alternative works for the source’s unrestricted-domain separation. For fixed sizes where Hare and Droop agree it cannot distinguish them, which line 153 handles separately.

## 6. Computational audit

### Supplied programs

**COMPUTED — CORRECT execution, lines 162–168.** I ran `bash run_checks.sh` with its temporary directory under the assigned working folder. It exited 0 and printed `ALL CHECKS PASSED`.

| Check | Observed result | Scope verified from code |
|---|---|---|
| A, `fixpoint.py` 39–108 | All four comparisons true at 13 Hare and Droop sizes and 48 quota-loop cases | Backward propagation of forced rejection for lists 1–2, and elimination of impossible local witness types for 3–4. The bounded computations compare with the natural notions and witnesses. |
| B, `necessity.py` 62–114 | 602 cases, 409 needed, 193 redundant | Ten size triples, all monotone quotas there, with IL omissions skipped at lines 101–102 where the loser bound is too small. |
| C, `necessity.py` 117–171 | 809 construction comparisons passed | Nine size triples. Tests the stated separating notions, with the two-loser constructions restricted to sizes allowing them. |
| Corollary, 185–197 | Passed for \(1\le n,k\le40\) | Evaluates the conditions and the \((2,2)\) exception arithmetically. |
| Controls, `fixpoint.py` 109–110 and `necessity.py` 174–183 | Both coarsest comparisons true and both largest-witness comparisons false for the decreasing quota. Swap failure only for the union. EJR+ lower quota extension fails. | The decreasing-quota witness comparison exits at its first mismatch. The separate party-list control tests EJR+ directly. |

**GAP in the count description, line 166.** “48 further quota functions” counts repeated cases. Lines 103–107 of `fixpoint.py` enumerate all monotone quotas at six sizes, including the already tested Hare and Droop choices. I counted **40 additional** \((n,k,m,d)\) cases after removing those overlaps. Replace the phrase with “all 48 monotone quota cases at six of these sizes, including repeats.”

**CORRECT with scope qualifications, lines 167–168.** Part 1 stops searching a case once it finds an accepted violating profile. This suffices for the necessity decision. Part 2 tests listed witness constructions, including locality under addition of a loser. Permutation invariance follows from their formulas. It does not search over all possible witness functions. The report explicitly identifies the untested direction of Theorem 3. `run_checks.sh` lines 9–20 check output patterns, so the code audit and the observed results matter in addition to the exit status.

### Independent tests of Theorem 3

**COMPUTED.** I wrote `independent.py` from the acceptance and witness constraints. It represents a profile and each nonempty voter group by a multiset of ballots. It propagates acceptance and absence of witnesses together. Acceptance forbids every constituent witness, and absence of all such witnesses forces acceptance. The program also propagates the contrapositives of locality and ID or MP, and the retained M and S implications. It enforces party-list acceptance and treats forced acceptance of a deficient party list as a contradiction.

For \(d(1)=0\), I included the consequence that disjoint nonempty parties with empty voters can be completed by assigning each empty voter a fresh private loser. This matters for candidate bounds. In an initial run with just two losers, \(n=2,k=1,d=(0,0,1)\), the profile \((\varnothing,\{c,d\})\) escaped the P constraints when Coh was omitted. The fresh-party completion eliminates it. This illustrates exactly the last locality step of line 149.

For omitted M, I seeded acceptance separately for each target-rejected profile and checked for a contradiction. For omitted Coh, I checked which target-accepted profiles were forced accepted. These are finite implication tests. The general proofs above justify the unrestricted conclusions.

| \(n,k,\#\text{losers}\) | Profiles up to voter permutation | Quotas | M needed / tested | Coh needed / tested |
|---|---:|---:|---:|---:|
| 1, 2, 2 | 16 | 3 | 0/6 | 4/6 |
| 2, 1, 2 | 36 | 3 | 0/6 | 2/6 |
| 2, 2, 2 | 136 | 6 | 2/12 | 6/12 |
| 3, 1, 2 | 120 | 4 | 0/8 | 4/8 |
| 3, 2, 2 | 816 | 10 | 6/20 | 14/20 |
| 4, 1, 2 | 330 | 5 | 0/10 | 6/10 |
| 3, 1, 3 | 816 | 4 | 0/8 | 4/8 |
| 3, 2, 3 | 5,984 | 10 | 6/20 | 14/20 |
| **Total** | **8,254** | **45** | **14/90** | **54/90** |

All 180 decisions agreed with lines 75 and 77. Each quota was tested for both lists. Two examples found by the search were as follows.

- **M.** For \(n=k=2,\ d=(0,0,2)\), take \(W=\{a,b\}\) and ballots \(\{c\},\{a,c\}\). Both targets reject. Without M, both equal-approval constructions accept. Adding \(a\) to the first ballot forces rejection by LQE.
- **Coh.** For \(n=3,k=1,\ d=(0,0,0,1)\), take \(W=\{a\}\) and ballots \(\{c\},\{d\},\{c,d\}\). Both targets accept. The two-loser witness rejects. This was the only extra profile up to voter permutation for each list at this size with two losers.

I also directly evaluated the two swap profiles of line 178, the decreasing-quota example of line 84, and the party construction above for **all 373 nonmonotone functions** with \(1\le n\le4,\ 1\le k\le3,\ d(0)=0,\ 0\le d(s)\le k\). Every construction produced the stated failure.

## 7. Editorial disposition

**CORRECT** for all requested mathematical results and both appendix objections. **GAP** for the word “further” at line 166. At line 153, spell out the singleton example for the stronger LQ claim. The quotation at line 56 should be checked against the exact rendering cited, with the v1 text linked in §1. No novelty assessment is included.
