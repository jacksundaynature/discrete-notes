# Referee report on AMR-2026-113 — PAV and the Droop quota in temporal voting

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-113](../papers/temporal-droop-pav/paper.md) without Section 5; its line numbers refer to that draft. The programs of the reviewer are not included. In this copy this note is added. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `9cda82dc186993ca1537e260fb1bf3c534a6ba21303c79ceb11139c71268bd20`.

**Review date:** 26 December 2026, JST. Line numbers refer to `paper.md`, SHA-256 `9e4f4d04c11e4aef9bec96589904c3616cdb7db0906296f07eb7cdfea7b3f449`. References to report 099 use `frozen-099v1`.

## Verdicts

| Item | Lines | Verdict | Evidence |
|---|---:|---|---|
| Droop level, Core and wCore | 15–19 | **CORRECT** | **PROVED** by comparison with the source and the strict quota inequality |
| Droop EJR+ as a literal quota substitution in PETW Definition 3.5 | 17, 20 | **WRONG** | **PROVED** by a three-voter counterexample. The draft follows the trigger used in PETW’s proof of Theorem 3.9 |
| Droop-FJR | 22 | **CORRECT** for nonempty groups | **PROVED** by comparison with PETW Definition A.6. Make the domain explicit |
| Proposition 1 | 28–34 | **CORRECT** | **PROVED** independently, including the cited maximality lemma. **COMPUTED** exact bounds and all 455 deviations |
| Proposition 2 | 38–53 | **CORRECT** under both EJR+ readings | **COMPUTED** all 32,768 outcomes. **PROVED** independently below, including uniqueness and the score gap |
| Proposition 3 | 59–69 | **CORRECT** | **PROVED**. Add the exact implementation and bit-complexity argument |
| Verification criterion and small elections | 75–77, 89–93 | **CORRECT** for line 20 | **PROVED** criterion. **COMPUTED** the minima for all 23 recorded final profiles |
| Prior results | 11, 24, 34, 55, 79, 83, 97–101 | **CORRECT** in substance, with citation and wording corrections below | Source check and independent deductions. **GAP** in independent coverage of the prior-work search |

The main revision is to distinguish the two EJR+ triggers. **All three propositions survive the correction.** I would also include the short maximality proof for Proposition 1 in the paper. The proof below for Proposition 2 would let the authors classify that result as proved by hand as well.

## 1. Definitions and source fidelity

I use PETW for Phillips, Elkind, Teh and Wąs, cited as `[PETW]` in the draft. The quotations below use the notation of [arXiv:2505.22513v1](https://arxiv.org/html/2505.22513v1), with mathematical typography normalized.

**Lines 15–17 — CORRECT.** The model permits empty approval sets and approval of multiple candidates in the same round. State \(n,\ell\ge1\), \(C\ne\varnothing\), \(H_0=0\), and take all voter groups to be nonempty. Use positive integer \(\sigma,\tau\) in line 20 and positive integer \(\sigma\) in line 59. For \(1\le s\le n\) and \(0\le t\le\ell\),

\[
D_n(s,t)=\left\lceil\frac{s(t+1)}n\right\rceil-1
        =\left\lfloor\frac{s(t+1)-1}{n}\right\rfloor .
\]

Thus \(D_n(s,t)\ge k\) exactly when \(s(t+1)>kn\). Equality at \(kn\) fails the test. Also \(0\le D_n(s,t)\le t\), and \(D_n(s,t)\ge\lfloor st/n\rfloor\) since \(st<s(t+1)\). PETW Definition A.3 gives the satisfaction guarantee “\(\mathrm{sat}_i(\mathbf o)\ge\lceil(t+1)\cdot|S|/n\rceil-1\)” for a group agreeing in at least \(t\) rounds. [PETW, §2 and Appendix A.2](https://arxiv.org/html/2505.22513v1#A1.SS2)

**Line 19 — CORRECT.** PETW Definition 6.1 says for Core, “for each \(S\subseteq N\) and each \(T\subseteq[\ell]\) there is \(R\subseteq T\)” of size \(\lfloor |T||S|/n\rfloor\), followed by “for each \(\mathbf o'_R\in C^R\) there is an \(i\in S\)” with \(\mathrm{sat}_i(\mathbf o)\ge\mathrm{sat}_i(\mathbf o'_R)\). For wCore it says “there is an \(R\subseteq[\ell]\) with \(|R|=\lfloor\ell\cdot|S|/n\rfloor\)” and uses the same comparison. Line 19 preserves the quantifiers and replaces the size as advertised. PETW defines these two notions at Hare. The Droop extensions are definitions in this report. [PETW, Definition 6.1](https://arxiv.org/html/2505.22513v1#S6)

**Line 22 — CORRECT with the nonempty-group convention.** PETW Definition A.6 specifies “\(|R|=\lceil(|T|+1)\cdot|S|/n\rceil-1\)” and requires “\(\mathrm{sat}_i(\mathbf o)\ge\min_{j\in S}\mathrm{sat}_j(\mathbf o'_R)\).” The order is \(\forall S\,\forall T\,\exists R\,\forall\mathbf o'_R\,\exists i\). Any choice on \(R\) extends to a full outcome. The equivalent extremum formula in A.6 explicitly ranges over \(C^R\). Write “for each nonempty \(S\subseteq N\) and each \(T\subseteq[\ell]\)” on line 22. For \(S=\varnothing\) the displayed level would be \(-1\) and the minimum undefined. [PETW, Appendix A.3](https://arxiv.org/html/2505.22513v1#A1.SS3)

**Lines 17 and 20 — WRONG as an attribution of the exact trigger to Definition 3.5.** The local support condition is faithful. PETW allows the approving voters to vary across rounds. Its displayed definition applies in every round with \(\bigcap_{i\in S}a_{i,r}\ne\varnothing\) and gives the alternatives

> “(i) \(\mathrm{sat}_i(\mathbf o)\ge\lfloor\tau\cdot\sigma/n\rfloor\) for some \(i\in S\), or (ii) \(o_r\in\bigcap_{i\in S}a_{i,r}\).”

Line 20 instead says “a candidate \(c\ne o_r\) is approved by all of \(S\).” This can happen when \(o_r\) is also unanimously approved. PETW’s proof of Theorem 3.9 itself uses “\(c\ne o_r\),” and the discussion immediately after the proof gives the stronger satisfaction guarantee. The distinction matters in the unrestricted approval model. [PETW, Definition 3.5 and Theorem 3.9](https://arxiv.org/html/2505.22513v1#S3)

**PROVED separation.** Take \(n=\ell=3\), candidates \(a,b\), and choose \(a\) throughout. In round 1 all three approve both candidates. In rounds 2 and 3 only \(b\) receives approvals, from \(\{1,2\}\) and \(\{2,3\}\), respectively. Everyone has utility 1. The full group has \((\sigma,\tau)=(2,3)\) and \(D_3(2,3)=2\). Line 20 fails at round 1. Under the printed definition, round 1 is excused. In the other rounds any triggering group has size at most two. No pair has support two in more than two rounds, and \(D_3(2,2)=D_3(1,3)=1\). Thus the literal Droop substitution passes. The same separation works at Hare.

**Repair.** Either name line 20 explicitly as the version using an unchosen unanimously approved candidate, citing the proof of Theorem 3.9, or require in addition that *some member of \(S\) disapproves \(o_r\)*. For the latter reading, add that check to line 75 and the accompanying programs. Proposition 2 and the count on line 53 hold both ways. Proposition 3 even dispenses with a trigger entirely.

## 2. Proposition 1 — CORRECT, PROVED

**Lines 28–30.** The original election has 75 voters. The extra voter makes 76. I checked the construction and maximality argument in report 099, Proposition 5, lines 117–127. The citation is valid. Line 30 restates the election but leaves the crucial global bound to the earlier report. The following proof can replace that dependency.

### Self-contained maximality argument for line 30

Let \(H_0=0\), and let \(d\ge1\) rounds change from \(*\). A choice with no approvals can be replaced by \(*\) with strict improvement. It therefore suffices to consider approved ten-sets in every changed round. The 60 outside voters lose

\[
L_d=60(H_{15}-H_{15-d}).
\]

The 15 members of \(S\) have total new utility \(15+9d\). With this total, the harmonic sum is largest when the utilities differ by at most one. Indeed, transferring a unit from \(a\) to \(b\) with \(a\ge b+2\) gains \(1/(b+1)-1/a>0\).

- **\(d=1\).** The owner of the changed round loses her sole approval and cannot approve the replacement. Ten voters gain \(1/2\) each. The net group gain is \(4=L_1\).
- **\(d=2\).** The balanced utilities are twelve 2s and three 3s. The gain is at most \(12/2+3(1/2+1/3)=17/2\). This bound alone is too loose. Use the additional constraint that each changed ten-set excludes its own round owner. Relative to the two single changes, every voter in the intersection of the ten-sets contributes a correction of \(-1/6\). Neither owner belongs to the intersection. Each owner approved by the other change contributes \(+1/2\). The intersection has size at least five. The outside voters contribute a further \(-60(1/14-1/15)=-2/7\). The net change is at most \(1-5/6-2/7=-5/42\).
- **\(d\ge3\).** For every integer \(x\ge0\), \(H_x\le H_2+(x-2)/3\). Thus the group gains at most \(15(H_2-1)+(15+9d-30)/3=5/2+3d\). The outsiders lose at least \(4d>5/2+3d\).

This proves maximality for 75 voters. With \(b\ge1\) extra all-star voters, every outcome with \(d>0\) loses a further \(b(H_{15}-H_{15-d})>0\). Hence the all-star outcome is unique. The original report’s \(d=2\) corrections and its concavity argument for \(d\ge3\) are both valid.

**Lines 32–34.** For \(n=76\), \(228<240<304\), so \(D_{76}(15,15)=3\), while \(\lfloor225/76\rfloor=2\). More generally, \(3n<240\le4n\) throughout \(76\le n\le79\). At \(n=80\) equality \(3n=240\) drops the level to 2. The range on line 34 is correct.

Fix **any** triple \(R\). Put its three round owners in separate parts and distribute the remaining 12 voters four to each part. In round \(r_j\), the complement of \(P_j\) is an approved ten-set because it excludes \(r_j\). Each group member gets exactly two approvals against her current one. Thus every permissible \(R\) admits a deviation improving every member, with minimum utility 2. This directly refutes wCore, Core with \(T=[15]\), and Droop-FJR. It also explains why a single fixed triple would have been insufficient.

### Independent exact check — COMPUTED

I wrote `verify.py` from the ballots. For each \(d=1,\ldots,15\), I relabelled the changed rounds \(0,\ldots,d-1\). I used a dynamic program over the 15 voters, keeping the best scaled harmonic sum for each total number of replacement approvals. A changed owner can receive \(0,\ldots,d-1\) such approvals and has baseline zero. Each other member can receive \(0,\ldots,d\) and has baseline one. I required total \(10d\). Dropping the other column constraints gives an upper bound valid for every possible incidence matrix.

The resulting lower bounds on the all-star score minus the competing score were as follows.

| Changed rounds | 60 outsiders | 61 outsiders |
|---:|---:|---:|
| 1 | \(0\) | \(1/15\) |
| 2 | \(5/42\) | \(9/35\) |
| 3 | \(255/182\) | \(2206/1365\) |
| 4–15 | all positive | all positive |

The program also constructed and checked all \(\binom{15}{3}=455\) deviations and evaluated both thresholds for \(75\le n\le80\). This is an exact bounding computation for maximality and an exhaustive check over the triples.

## 3. Proposition 2 — CORRECT, COMPUTED and PROVED

**Lines 38–49.** There are \(15+56+7+1=79\) voters. At the all-star outcome the utilities by class are \(1,14,1,15\). The supports of \(c\) in \(S\) are fourteen 10s and one 15. At round 14 all 15 support \(c\), and only voter 14 in \(S\) supports the winner. Both triggers apply. Since \(158<160\le237\), \(D_{79}(10,15)=2\). All members of \(S\) fall short.

**Lines 51–53 — COMPUTED.** I generated individual approval masks for both candidates in every round and counted the utility of every one of the 79 voters for every 15-bit outcome. Bit \(r\) selects \(c\) in round \(r\). I used integers \(360360H_j\), with \(360360=\operatorname{lcm}(1,\ldots,15)\).

| Quantity | Independent result |
|---|---:|
| Outcomes scored | 32,768 |
| Maximum scaled score | 74,740,725 |
| Maximizing masks | \(0\) alone |
| Maximum score | \(1660905/8008\) |
| Second distinct scaled score | 74,716,701 |
| Outcomes at that score | 15 |
| Exact gap | \(24024/360360=1/15\) |
| Droop EJR+ outcomes under line 20 | 2,941 |
| Droop EJR+ outcomes under printed PETW trigger | 2,941 |

The separate trigger checks used the maximal eligible group and, for the printed version, required a member outside the winner’s support. The identical totals are specific to this election.

### Independent hand proof of the gap

Let \(d\) count changes in rounds \(0,\ldots,13\), and \(b\in\{0,1\}\) indicate a change in round 14. Write \(G\) for the harmonic gain of \(S\). Its total utility becomes \(15+9d+14b\). The outside loss is

\[
L=56(H_{14}-H_{14-d})+7b+H_{15}-H_{15-d-b}.
\]

For a single ordinary change \(G=4\), and for the last round alone \(G=7\), since voter 14 approves both choices there. In either case \(L-G=1/15\).

For \(d+b\ge2\), the same harmonic upper bound as above gives

\[
G\le \frac52+3d+\frac{14b}{3},\qquad
L\ge4d+7b+\frac{d+b}{15}.
\]

These imply \(L-G>1/15\) whenever \(d\ge3\) or \(b=1,d\ge1\). For \(d=2,b=0\), the two ten-sets exclude their respective owners. The intersection and owner corrections from Proposition 1 give \(G\le8+1-5/6=49/6\). Meanwhile \(L=56(1/14+1/13)+1/15+1/14\), so again \(L-G>1/15\). This proves that precisely the 15 one-change outcomes are runners-up. Lines 7 and 51 can be updated if this proof is included.

## 4. Proposition 3 — CORRECT, PROVED

The condition on line 59 allows the agreeing voters and the candidate to change from round to round. It is stronger than requiring unanimous agreement by a fixed group in every round. It implies the Droop analogue of PETW’s weak EJR+ in Definition 3.10, with either trigger. [PETW, §3](https://arxiv.org/html/2505.22513v1#S3)

| Lines | Verdict | Check |
|---|---|---|
| 59 | **CORRECT** | Specify \(1\le\sigma\le |S|\), integral. The conclusion holds simultaneously for every eligible group and threshold. |
| 61, budget | **CORRECT** | Enumerate at most \(n\ell\) fractions. For \(n,\ell\ge1\), \(1/n\) is eligible. In particular \(nB<\ell+1\). |
| 61, purchases | **CORRECT** | Minimize \(\rho\) globally over all affordable pairs in unfilled rounds. For balances \(b_i\), solve \(\sum_{i\text{ supporting }c}\min(b_i,\rho)=1\). The left side is continuous and nondecreasing. A solution exists exactly when total support balance is at least 1. |
| 61, monotonicity | **CORRECT** | Balances only decrease and each purchase removes a round from consideration. At any fixed price every surviving pair can collect weakly less. Its minimum price cannot fall. |
| 63, initial bound | **CORRECT** | A violation has \(1\le k\le\ell\) and \(kn<\sigma(\ell+1)\). Thus \(k/\sigma\) was eligible when choosing \(B\). |
| 63, cheap purchases | **CORRECT** | They form a prefix. Every payment is for an approved selection. Final utility at most \(k-1\) bounds the number of payments even after arbitrary completion. Each member retains at least \(B-(k-1)/\sigma\ge1/\sigma\) after the prefix. |
| 63, all rounds bought | **CORRECT** | Any remaining round has at least \(\sigma\) such supporters of one candidate. At price \(1/\sigma\) they can cover the cost. This contradicts either termination or a next minimum price above \(1/\sigma\). |
| 65–69 | **CORRECT** | The total paid is exactly \(\ell\). It is at most \(s(k-1)/\sigma+(n-s)B\le nB-s/\sigma\le nB-1<\ell\). |
| 71 | **CORRECT** as a statement about this proof | With only \(\tau\) guaranteed rounds the prefix argument forces at least \(\tau\) purchases. The contradiction would need \(nB-1<\tau\) as well as \(B\ge k/\sigma\). |

**Polynomial time, line 61.** Add an implementation sentence. Sort each pair’s supporter balances and successively remove balances below the current equal split of the remaining cost. With \(m\) remaining supporters the price is \((1-\sum_{\rm capped}b_i)/m\). If the balances have common denominator \(D\), the updated balances have common denominator dividing \(Dm\). Initially \(D\le n\), and at most \(\ell\) purchases give \(D\le n^{\ell+1}\). Thus both the bit lengths and the number of operations are polynomial. Arbitrary tie-breaking works.

## 5. Prior work and program claims

**Lines 11 and 24 — CORRECT with more precise citations.**

- PETW Theorem 3.9 gives Hare EJR+ for temporal \(\varepsilon\)-lsPAV with \(\varepsilon<1/\ell^2\). Every global maximum qualifies. The authors also explicitly say that the rule “always produces an outcome that satisfies condition (i) in Definition 3.5.” This supports the abstract even for the stronger trigger in line 20. The Hare Core assertion relies on report 099, Theorem 1, lines 25–32 and 53–73, which chooses a PAV maximizer minimizing the least satisfaction. Cite that report directly in the abstract or immediately following it. [PETW, Theorem 3.9 and following paragraph](https://arxiv.org/html/2505.22513v1#S3)
- Temporal PAV satisfying Droop-EJR is a known consequence of the cited work. Encode candidate-round pairs with capacity one per round, a partition matroid. MPS Theorem 7 says “PAV satisfies EJR for all elections with matroid constraints.” MPS Definition 4 tests subsets of the chosen outcome and hence implies their Definition 2 guarantee for groups passing the test against all feasible sets. PETW Proposition A.4 gives BEJR \(\Rightarrow\) Droop-EJR unconditionally. The restriction on universal approvals concerns the converse. The remark immediately before MPS Theorem 7 does refer to polynomial-time local search. [MPS, §§3–4](https://arxiv.org/html/2307.06077v2) · [PETW, Proposition A.4](https://arxiv.org/html/2505.22513v1#A1.SS2)
- MPS Theorem 11 guarantees base FJR for monotone utilities. PETW Proposition A.7 transfers it to Droop-FJR. A partial feasible selection can be completed because approvals are monotone. If a group agrees in \(t\) rounds, take those rounds as \(T\). On any eligible \(R\), common approved choices give everyone \(D_n(|S|,t)\). Thus Droop-FJR implies Droop-EJR directly. [MPS, §6](https://arxiv.org/html/2307.06077v2#S6) · [PETW, Appendix A.3](https://arxiv.org/html/2505.22513v1#A1.SS3)
- **Line 99 — WRONG bibliographic entry.** Replace the authors and title with **T. Masařík, G. Pierczyński and P. Skowron, *A Generalised Theory of Proportionality in Collective Decision Making***. The arXiv identifier and version are correct. [MPS v2 title page](https://arxiv.org/abs/2307.06077v2)

**Lines 24 and 55 — CORRECT.** Casey and Elkind’s Definition 12 uses \(|S|>\lambda n/(k+1)\) and a common candidate outside the committee. Theorem 1 proves that a violating committee admits a swap gaining at least \(1/k^2\). Hence every global maximum satisfies committee Droop-EJR+. Corollary 1 explicitly says “PAV satisfies Droop-EJR+, but does not satisfy FPJR” and infers failure of Droop-FJR. The remark at the start of §3.3 also confirms the PAV claim. For precision, replace “removes one of the \(k+1\) members” with “swaps the new candidate for a suitable incumbent outside the group’s common approvals.” The proof averages over \(W\setminus A_S\). Temporal feasibility fixes which incumbent can leave. [Casey and Elkind, §§3.1–3.3](https://arxiv.org/pdf/2508.00811)

**Line 79 — CORRECT.** Becker, Greger and Peters define the strict Droop blocking inequality in §8 and prove existence of a Droop core+ committee in Theorem 8.1, which gives ordinary Droop core existence. Their committee swap argument permits removing an incumbent from another position. The restriction on temporal swaps is real. [BGP, §§4 and 8](https://arxiv.org/pdf/2609.11912v2)

**Lines 75–77 and 89–93 — CORRECT with two conventions.** Take \(1\le k,\tau\le\ell\) and define the maximum over no eligible challenges to be zero. For each unchosen candidate and round, enlarge a violating group to all its supporters with \(u_i<k\). Each round’s maximum support can only increase. Sorting gives a witness exactly when \(h_\tau(\tau+1)>kn\). Conversely such an inequality gives the required cohesive group and level. For the printed PETW trigger, also test that some voter in the enlarged group disapproves the chosen candidate. The search programs restrict to \(\tau\ge k\), which is valid for testing violation because \(D_n(h_\tau,\tau)\le\tau\). That restriction can change the numeric score below 1, so define the search objective with the same restriction.

**COMPUTED.** I independently rescored all outcomes of each of the 14 unweighted and nine weighted final profiles in the two output files using exact rational arithmetic and the programs’ \(\tau\ge k\) convention. All 23 minima matched the printed six-decimal values. Both maxima were 1. The weighted rows use up to ten voter **types**, with \(n\) equal to the sum of their weights. This checks the saved profiles. I did not rerun the time-limited hill climbs. The source listing in lines 89–93 correctly describes the scope of the two main checks.

## 6. Prior-work search and limits

**Search window:** 26 December 2026, 12:10:46–12:18:13 JST. **GAP in coverage.** I could verify the positive source claims above. I could only partially reproduce the negative search in line 83.

- **DataCite, Zenodo and figshare.** I attempted direct DataCite queries pairing “temporal voting” or “perpetual voting” with Droop, and a query for “Droop EJR+”. The web tool could not retrieve the API results, and the shell could not resolve `api.datacite.org`. Direct repository search pages were also inaccessible. I searched indexed pages on DataCite Commons, Zenodo and figshare for these phrases, “Droop core”, “Droop-FJR”, “Droop-EJR+”, and the PETW title. I found no matching treatment of the report’s temporal Droop Core or EJR+ questions in those indexed results. Direct registry coverage remains unverified.
- **GitHub.** I searched issues, pull requests and commit messages across [trureturing](https://github.com/the-omega-institute/trureturing), [open-math-agents](https://github.com/lefttosolve2/open-math-agents) and [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop) for temporal or perpetual voting, temporal elections, Droop, EJR, proportional approval voting and the source identifiers. I found no relevant issue, PR or commit. GitHub rate-limited the default-branch code queries with HTTP 429. I also searched the local `open-math-agents` `upstream/main` snapshot at `382e5f7d5de` for temporal and perpetual voting, Droop quota, Droop EJR and the PETW identifier, with no match.
- **Other indexed literature.** I searched arXiv and the web for temporal voting with Droop-EJR, Droop-EJR+, Droop-FJR, Droop Core, PAV and equal shares, and checked the OEIS index for temporal voting with PAV and Droop. Teh’s Proposition 5.4 addresses a Hare-scale agreement condition. The AFTD item on temporal Droop-FJR concerns the converse of PETW Proposition A.7. Neither supplies the statements of Propositions 1–3. [Teh, §5](https://arxiv.org/pdf/2609.35826) · [AFTD, temporal Droop-FJR and BFJR](https://rainwangphy.github.io/aftd-platform/d/temporal_droop_fjr_not_imp_bfjr/)

## 7. Reproduction

The independent scratch programs are `verify.py` and `sample.py` in the assigned review folder. Run each separately with Python 3 using `python3 -B verify.py` and `python3 -B sample.py`. The first checks both elections, including the maximality bound omitted from the draft’s programs. The second checks the saved search profiles. Both completed successfully. No claim of novelty follows from this review.
