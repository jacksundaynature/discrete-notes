# ANS-920: AMR-2026-131, Lean fidelity review

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the file `CoverTime.lean` of [AMR-2026-131](../papers/cover-time-equal-after-edge/lean/README.md), which is published unchanged, and about the first README of the Lean folder. Afterwards the second file `CoverTimeFamily.lean` was added, with a proof of Theorem 1, and the README was rewritten; so the remarks below that Theorem 1 is not formalized are out of date. Line numbers of the paper refer to its first text, which was not published. The title was changed to the form used here; nothing else was changed. SHA-256 of the original report: `0b6b2971f9dd90b8062194669a73fd5fd5d7293dfdf48892ce648fe2a75d6021`.

**Verdict: ADEQUATE.** Both refutations address Si’s conjectures as stated. The same connected 15-vertex path and genuine nonedge \(\{6,8\}\) witness both failures. From vertex \(7\), the expected cover time is \(245\) in both graphs. Each graph also has maximum expected cover time \(245\). The README needs a review-status update and a link correction in the frozen folder.

I checked the frozen `CoverTime.lean` by reading it, without running Lean. Its SHA-256 is `e7b645a0daba76a23dba9d5e26cc59560c3a8be54e76fee0a6c0c5d1c0842f33`. Both entries in `SHA256SUMS` matched. Below, **L** refers to `CoverTime.lean`, **R** to its `README.md`, and **P** to the frozen report’s `paper.md`.

## 1. Source and definitions

The arXiv submission history lists **v1** as the latest version. I checked the conjectures against the versioned HTML and the source TeX. The source calls the process “simple random walk” and defines the stopping time as follows. [Si, arXiv version history](https://arxiv.org/abs/2608.27474) · [Abstract and §1](https://arxiv.org/html/2608.27474v1#S1)

> The cover time of a finite graph is the first time at which a random walk has visited every vertex.

For the fixed start, §1, equation (1.1), gives \(t_{\rm cov}(G,s)=\mathbb E_s\tau_{\rm cov}\). Section 2.1 defines \(T_S=\inf\{t\ge0:X_t\in S\}\) and identifies the event of incomplete coverage at \(t\) with \(\bigcup_{x\ne s}\{T_x>t\}\). Section 6 takes \(C=\max_x t_{\rm cov}(G,x)\). Equation (6.4) averages uniformly over neighbours and sets the remaining time to zero once the visited set is \(V\). These conventions settle the time origin, stopping rule, transition probabilities and order of maximization. [§1, (1.1)](https://arxiv.org/html/2608.27474v1#S1) · [§2.1, proof of Lemma 2.1](https://arxiv.org/html/2608.27474v1#S2.SS1) · [§6, (6.1)–(6.4)](https://arxiv.org/html/2608.27474v1#S6)

| Declaration | Lines | Verdict | Reason |
|---|---:|---|---|
| `nbrs`, `nbrs_nonempty` | L30–39 | **DIFFERENT (harmless)** | The filtered finset contains exactly the adjacent vertices when any exist. Otherwise it is \(\{x\}\). This extends the walk to isolated vertices. Every vertex in a connected graph of order at least two has a neighbour. |
| `stepP` | L41–42 | **ADEQUATE** | The uniform PMF gives mass \(1/\deg(x)\) to each neighbour and zero elsewhere on the source domain. L221–226 use both cases explicitly. |
| `kern`, `IsMarkovKernel` instance | L46–52 | **ADEQUATE** | The input contains coordinates \(0,\ldots,n\). The kernel reads coordinate \(n\) and returns the probability measure for the next step. |
| `srw` | L54–56 | **ADEQUATE** | `Kernel.traj` starts with the prescribed history through time zero. That history has just one coordinate, \(s\). The first random transition produces \(X_1\). |
| `coverTime` | L58–59 | **ADEQUATE** | The infimum runs over \(n\) for which every vertex occurs at some \(k\le n\). It counts \(X_0\), includes \(X_n\), and imposes no return condition. The empty infimum is \(+\infty\). |
| `tcov` | L61–62 | **ADEQUATE** | The nonnegative integral takes the expectation under the path law from \(s\). Measurability follows from the countable sum of measurable history indicators at L145–177, 192 and 276–279. |
| `IsSRW` | L64–71 | **ADEQUATE** | Requires a probability measure, measurable coordinates, \(X_0=s\) almost surely, and the correct joint probability for every finite history and next vertex. The last coordinate is `Fin.last n`, including when \(n=0\). |
| `isSRW_srw` | L89–125 | **ADEQUATE** | Establishes all four fields for the coordinate process under `srw`, including the initial law and the one-step cylinder identity. Thus the process hypotheses are inhabited for every start. |

**Proved.** For a history \(q=(q_0,\ldots,q_n)\), the step field gives
\[
P(X_0=q_0,\ldots,X_n=q_n,X_{n+1}=y)
=P(X_0=q_0,\ldots,X_n=q_n)\,p(q_n,y).
\]
Together with the initial law, induction gives the probability of each history as \(\mathbf1_{\{q_0=s\}}\prod_{i<n}p(q_i,q_{i+1})\). This specifies the simple random walk and handles histories of probability zero without division. The finite vertex space has measurable singletons, so all its subsets are measurable. L129–140 and L173–177 also give the pathwise identity
\[
\tau_{\rm cov}=\sum_{n\ge0}\mathbf1_{\{\{X_0,\ldots,X_n\}\ne V\}},
\]
including paths that never cover. A singleton graph has cover time zero.

## 2. Conjectures and nondegeneracy

The following quotations reproduce the text and formulas of [Si, §6, Conjectures 6.2 and 6.3](https://arxiv.org/html/2608.27474v1#S6).

> **Conjecture 6.2 (fixed-start strict nonequality).** For every connected finite simple graph, every genuine nonedge \(uv\), and every start \(s\),
>
> \[
> t_{\rm cov}(G+uv,s)\ne t_{\rm cov}(G,s). \tag{6.2}
> \]

> **Conjecture 6.3 (worst-start strict nonequality).** Under the same hypotheses,
>
> \[
> t_{\rm cov}(G+uv)\ne t_{\rm cov}(G). \tag{6.3}
> \]

| Declaration | Lines | Verdict | Reason |
|---|---:|---|---|
| `Conjecture62` | L75–77 | **ADEQUATE** | Quantifies over all \(n\), connected simple graphs on `Fin n`, distinct nonadjacent \(u,v\), and every start \(s\). The same \(s\) occurs on both sides. Starts at either endpoint are allowed. |
| `Conjecture63` | L79–81 | **ADEQUATE** | Uses the same graph and nonedge hypotheses. Each graph has its own supremum over starts. A redundant outer start variable from “Under the same hypotheses” would have no effect since \(u\) already supplies a vertex. |
| `path15`, `edge15`, `nb0`, `nb1`, `nbrs_eq`, `nbrs_path`, `nbrs_edge` | L343–377 | **ADEQUATE** | The graph is the path \(0,\ldots,14\). The join adds precisely the two adjacency orientations of \(\{6,8\}\). The neighbour lemmas connect the computational finsets to the graph definitions. |
| `path15_connected`, `not_adj_six_eight` | L550–553 | **ADEQUATE** | Establish connectedness and the missing edge. The applications at L557 and L561 separately prove \(6\ne8\). |
| `not_conjecture_6_2` | L555–557 | **ADEQUATE** | Specializes the universal statement to `Fin 15`, the path, \(6,8\), and start \(7\). The contradiction is equality of two finite expectations. |
| `not_conjecture_6_3` | L559–561 | **ADEQUATE** | Uses the same insertion and equality of the two independently established suprema. |

**Proved.** Relabelling a finite graph by `Fin n` preserves adjacency, degrees, the inserted edge and every walk-history probability. It also preserves the event of covering by each time \(n\), hence expectations and their maximum. Quantifying over ordered endpoint pairs merely tests each undirected nonedge twice. The graph join takes the union of adjacencies and adds a single unit-weight edge.

For \(n=0,1\) there is no pair of distinct endpoints. For \(n=2\) connectedness forces the only pair to be adjacent. These orders supply no counterexample. In every admissible instance \(n\ge3\), and both graphs are connected because inserting an edge preserves all old paths.

For either graph let \(\Delta\) be its maximum degree and \(L=2(n-1)\). From any current vertex a spanning-tree traversal rooted there visits every vertex in \(L\) steps. Conditional on any positive-probability history, its probability is at least \(p=\Delta^{-L}>0\). Induction over blocks gives
\[
P_s(\tau_{\rm cov}>jL)\le(1-p)^j,\qquad
\mathbb E_s\tau_{\rm cov}\le L/p<\infty.
\]
Thus all admissible expectations are finite, and each `iSup` is an attained maximum over a finite nonempty set. The `ENNReal` embedding preserves equality and order for these values. This argument applies to the whole conjecture domain. For the two witnesses Lean itself supplies exact finite values.

## 3. Theorem 2 and the table

The report identifies the path, middle vertex and added edge at P19, 29 and 63. The table is at P65–68, with the strict comparison for other starts at P70. The README mapping is at R31–38.

| Declaration | Lines | Verdict | Reason |
|---|---:|---|---|
| `path_tcov` | L499–504 | **ADEQUATE** | For every `s : Fin 15`, the value is \(14^2+s(14-s)\). The natural-number subtraction is exact since \(s\le14\). |
| `edgeValues`, `edge_tcov` | L507–514 | **ADEQUATE** | All 15 numerators appear in vertex order. Division by \(28\) occurs in \(\mathbb R_{\ge0}\) before coercion to \(\mathbb R_{\ge0}^{\infty}\). The list has length 15, so the default zero is unreachable. |
| `path_tcov_seven`, `edge_tcov_seven` | L516–524 | **ADEQUATE** | The values are \(196+7\cdot7=245\) and \(6860/28=245\). |
| `iSup_tcov_path`, `iSup_tcov_edge` | L527–538 | **ADEQUATE** | Each proves an upper bound for every start and the matching lower bound at \(7\). These are maxima of expectations. |
| `expected_eq_tcov` | L540–548 | **ADEQUATE** | For arbitrary \(\Omega,P,X,s\), the conjunction gives one implication for each graph, each with its own `IsSRW` premise. L89–125 supply canonical examples. The result concerns these two graphs and all their starts. |

**Independent exact computation.** I generated the reachable pairs \((S,x)\) from all 15 singleton starts by adjoining each next neighbour to the full visited set. I solved the following systems over the rationals in decreasing order of \(|S|\), using zero at \(S=V\):
\[
d_x h(S,x)-\sum_{\substack{y\sim x\\y\in S}}h(S,y)
=d_x+\sum_{\substack{y\sim x\\y\notin S}}h(S\cup\{y\},y).
\]
The computation used 680 reachable pairs on the path and 1,072 after insertion, including terminal pairs. It used the full sets throughout. All 30 answers agreed with the Lean statements and P67–68.

| Start \(s\) | \(14-s\) | Path | With edge, numerator over 28 | With edge, reduced |
|---:|---:|---:|---:|---:|
| 0 | 14 | 196 | 5390 | \(385/2\) |
| 1 | 13 | 209 | 5772 | \(1443/7\) |
| 2 | 12 | 220 | 6098 | \(3049/14\) |
| 3 | 11 | 229 | 6368 | \(1592/7\) |
| 4 | 10 | 236 | 6582 | \(3291/14\) |
| 5 | 9 | 241 | 6740 | \(1685/7\) |
| 6 | 8 | 244 | 6842 | \(3421/14\) |
| 7 | 7 | 245 | 6860 | \(245\) |

The table gives \(7\) as the unique maximizer in each graph. The two `iSup` statements assert the maximum values. The separate middle-vertex statements establish attainment, and the full rows imply uniqueness.

## 4. Proof and README accuracy

| Declaration or claim | Lines | Verdict | Finding |
|---|---:|---|---|
| `IsSol`, `IsSRW.expected_eq` | L182–186, 230–267, 270–335, R44 | **ADEQUATE** | The initial pair must satisfy the invariant. The solution has a global finite bound, zero terminal value, one-step equations and closure before completion. Finiteness of the expectation follows in the proof. |
| `table0`, `table1`, `entry`, `Good`, `good0`, `good1`, `sol` | L379–420, R45 | **ADEQUATE** | Each table has eight rows and 15 columns. The three bits record visits to \(0,14,7\), in that order. `Good` checks terminal zeros, the bound and the scaled equations on every nonterminal row. `decide +kernel` verifies both certificates. |
| `Inv`, `inv_singleton`, `inv_insert`, `Inv.eq_univ` | L422–451, R45 | **ADEQUATE** | A visited interval can have only the gap at \(7\), since only the chord skips a vertex. The position belongs to the set. The three flags being true imply full coverage on invariant states. |
| `decide_mem_insert`, `isSol`, `isSol_path`, `isSol_edge`, `sol_singleton` | L453–494, R44–47 | **ADEQUATE** | The proof updates the bits on arrival, divides the integer equations by \(28\) and the positive degree, and evaluates the solution at \((\{s\},s)\). Both graphs use the same verification argument. |
| Definitions and results | R3, 11–38 | **ADEQUATE** | The README correctly distinguishes the pathwise time, its expectation and the maximum over starts. The table and both refutations match P9, 13–16, 29 and 61–70. |
| Formalization scope | R40, P19–27, 72–86 | **ADEQUATE** | The frozen file proves the 15-vertex case. The general family in Theorem 1, the 12-vertex tree and the searches lie outside it. The equality at \(R=7,\ell=0\) is covered by the middle-vertex theorems. |
| Axioms and checks | R5, 49–62, L565–572 | **ADEQUATE** | Source inspection found no `sorry` or `native_decide`. The eight print commands match the supplied build log, which lists only `propext`, `Classical.choice` and `Quot.sound` for each. The available Mathlib checkout matches the stated commit and toolchain. Both file checksums agree. |
| Review and compilation status | R7 | **DIFFERENT (harmless)** | The coordinator’s independent recompilation and this review supersede the status sentence. Update it before release. |
| Relative report link | R3 | **DIFFERENT (harmless)** | `../paper.md` is absent in the frozen Lean-only tree. It resolves when `lean/` is placed immediately below the report directory. Check the assembled release layout. |

**Why the expectation argument works.** At L274–295 let \(a_n=P(\tau_{\rm cov}>n)\) and \(b_n\) be the expected value of the proposed solution after \(n\) steps. The history equations give \(b_n=a_n+b_{n+1}\). L296–315 give
\[
\sum_{k<n}a_k+b_n=h(\{s\},s)\le M<\infty.
\]
Consequently \(\sum_n a_n<\infty\), so \(a_n\to0\). The terminal condition gives \(0\le b_n\le M a_n\), hence \(b_n\to0\) by L316–331. Passing to the limit proves the expectation identity at L332–335. This rules out an unaccounted residual term and justifies the README’s finiteness claim.

**Verification scope.** I used the supplied compilation record and read the frozen files without recompiling. The README’s timing range, machine description and table-generation provenance are historical claims outside the mathematical verification. I found **no harmful difference** in the requested declarations.