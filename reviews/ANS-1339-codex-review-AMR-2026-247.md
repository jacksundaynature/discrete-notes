# Independent referee report — A sharp greedy bound for Network-PD on ultrametric tree-child networks, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-247](../papers/greedy-ultrametric-diversity/paper.md) in a separate session of the same kind of system as the author. The reviewer verified the bound and found an incorrect description of side exits. A further separate OpenAI Codex session checked the corrected first-exit rule, competing gains and three-column example. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `3b998b22f8f5a2c02e6db0b497d69db356580d8ced1259ed4270c60f8375ae06`.

CORRECT

**PROVED — CORRECT overall.** The largest uniform approximation factor for maximum-marginal greedy over all positive cardinality budgets is \(1-1/e\). The construction works for every \(n\ge3\), with budget \(n+3\). After the height perturbation and scaling, every greedy tie rule still returns \(G\), and \(O\) remains the unique optimum. The proof covers all available side exits. I found one wording issue in the introductory description, detailed below.

**COMPUTED — CORRECT.** I reproduced both saved outputs and independently checked all greedy branches for \(3\le n\le8\) in both length models. I exhaustively compared two exact scoring methods on all 16,384 subsets for \(n=3\) and all 170,544 full-budget sets for \(n=4\). In both cases I also verified uniqueness of the optimum before and after perturbation.

**OPEN — Scope of this result.** The limiting construction uses growing budgets and unequal inheritance pairs. It does not determine the sharp guarantee separately for every fixed budget or for the class with all inheritance pairs equal.

Line references below refer to `paper.md` unless a program is named.

## 1. Source question and theorem — CORRECT, PROVED

Lines 9–11, 17–19 and 146 match the source. Schestag and Weller’s final question concerns improving the submodular greedy guarantee under ultrametricity, including on tree-child networks. Section 3 restricts the candidates of its level-one algorithm to leaves with at most one reticulation ancestor in the residual instance and uses an exit-based preference order. The manuscript explicitly specifies maximum marginal gain over all unused leaves. This is the greedy rule to which the general submodular guarantee applies. The distinction matters because the level-one algorithm uses structural properties specific to its domain. [Source §2](https://arxiv.org/html/2612.04446v1#S2), [§3](https://arxiv.org/html/2612.04446v1#S3), [§5](https://arxiv.org/html/2612.04446v1#S5)

The binary degrees, tree-child requirement, rational weights and proportions, height convention, and arc survival recurrence agree with §2. In particular, the source combines outgoing survivals by a product of failures even when descendants reconverge. The incoming proportions in the construction sum to one, which also satisfies the source’s subprobability condition. Monotonicity makes the maximum over sets of size at most \(k\) equal to the maximum over sets of size exactly \(k\) for \(k\le |X|\).

The theorem’s quantifiers are justified. A lower bound for every run and a sequence on which **every** run has ratio tending to that bound exclude any larger uniform guarantee, even if a tie rule knows the budget and the whole instance.

## 2. General bound — CORRECT, PROVED

Lines 21–28. For each arc, unfold every occurrence of a descendant independently. In the resulting finite tree of copies, retain each arc into a reticulation independently with its specified probability and retain all other arcs. Let \(D\) be the random set of reachable leaf labels from the starting arc, including the requirement that this arc survive. At a leaf the probability of hitting \(P\) is its selection indicator. At a reticulation it is the incoming probability times the outgoing survival. At a fork the independent descendant copies give the product-of-failures rule. Induction therefore gives the source survival as \(\Pr(D\cap P\ne\varnothing)\).

For each realization, the gain of adding \(x\) is one exactly when \(x\in D\) and \(P\cap D=\varnothing\). This gain can only decrease as \(P\) grows. Expectations and nonnegative weighted sums give monotonicity, diminishing returns and \(f(\varnothing)=0\). The same proof works with arbitrary allowed degrees.

For an optimum \(O\) and greedy prefix \(P_i\), monotonicity and successive addition of \(O\setminus P_i\) give
\[
f(O)-f(P_i)
\le \sum_{x\in O\setminus P_i}\bigl(f(P_i\cup\{x\})-f(P_i)\bigr)
\le k\bigl(f(P_{i+1})-f(P_i)\bigr).
\]
Iterating yields \(f(P_k)\ge[1-(1-1/k)^k]f(O)\ge(1-1/e)f(O)\). This also covers \(k=1\) and zero optimum, since the inequality requires no division.

## 3. Network construction — CORRECT, PROVED

Lines 32–46. Write
\[
h=1/n,\quad q=1-h,\quad r=1/(2n+1),\quad
p=(1/2-r)/(n-1),\quad b=1-p,\quad m=1-1/(2n).
\]
Then
\[
\frac1{2n}-r=\frac r{2n},\qquad
p-\frac1{2n}=\frac{r}{2n(n-1)}.
\]
All listed pairs have positive entries summing to one, including the final special pair \((1-2r,2r)\).

The spine can be ordered \(x_1,Y_1,\ldots,x_n,Y_n\), followed by all column reticulations, the column paths in their listed order, and each row’s merges interleaved with their forks. Place \(U\) immediately after the root, \(Z\) after the last special fork, and the leaves last. Every arc goes forward. In particular, the two parents of \(c_j\) are distinct even though one is a child of the other. These shortcuts are allowed by the source. Each row merge uses a new column and a distinct previous parent. The parents of \(Z\) are also distinct.

The root has two tree children. Every spine and column fork continues to a tree vertex or leaf, \(U\) has \(A\), and every row fork has a leaf child. Each reticulation has one tree or leaf child. Each nonroot fork has one parent, each reticulation has two, and each leaf has one. The ordinary rows supply \(n(n-1)\) leaves, the special row supplies \(n-1\) side leaves and \(S\), and the remaining leaves are \(A,B,C_1,\ldots,C_n\). The total is \(n^2+n+2\).

Heights decrease weakly, including the transition from \(v_{n,n}\) to \(v_{n,0}\) and the arc from \(U\) to \(Z\). Every directed root-to-leaf path telescopes to length two. The smallest case \(n=3\) has a fork at merge two in every row and a separate final special fork, so the construction needs no exceptional interpretation there.

## 4. Score identity and row bounds — CORRECT, PROVED

Lines 50–70. For a fixed input \(j\), only exits at indices \(i\ge j\) are accessible. A selected side leaf makes the survival at its fork one regardless of downstream selections. Thus the first such exit determines the signal. For \(j\ge2\) the factor at entry is \(1/j\), followed by \(\prod_{\ell=j+1}^{i}(\ell-1)/\ell=j/i\). For \(j=1\) the product starts at merge two and equals \(1/i\). Hence an ordinary exit at \(i\) supplies \(1/i\) to each eligible input.

At the final special merge the first \(n-1\) inputs receive \((1-2r)/(n-1)=2p\) and the last receives \(2r\). With \(S\) alone the fork below this merge receives \(1/2\) from \(Z\), halving those inputs. Selecting \(L_{0,n}\) as well sets the fork survival to one. Earlier selected exits override these values only for inputs that can reach them. This handles several selected exits on the same row.

With the manuscript’s indicators and row inputs, the column path recurrence gives
\[
1-u_j=(1-X_j)(1-y_j)\prod_{t=1}^n(1-w_{jt}).
\]
The root-to-spine arc combines two occurrences of \(u_j/2\) per column and the indicator \(d\) for \(B\). The two positive contributions from \(U\) are \(2a+s\). Each stem has length \(q\), and each ordinary selected exit has its own length \(h\). In the first \(n-1\) columns the bottom arcs to the column leaf and special row contribute separately. In the last column the shared length contributes \(h(X_n+y_n-X_ny_n)\). Therefore
\[
\begin{aligned}
F&=T+\sum_j X_j+\sum_j y_j-X_ny_n,\\
f&=2a+s+d+1-(1-d)\prod_j(1-u_j/2)^2
   +q\sum_j u_j+hF .
\end{aligned}
\]

For the row mass bound, propagate signals backward. A merge splits its output into parts with the same total. A fork passes \(x+y-xy\le x+y\). Thus total input is at most the number of selected exits, with \(S\) counted as \(1/2\) on the special row. Each input is at most \(1/2\), since \(i\ge2\), \(2p=(1-2r)/(n-1)\le1/2\), and \(2r\le2/7\). The bound applies to individual row inputs, including when several exits are selected.

## 5. Greedy comparisons and ties — CORRECT, PROVED

Lines 74–103. The singleton scores of \(A,B\) are two and their pair scores four. For every other singleton, \(v=\sum_j u_j=F\) is one except for \(S\), where it is \(1/2\). The spine’s top contribution is at most
\[
\sum_j\bigl(1-(1-u_j/2)^2\bigr)
=v-\tfrac14\sum_j u_j^2\le v-\frac{v^2}{4n}.
\]
Thus the score is at most \(s+2v-v^2/(4n)\le2-1/(16n)\). By diminishing returns the remaining member of \(\{A,B\}\) wins the second step. With both selected, the top is saturated, so \(S\) gains \(3/2\) and every other available leaf gains one.

After \(A,B,S\) and \(t<n\) distinct full ordinary rows, the uncovered fractions are \(bq^t\) on columns \(j<n\) and \((1-r)q^t\) on column \(n\). Their mean is \(mq^t\). A fresh full row gains
\[
D_t=h+q^{t+1}m,\qquad E_t=h+q^{t+1}b.
\]

All remaining alternatives are covered by the following comparisons.

| Candidate | Marginal gain and bound |
|---|---|
| \(C_j,\ j<n\), or an unused ordinary row’s prefix \(i<n\) | \(E_t\), since the unit of new stem input falls entirely on early columns |
| A used ordinary row’s prefix \(i<n\) | \(h+qbq^{t-1}(1-i/n)\le E_t\), since \(t\ge1\) here and \(1-i/n\le q\) |
| \(L_{0,i},\ i<n\) | \((h+q^{t+1})(1-ip)\le E_t\), since \(1-ip\le b\le1\) |
| \(L_{0,n}\) | \((h+q^{t+1})/2\), since it doubles the special signals |
| \(C_n\) | \((1-r)(h+q^{t+1})\), since the shared bottom segment already has survival \(r\) |

For the used row, the old input on each affected column is \(1/n\), and the other \(t-1\) full rows supply the factor \(q^{t-1}\). For the special prefixes the bottom change uses \(X_n=0\) throughout these comparisons.

Direct subtraction gives
\[
D_t-E_t=\frac{rq^t}{2n^2},\qquad
D_t-(1-r)(h+q^{t+1})=\frac rn(1-q^{t+1}/2).
\]
Both are positive even at \(t=n-1\). The final special prefix loses by \(h/2+q^{t+1}(m-1/2)>h/2\). Hence precisely the unused full ordinary rows maximize at every remaining step. There are \(2n!\) unperturbed orders and one terminal set \(G\). Substituting \(F=n+1/2\) and \(\sum_j u_j=n(1-mq^n)\) gives
\[
f(G)=6+h/2+(n-1)(1-mq^n).
\]

## 6. Exact optimum — CORRECT, PROVED

Lines 107–121. With \(O=\{A,B,S,C_1,\ldots,C_n\}\), all stems are covered and the shared bottom segment removes \(r\) from the otherwise additive bracket. This gives \(f(O)=5+n+h(1/2-r)\).

If a full-budget competitor omits \(d_0\ge1\) of \(A,B,S\), the top unit contributes at most one, and the private contributions \(2a+d+s\) lose at least \(d_0\). There are \(n+d_0\) selected leaves outside these three, so the row bound gives \(F\le n+d_0+1/2\). Even with every stem saturated the deficit is at least \(qd_0-hr\).

Otherwise the nonempty set \(J\) of missing columns has exactly \(|J|\) replacements among row exits other than \(S\). Consequently \(F\le n+1/2\) and
\[
\sum_{j\in J}\sum_{t=1}^n w_{jt}\le |J|.
\]
Some missing \(j\) has ordinary input sum at most one. On \([0,1/2]\), concavity puts \(\log(1-x)\) above the chord \(-x\log4\). Thus
\[
1-u_j=(1-y_j)\prod_t(1-w_{jt})
\ge \tfrac12\,4^{-\sum_t w_{jt}}\ge\tfrac18 .
\]
The possible bottom improvement is at most \(hr\). Both cases therefore give a deficit of at least
\[
q/8-hr\ge1/12-1/21=1/28 .
\]
Since \(|X|>n+3\), every smaller set has at least two distinct full-budget extensions. At least one differs from \(O\), so monotonicity proves strict inferiority for the smaller set as well.

## 7. Positive integer lengths and limit — CORRECT, PROVED

Lines 125–131. The source’s appendix also separates heights by adding a strictly decreasing integral offset after scaling. The manuscript supplies the extra estimates needed for greedy choices. [Source Appendix A.7](https://arxiv.org/html/2612.04446v1#A7)

For vertex count \(N\), arc count \(M\) and \(K=1000n^3MN\), assign an internal vertex of topological index \(i\) the increment \((N-i)/K\) and leaves zero. Every arc gets a strictly positive increment at most \(N/K\). Its survival is independent of length and lies in \([0,1]\). Every score change belongs to \([0,MN/K]\), so the change of a difference is bounded in absolute value by \(MN/K\). This applies to competing extensions of a common prefix because their common old score cancels.

For \(t<n\), \(q^t\ge(1+1/(n-1))^{-(n-1)}>1/3\). The smaller of the two displayed advantage bounds in §5 is at least \(r/(6n^2)>1/(18n^3)\). The other necessary margins are at least \(h/2\), \(1/(16n)\), and \(1/28\) for the final special prefix, initial outsiders, and optimum competitors respectively. Each exceeds \(1/(1000n^3)\). Induction keeps every greedy prefix within the proved family even if ties split. The optimum stays unique. Since original heights are multiples of \(1/n\) and \(n\mid K\), scaling gives positive integer lengths.

Dividing the pre-scaling scores by \(n\), the perturbation contributes at most \(1/(1000n^4)\). The formulas in §§5–6 give limits \(1-e^{-1}\) and \(1\), respectively. Common scaling cancels, establishing the claimed sharp uniform factor.

## 8. Programs and finite claims — CORRECT, COMPUTED

Lines 133–142, `programs/network.py` lines 9–80, 82–169 and 172–214, and `programs/columns.py` lines 15–96. The graph operations use exact numerators and the product of child denominators at a fork. The common scale absorbs the length denominator. The greedy loops retain every maximizing extension, adding multiplicities for coincident sets. The full-budget loop compares every other set strictly against \(O\) in both models. The direct program scans exits separately for each input, including the case where a selected early side leaf overrides \(S\) for only some columns.

I verified the release manifest and ran `run_checks.sh` on a working copy. Both output comparisons passed. I also wrote and ran `audit.py` independently. It computes the graph score by collecting coefficients of vertex heights. A reticulation contributes zero because the incoming proportions sum to one. A nonroot fork with outgoing signals \(x,y\) contributes its height times \(x+y-(x+y-xy)=xy\). The root contributes its height times \(x+y\), and leaves have height zero. This gives an independent way to evaluate both length models without summing weighted arc scores in the supplied evaluator. I compared the original scores with a separate rational first-exit implementation.

| \(n\) | Leaves | Original greedy orders | Perturbed greedy orders | Original \(f(G)\) | Original \(f(O)\) |
|---:|---:|---:|---:|---:|---:|
| 3 | 14 | 12 | 2 | \(1243/162\) | \(341/42\) |
| 4 | 22 | 48 | 2 | \(16987/2048\) | \(655/72\) |
| 5 | 32 | 240 | 2 | \(278761/31250\) | \(1109/110\) |
| 6 | 44 | 1,440 | 2 | \(5345873/559872\) | \(1727/156\) |
| 7 | 58 | 10,080 | 2 | \(117343759/11529602\) | \(2533/210\) |
| 8 | 74 | 80,640 | 2 | \(2901134039/268435456\) | \(3551/272\) |

For the perturbed counts I used the insertion order of `network.py` lines 25–55. All terminal sets were \(G\). The last perturbed count extends the reported graph range by one.

The minimum full-budget deficits against \(O\), in units before common scaling, were as follows.

| \(n\) | Sets compared by both scoring methods | Full-budget sets | Original minimum deficit | Perturbed minimum deficit |
|---:|---:|---:|---:|---:|
| 3 | 16,384 | 3,003 | \(23/84\) | \(32322669/118048000\) |
| 4 | 170,544 | 170,544 | \(47/144\) | \(2246976041/6884352000\) |

All four deficits exceed \(1/28\). The finite computations support the stated ranges. The proof for arbitrary \(n\) is independent of them.

## What failed

**PROVED — WRONG under a literal reading of the overview, line 13.** The phrase “Each ordinary row leaf covers a fraction \(1/n\) of every stem still uncovered” needs a qualification. Line 50 includes prefixes among leaves on ordinary rows. At \(n=3\), starting from the empty set, \(L_{1,2}\) gives stem survivals \((1/2,1/2,0)\). Indeed its fork has survival one, the two incoming proportions are \(1/2\), and the third input enters downstream. Even \(R_1\) added after \(L_{1,2}\) leaves the first two stem survivals at \(1/2\), since the selected exit already fixes that fork at one. A precise replacement is “A full ordinary row leaf \(R_t\) from a previously unused row covers \(1/n\) of the remaining uncovered fraction of each stem.” The last sentence of line 13 can likewise specify “every fresh full ordinary row after \(A,B,S\).” Lines 56 and 83–88 already use the correct cases. This wording issue does not affect the theorem.

**PROVED and COMPUTED — CORRECT negative controls, lines 137–142.** The following failed alternatives reproduce the intended checks.

- At \(n=4\), set the lower height to zero while retaining \(r=1/9\). After \(A,B,S\), a full row gains the mean uncovered fraction \(7/8\), whereas \(C_4\) gains \(1-r=8/9\). Thus removing the shared positive length reverses this comparison.
- At \(n=4\), keep \(h=1/4\) and put \(p=r=1/8\). Every stem has uncovered fraction \(7/8\). Both \(R_1\) and \(L_{1,2}\) distribute total input one over these identical fractions and gain \(1/4+(3/4)(7/8)=29/32\).
- At \(n=3\), \(p=5/28\), \(r=1/7\). For \(\{A,B,S,C_2,C_3,R_1\}\), \(T=1\), two columns are selected and \(X_3y_3=r\). Hence \(F=1+2+2p+r-r=47/14>3\). The first stem remains uncovered by \((1-p)(1-1/3)=23/42\). The stem-loss argument in §6 handles this example.

## What I did not check

- **OPEN — Source access.** I read the primary source in HTML, including the definitions, candidate restriction, final question and height perturbation. The PDF was inaccessible through the web tool, so I could not independently confirm the page-13 pagination. I checked the bounded-scanwidth abstract and selected passages of the budgeted paper. The direct Zenodo DOI was inaccessible. [Graph theory archive](https://research.luminaryoddities.org/list/math/graph-theory), [Budgeted Phylogenetic Network Diversity Revisited](https://arxiv.org/html/2612.25691v1)
- **OPEN — Audit limits.** I did not audit the source’s level-one correctness or hardness proofs, repeat the historical search log at line 150, or formally verify the manuscript. I read the relevant portions of the project handover rather than its entire historical record.
- **OPEN — Computation limits.** I did not exhaustively optimize for \(n\ge5\), compare all subset scores at \(n=4\) outside the full budget, or enumerate other topological orders for the perturbation. The claim of exactly two perturbed orders is specific to the tested order and range. The proof of the common final set works for every topological order.
