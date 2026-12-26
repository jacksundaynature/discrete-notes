# Referee report on AMR-2026-168

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-168](../papers/approval-ranking-turns/paper.md), which is not included; its line numbers, also those for the program, refer to that draft. The search code mentioned in Section 6 (`types2.cpp`) and the programs of the reviewer are not included; the remark in the draft that relied on this search was removed. In this copy this note and a newline at the end of the file are added; nothing else was changed. SHA-256 of the original report: `2e3184fcb7d0d72e105e8b852a0c61734a48829b6d5e54f069005a05f41b2cd8`.

**Verdict.** Lemmas 1–2 and Theorems 3–5 are **CORRECT — PROVED**. No theorem needs withdrawal. The abstract’s unconditional promise of an approved candidate on every turn is **WRONG** and should be qualified. The citation for Lemma 1 should point to the full characterization, and the literature discussion should mention a closely related weight-raising algorithm. The report correctly describes a partial result for the Becker–Frank question.

I reviewed the frozen version whose `SHA256SUMS` begins `0c435e2c`. All six file checks passed. Line numbers below refer to `paper.md` unless another file is named.

## 1. Statements, definitions and citations

**CORRECT — lines 15–22, 80.** Take \(n\ge1\) and apply PJR only for \(1\le k\le m\), as in the source. The empty prefix serves as the induction base. The definitions of PJR, PO and wPO agree with Becker and Frank. The strict improvement of *every* voter in the definition of wPO matters here. The quotation on line 22 is on page 2. Theorems 1, 2 and 3 give the three comparisons reported there. [Becker and Frank, pp. 2, 4–5, 8, 13](https://arxiv.org/pdf/2612.35194#page=2)

**WRONG — line 11, abstract.** The phrase “in each turn a candidate approved by the voter whose turn it is joins the committee” omits exhaustion. Take one voter, two candidates \(a,b\), and \(A_1=\{a\}\). The first turn must take \(a\), and the second must take \(b\). Replace the phrase with “on each turn the voter gets an approved candidate if one remains, and otherwise a highest-scoring remaining candidate is added.” Theorem 3 already has the correct qualification.

**CORRECT — PROVED, Lemma 1, lines 26–30, 72, 81.** Put \(k=|W|\). For \(0<k<m\), choose a threshold \(\tau\) between the largest outside score and the smallest inside score. For any fractional size-\(k\) committee \(x\),

\[
\sum_i w_i\bigl(u_i(W)-u_i(x)\bigr)
=\sum_{c\in W}(1-x_c)(w(c)-\tau)
 +\sum_{d\notin W}x_d(\tau-w(d))\ge0.
\]

The threshold terms cancel by equal size. Strict positivity of every weight rules out a Pareto improvement. At \(k=0,m\) the fractional committee is unique. Ties cause no difficulty.

**CORRECT citation with a precision edit.** In [BBFGO, v2, p. 8](https://arxiv.org/pdf/2606.11160#page=8), Lemma 1 identifies weighted maximizers with top-\(k\) sets under arbitrary tie-breaking. The fPO equivalence on line 72 is exactly equation (2), combining [Theorem 4(i), p. 7](https://arxiv.org/pdf/2606.11160#page=7) with Lemma 1. Divide \(w\) by \(\sum_i w_i\) to match their normalization. Cite “Theorem 4(i), Lemma 1 and (2)” at line 28. [Proposition 3, p. 9](https://arxiv.org/pdf/2606.11160#page=9) supplies the fixed-weight extension cited on line 72.

## 2. Turn lemma and all-prefix efficiency

**CORRECT — PROVED, Lemma 2, lines 32–34.** Write \(D=C\setminus W\) and \(B=D\cap A_i\). The hypothesis \(B\ne\varnothing\) ensures both maxima exist. Increasing \(w_i\) by \(\delta\) adds exactly \(\delta\) to every approved score and zero to every other score. Hence the least nonnegative increase that brings a best member of \(B\) to the old outside maximum is

\[
\delta=\max_{d\in D}w(d)-\max_{b\in B}w(b)=\theta-\eta.
\]

At this increase every old winner still scores at least \(\theta\), every outsider scores at most \(\theta\), and any old maximizer in \(B\) scores exactly \(\theta\). Electing one such candidate gives the required support.

This covers \(W=\varnothing\), a single outsider, several tied maximizers, identical ballots, and candidates without supporters. If every outsider is approved by \(i\), or an approved outsider already ties for first, \(\delta=0\). If \(B\ne\varnothing\), positivity implies \(\theta\ge\eta\ge w_i>0\). If \(W=C\) or the ballot is exhausted, the hypothesis fails. There is no need to take a maximum of an empty set. A **strict** increase is unnecessary and can fail. For example, take ballots \(\{a,b\},\{x\}\), unit weights and \(W=\{x\}\). Raising the first weight strictly makes both \(a,b\) outrank \(x\). The weak inequality in line 32 is essential.

**CORRECT — PROVED, Theorem 3, lines 36–40.** Before step \(k\le m\), at least one outsider exists. With an exhausted ballot, taking an outside maximizer preserves support because all old winners already weakly outrank it. The other case is Lemma 2. Induction gives distinct candidates and a positive supporting vector for each prefix. Lemma 1 certifies that prefix permanently, even when subsequent turns change the vector. No single vector for the whole ranking is required.

With unit initialization, the next outside maximum is at most the preceding \(\theta\) in either branch, whenever another outsider exists. Every update is integral and \(w'_i\le w'(c)=\theta\le n\). Unchanged weights retain their bounds. If only unsupported candidates remain, the maximum is zero and every subsequent turn uses the exhausted branch. The bound concerns individual voter weights.

## 3. Round robin and the obstruction

**CORRECT — PROVED, Theorem 4 and strengthening, lines 44–48.** For any turn sequence let \(q_i(k)\) count voter \(i\)'s turns through \(k\). If \(d\in\bigcap_{i\in S}A_i\setminus W_k\), then \(d\) was available on every earlier turn of every member of \(S\). Thus

\[
\left|W_k\cap\bigcup_{i\in S}A_i\right|
\ge \sum_{i\in S}q_i(k).
\]

The candidates are distinct even when ballots overlap. If no common candidate remains, the elected intersection already supplies \(\ell\). At \(k=tn\), each \(q_i(k)=t\), and cohesiveness gives \(t|S|\ge\ell\). For \(k\ge tn\) each \(q_i(k)\ge t\), proving line 48. When \(m<n\), the positive-multiple guarantee is vacuous.

**CORRECT — PROVED, line 50, with the quantifiers made explicit.** On every profile, one ranking satisfies PO at every size and PJR simultaneously at *all* positive multiples of \(n\). Consequently, any set of sizes at which imposing JR or PJR is incompatible with prefix-PO must contain at least one nonmultiple. A particular ranking can fail at a multiple. The statement concerns impossibility over **all** rankings.

The cited profile has \(10(6\cdot4+2)+4=264\) voters. The proof of [BF, Theorem 1, pp. 5–8](https://arxiv.org/pdf/2612.35194#page=5) explicitly assumes JR at 22 and 264 and obtains a dominated prefix at some \(22<t\le264\). In particular, every prefix-PO ranking of this profile satisfying JR at 264 must fail JR at 22. This applies to every cyclic ranking constructed by Theorem 3 on that profile. The proof does not locate the Pareto domination itself at size 22.

A small direct example also verifies “can violate.” Use cyclic order \(1,2,3,4\) and ballots \(\{a\},\{b\},\{c\},\{c,d\}\). The first two turns necessarily elect \(a,b\). Voters 3 and 4 have quota one at \(k=2\), approve \(c\) in common and receive zero.

**Further consequence — PROVED, lines 46–50.** The same cyclic ranking also guarantees PJR at \(k\equiv 1,-1\pmod n\). For \(k=tn+r\), \(0\le r<n\), a group of size \(s\) has at least

\[
ts+\max(0,r+s-n)
\]

turns. For \(r=1\) the extra term equals \(\lfloor s/n\rfloor\), and for \(r=n-1\) it equals \(s-1=\lfloor(n-1)s/n\rfloor\) for \(1\le s\le n\). In both cases the total reaches \(\lfloor ks/n\rfloor\). Thus even the two adjacent residue classes can be included simultaneously. This sharpens the necessary condition on a conflicting set of sizes.

**CORRECT with an attribution clarification — line 50, final sentence.** A wPO committee can lack even nonzero nonnegative support. For three voters, give five candidates the supporter sets \(\{1\},\{2,3\},\{1,2\},\{1,3\},\{2,3\}\). Elect the first two. Everyone gets one, and two integral winners could strictly improve everyone only if both were unanimous. Assigning \(2/3\) to each of the last three gives everyone \(4/3\), excluding every nonzero nonnegative supporting vector. BF’s actual argument uses an upper bound on the weighted welfare loss below the gain required by an integral strict improvement for everyone. Their rule permits coverage steps outside the score order. I would describe that argument directly in place of “[BF] use this for JR.” [BF, Algorithm 1 and Proposition 2](https://arxiv.org/pdf/2612.35194#page=9)

## 4. At most three ballot types

**CORRECT — PROVED, Theorem 5, lines 54–64, 82.** The cited rule is the Balinski–Young quota method. For pre-turn counts \(s_a\), the next award respects upper quota exactly when \(s_a+1\le\lceil k\mu_a/n\rceil\), equivalently \(s_a<k\mu_a/n\). Among eligible types the rule maximizes \(\mu_a/(s_a+1)\). The recursive definition and Theorem 3 give one house-monotone sequence respecting both quotas, with ties allowed. [Balinski and Young, §5, pp. 714–715](https://people.math.wisc.edu/~jwrobbin/141dir/balinski-young.pdf#page=15)

An independent verification of the lower quota also settles the indexing and ties. Write \(q_a=\mu_a/n\). After \(h\) turns maintain, for every integer \(d\ge h\),

\[
D_h(d)=\sum_a\max(0,\lfloor d q_a\rfloor-s_a(h))\le d-h.
\]

This holds initially by summing the floors. At turn \(k=h+1\) there is an eligible type since the counts sum to \(k-1\). For any \(d\ge k\), only the tight case \(D_h(d)=d-k+1\) needs a decrease. If every type contributing a positive deficit were ineligible, their total deficit would be at most \((d-k)\sum_a q_a=d-k\), a contradiction. An eligible deficit type has priority \(q_a/(s_a+1)\ge1/d\). Every type without deficit has priority strictly below \(1/d\). Every maximizing choice therefore decreases the tight sum by one. This proves the invariant, and \(D_k(k)=0\) gives lower quota. Eligibility preserves upper quota by induction.

**CORRECT — PROVED, lines 60–62.** For at most three types, every nonempty proper subset is a singleton or the complement of one. The latter uses \(k-\lceil x\rceil=\lfloor k-x\rfloor\). A group \(S\) can contain only some holders of a type. The fixed representative can even lie outside \(S\), because its entire ballot agrees with that of a member of \(S\). An unelected common candidate therefore keeps every represented type in \(T\) active on all its turns. The count is at least \(\lfloor k\mu(T)/n\rfloor\ge\lfloor k|S|/n\rfloor\ge\ell\). The proof covers one and two types, repeated turns, and exhausted ballots.

**CORRECT — PROVED, line 66.** With four equal types, at \(k=2\) each count is at most one. The omitted pair has aggregate lower quota one and zero turns. The four-voter example above also realizes this failure under a permissible quota tie-breaking. This defeats the subset-count argument. It leaves the existence question for four types undecided.

## 5. Prior work and scope

**CORRECT as a limited literature report — lines 7, 11, 22, 70–72 and `README-row.md:1`.** BF explicitly pose the common-ranking question for prefix-PJR and prefix-wPO. Theorem 4 restricts the sizes where representation is required. Theorem 5 restricts the profiles and gives the stronger efficiency guarantee at every size. Neither supplies prefix-PJR on unrestricted profiles at all sizes. The BF impossibility for prefix-PO does not decide prefix-wPO. “Partial result” is accurate. [BF, p. 2 and Table 1](https://arxiv.org/pdf/2612.35194#page=2)

**GAP in the prior-work comparison — line 72, “The step in Lemma 2 is to change the weight of one voter during this process.”** The sentence is correct, but the comparison omits a close antecedent in a paper already listed as searched. [Peters, Vaish and Yadav, Appendix E.1, pp. 40–41](https://arxiv.org/pdf/2609.07554#page=40) raise the weights of all voters unrepresented by the current highest-score set until another candidate joins it. They also discuss letting voters choose approved candidates from the resulting set for \(k\ge n-1\). Related constructions appear in [Brandl et al., §4.4](https://pub.dss.in.tum.de/brandt-research/posshare.pdf#page=13) and [Suzuki and Vollen, Algorithm 1 and §4.1](https://j-vollen.github.io/files/max-flow-is-fair.pdf#page=11).

The specific distinction worth recording is that Lemma 2 starts with **any supported top-\(k\) committee**, permits a designated voter who already has winners, and retains all old winners while adding one approved outsider. BBFGO’s fixed-weight extension and the simultaneous weight increases above provide related ingredients. I did not locate an explicit statement of this full prescribed-turn lemma in the sources checked. Whether it appeared elsewhere remains undetermined. Add the Appendix E.1 comparison and retain the limited-search wording.

I checked the arXiv texts of BF, BBFGO, [2605.30490](https://arxiv.org/pdf/2605.30490) and [2609.07554](https://arxiv.org/pdf/2609.07554), the related rules linked above, and web searches combining prefix-PJR, prefix-wPO, approval ranking, fractional Pareto optimality, turns, round robin, picking sequences, and voter-weight increases on 2026-12-26 JST. I make no novelty claim.

## 6. Computational evidence

**CORRECT — COMPUTED, lines 74–76, `programs/check_turns.py:5–55`, `output/check_turns.txt:1–2`.** Running the supplied checker with Python 3.9.6 reproduced the frozen output byte for byte.

| Test | Range | Result |
|---|---|---|
| Cyclic turns | 2,000 profiles, \(2\le n\le5,\ n\le m\le9\) | 12,404 supported, PO prefixes. PJR passed all 3,280 multiples and failed at 3 of 9,124 other prefixes. |
| Quota turns | 1,500 profiles, 1–3 generated ballot types, multiplicities 1–4, \(2\le m\le8\) | All 7,485 prefixes passed support, PO, quota and PJR checks. |

The program enumerates integral competitors and checks support directly. Lemma 1 supplies the fractional conclusion. The explicit weight-range assertion at line 40 runs only in the cyclic loop. If line 76 is intended to say that both loops independently test the bound, add the same assertion at line 54. The quota priority uses floating-point division at line 51. In the tested range the denominators are at most eight, so distinct priorities differ by at least \(1/64\), well above rounding error.

**CORRECT — COMPUTED, independent check of lines 32–64.** I enumerated all 4,056 labeled profiles with \(1\le n\le3,\ 1\le m\le4\), allowing every nonempty ballot, repeated ballots and unapproved candidates. Starting from unit weights, I tried successive integer increases from zero through \(n\) and tested every eligible extension directly against all inside–outside score inequalities. I branched over every voter and every feasible candidate at the first successful increase, including fallback ties. Across 638,036 complete paths and 925,289 extension checks there was no failure of existence, support or the weight bound. All 9,435 cyclic multiple-of-\(n\) prefix visits passed PJR. A separate exact-rational quota run with first-type tie-breaking checked every possible approved choice or fallback, covering 34,736 profile-prefix committee sets. All passed PJR. These finite checks supplement the proofs.

**GAP in reproducibility — line 70, “all rankings decided exactly.”** The frozen checker constructs rankings and tests their prefixes. It does not reproduce the separate local search over 4–6 ballot types and 5–8 candidate types. The adjacent search code uses committee-count states and a reachability test, and `types2.cpp:17` skips instances exceeding 30,000 states. The frozen package lacks the search invocation, seeds and logs needed to reproduce the reported negative observations. I did not reproduce those observations. Either omit the anecdote or specify the sampled ranges, state cutoff, run parameters and counts of fully evaluated profiles. This affects the computational record only.
