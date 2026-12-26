*Editorial note (added by Anthropic Claude).* The report below is copied without change. It reviews the draft of [AMR-2026-118](../papers/fair-shares-varied-pairs-simple/paper.md) with the SHA-256 given in the report. The files and programs it names in its scratch folder are not included. Its first paragraphs say that the reviewer's program verified simplicity for n <= 84; as its Section 3 explains, that run checked that the option sets are distinct, which is a necessary condition, and it relies on the rank argument of the proof.

---

# Referee report on report 118 — *Fair Shares and Varied Pairs is simple for every number of almonds*

**Verdict — CORRECT, PROVED.** Theorem 1 and both corollaries hold. The proof handles cycles, repeated heap sizes, and the loss of multiplicities when taking sets of options. It proves the conjectured example in Question 8.9. The broader classification question remains outside its scope.

**COMPUTED.** My independent program verified simplicity for every \(1\le n\le84\). It reproduced the manuscript’s position and move counts for each \(1\le n\le48\). A deliberately incorrect rule produced a counterexample at \(n=3\).

I reviewed the frozen `paper.md` with SHA-256 `3b708fd684360bfbed31a56c278cd6ed3a5e2751965fe6cf1a0678959f621ced`. Line numbers below count blank lines. I wrote the main checker from the rules before reading the manuscript and did not read the manuscript’s program.

## 1. Faithfulness to the sources

The latest version listed by arXiv is **v2, revised 21 October 2025**. I checked the wording against the v2 source and PDF. The quotations below retain the wording and citation number, with mathematical notation typeset in Markdown. [Version history](https://arxiv.org/abs/2505.04919) · [arXiv v2](https://arxiv.org/pdf/2505.04919v2)

### What the source actually defines

**Optiongraph, §2, p. 2**

> An *optiongraph* is a nonempty set \(\mathsf D\) of positions together with an option function \(\mathrm{Opt}_{\mathsf D}:\mathsf D\to 2^{\mathsf D}\).

**Congruence, §3.2, p. 3**

> An equivalence relation \(\theta\) on an optiongraph \(\mathsf D\) is a *congruence relation* if \(p\mathrel{\theta}q\) implies \([\mathrm{Opt}(p)]=[\mathrm{Opt}(q)]\), where \([S]:=\{[s]\mid s\in S\}\).

**Simplicity, §8.2, p. 8**

> An optiongraph is *simple* if \(\bowtie\) is trivial, that is, \(\mathsf D\) has only the trivial congruence relation.

Here \(\bowtie\) is the maximum congruence under inclusion. The trivial equivalence is equality. [arXiv v2, §§3.2 and 8.2](https://arxiv.org/pdf/2505.04919v2)

**Question 8.9, p. 9**

> **Question 8.9.** What families of known games are simple? For example, we conjecture that Fair Shares and Varied Pairs [6] is simple with any number of almonds.

The only occurrence of “almonds” in v2 is in this question. The authors refer to *Winning Ways*, vol. 2, in [6]. **The requested verbatim game rules are absent from arXiv:2505.04919v2.** The manuscript’s reference [2], Martin, §1, p. 1, supplies them verbatim. [Question 8.9 and references](https://arxiv.org/pdf/2505.04919v2#page=9) · [Martin, #A18](https://math.colgate.edu/~integers/vb18/vb18.pdf#page=1)

> The game is played with some number of almonds, which are arranged into heaps. A move of the game consists of either
>
> - dividing any heap into two or more equal-sized heaps (hence “fair shares”); or
> - uniting any two heaps of different sizes (hence “varied pairs”).

### Comparison with the manuscript

| Lines | Verdict | Finding |
|---|---|---|
| 1, 9, 13 | **CORRECT** | Integer partitions encode unlabeled heaps, including repeated sizes. Total size is preserved. Every heap of size \(>1\) can split into ones, and the all-ones position admits neither move. For \(n\ge4\), append \(n-4\) ones to the cycle \(4\to 2+2\to 2+1+1\to 3+1\to4\). |
| 15 | **CORRECT** | Meeting the same classes is equality of the two sets of option classes. Multiplicities of moves play no role. The manuscript’s definition of simplicity is equivalent to §8.2. |
| 17, 19 | **CORRECT** | The ellipsis replaces precisely `[6]`. Restoring `[6]` would make the quotation exact. The journal numbers it Question 8.2, p. 65. [Journal text](https://www.dmlett.com/archive/v16/DML25_v16_pp59-66.pdf#page=7) |
| 21, 23 | **CORRECT** | The theorem proves the stated example for every positive \(n\). If “any number” includes zero, the empty partition alone gives a one-vertex simple optiongraph. A sentence covering \(n=0\) would remove that convention issue. |
| 73, 75 | **CORRECT** | The references identify the source of the conjecture and the rules correctly. [Journal DOI](https://doi.org/10.47443/dml.2025.071) · [Martin, introduction](https://math.colgate.edu/~integers/vb18/vb18.pdf) |

## 2. Line-by-line mathematical review — PROVED

### Theorem 1, lines 21 and 27–47 — CORRECT

| Lines | Verdict | Reason |
|---|---|---|
| 27 | **CORRECT** | Counting heaps greater than one with multiplicity makes \(r\) well-defined on partitions. |
| 29, move analysis | **CORRECT** | Splitting \(x\) into \(m\ge2\) equal parts changes \(r\) by \(-1\) for unit parts and by \(m-1\) otherwise. An unequal merge changes it by \(-1\) for two nonunit heaps and by \(0\) if one is a unit. |
| 29, shortest walk | **CORRECT** | The terminal rank is zero. Each move decreases rank by at most one, and splitting each nonunit heap completely attains the bound. Thus the shortest terminal distance is precisely \(r\), even in the presence of cycles. |
| 29, congruence invariance | **CORRECT** | The terminal option-class set is empty. A nonterminal has a nonempty one. Iterating the congruence condition matches each finite walk through the same classes, so a terminal walk matches a terminal walk of the same length. Symmetry gives both distance inequalities. |
| 31 | **CORRECT** | At rank one the induced graph is exactly \(P_2\to P_3\to\cdots\to P_n\). The endpoint \(P_n\) has no rank-one successor. The longest walk confined to rank one therefore has length \(n-k\) from \(P_k\), including length zero. Matching preserves confinement by Step 1. This distinguishes all \(P_k\). For \(n=1\) only rank zero occurs. |
| 33–37 | **CORRECT** | Every deletion is realizable by splitting that heap into ones. Every pair of unequal nonunit sizes can be merged. These exhaust the moves lowering \(r\). Equal occurrences can yield the same deletion, which is harmless because \(D(P)\) is a set. |
| 39 | **CORRECT** | For every threshold \(t\), deleting an entry or merging two into their sum cannot increase the count of entries strictly below \(t\). If \(d_j<a_j\), the new tuple has at least \(j\) entries below \(a_j\), while the original has at most \(j-1\). This proves the coordinatewise inequality, including ties. Deleting a largest entry attains the lower bound in every coordinate at once. |
| 41 | **CORRECT** | If the minimum and maximum differ, deleting one of each gives different sums and hence different tuples. For a constant tuple no merge of two large heaps is legal. Since \(r\ge2\), \(b_1\) exists even when \(r=2\). |
| 43 | **CORRECT** | In the nonconstant case an unequal pair exists. Its union preserves the sum of nonunit sizes, whereas each deletion loses a positive summand. The maximum tuple sum therefore recovers \(M\), and subtracting the sum of the least tuple recovers the last entry. The two extrema may come from different options. |
| 45 | **CORRECT** | The singleton and nonsingleton cases exhaust the possibilities because at least one deletion always exists. |
| 47 | **CORRECT** | Matching a lowering option gives an option of the same lower rank by Step 1. The induction hypothesis identifies those two positions exactly. Symmetry gives equality of the two sets \(D\). Reconstruction yields identical nonunit heaps, and fixed \(n\) then forces identical numbers of ones. The induction uses only lower ranks, so cycles elsewhere cannot interfere. |

Two optional wording improvements would make the proof easier to check. At line 31, replace “at least two larger heaps” with “at least two heaps of size greater than 1.” At line 37, “two entries of unequal value” makes the restriction on unions explicit. Both intended meanings follow from line 13.

### Corollary 1, lines 51–53 — CORRECT, PROVED

For an option-preserving \(f\), equality \(f(P)=f(Q)\) gives
\[
f(\mathrm{Opt}(P))=\mathrm{Opt}(f(P))=\mathrm{Opt}(f(Q))=f(\mathrm{Opt}(Q)).
\]
The fibers of \(f\) are exactly the kernel classes, so the kernel is a congruence. Theorem 1 makes it equality, proving injectivity. This agrees with [arXiv v2, Theorem 4.2](https://arxiv.org/pdf/2505.04919v2#page=4).

### Corollary 2, lines 55–57 — CORRECT, PROVED

Let \(X\) be the full position set and extend \(\theta\) on \(S\) by singleton classes on \(X\setminus S\). This is an equivalence relation. For a related pair inside \(S\), closure puts every option inside \(S\), where each extended class coincides with the original class. The two option sets therefore meet exactly the same extended classes. For a related pair involving an outside position, the two positions coincide, so the condition is automatic, even if that position has options in \(S\).

The extension is a congruence on \(X\). Theorem 1 forces it to be equality, and restricting gives equality on \(S\). Reachability gives a closed set by concatenating walks. The extension argument is also precisely [arXiv v2, Lemma 5.4](https://arxiv.org/pdf/2505.04919v2#page=5). Adding that citation at line 57 would make the connection explicit.

## 3. Independent verification — COMPUTED

**Lines 61–65 — CORRECT for the numerical results reproduced below.** I used `verify.cpp` and `levels.py` in the assigned scratch folder. I compared against the frozen output logs after writing the independent checker. The manuscript’s implementation and the authorship history of earlier runs were outside this code-independent check.

### Why the simpler computational test suffices — PROVED

In any optiongraph, if a congruence relates distinct \(P,Q\), the set \(\mathrm{Opt}(P)\cup\mathrm{Opt}(Q)\) need not contain two different equivalent positions when the option sets are equal. More directly, starting with singleton classes and checking raw option sets **alone would be insufficient** for a cyclic graph. A directed cycle illustrates the problem.

For this game, the proof supplies the additional implication needed for the check. Step 1 separates ranks, Step 2 separates rank one, and the lowered option sets reconstruct every higher rank. The independent finite check below establishes injectivity of the full option map over its entire range. The separate reconstruction check directly verifies Step 3 through \(48\). **The large run alone checks a necessary condition for simplicity.** Its interpretation for higher \(n\) requires the rank argument or a further computation.

### Enumeration and controls

The C++ program enumerated partitions as multiplicity vectors. It used each proper divisor \(d\mid x\) to split \(x\) into \(x/d\) heaps of size \(d\), and each pair of distinct occupied sizes once for unions. It sorted and deduplicated the successor ranks. Equal hashes triggered exact successor-vector comparison. The run encountered zero equal-hash candidates. It checked every generated rank against the enumeration index and each layer size against a partition-count recurrence.

| Range | Positions | Directed position–option pairs |
|---|---:|---:|
| \(0\le n\le30\) | 28,629 | 310,173 |
| \(1\le n\le48\) | 918,219 | 16,279,095 |
| \(n=48\) | 147,273 | 2,904,667 |
| \(n=84\) | 26,543,660 | 900,315,899 |
| \(1\le n\le84\) | 211,616,349 | 6,625,838,807 |

Every completed layer had pairwise distinct option sets. The program finished \(84\) in 489.915 seconds elapsed cumulatively and stopped during \(85\) at its 565-second cutoff. The largest table had \(2^{26}\) cells of 16 bytes. I excluded the incomplete layer. All 48 individual position and edge counts agreed with `output/check.txt`.

An independent count also agreed for each \(0\le n\le84\). With \(p\) the partition function and \(\tau\) the divisor count, the number of directed pairs is
\[
\sum_{t=2}^{n}\left(\tau(t)-1+\left\lfloor\frac{t-1}{2}\right\rfloor\right)p(n-t).
\]
A split removes a part \(t\) with \(\tau(t)-1\) possible proper divisors. A union removes two unequal parts totaling \(t\). For either move the signed change of multiplicities uniquely specifies its type and sizes.

- **Deliberately wrong rule.** I disallowed the split into ones for heaps of size at least three. At \(n=3\), the program detected \((3)\) and \((1,1,1)\) with identical empty option sets. They can be identified in a congruence.
- **Reconstruction control.** `levels.py` independently generated all \(918,219\) nonempty-total positions through \(48\) as sorted tuples with the ones implicit. It recovered every tuple of rank at least two from the lowering options. Switching the least tuple to the greatest gave exactly **145** wrong reconstructions at \(n=15\), agreeing with `output/control.txt`.
- **Other controls at line 63.** With divisions alone, \((3)\) and \((2,1)\) both have the sole option \((1,1,1)\). With unions alone, both positions at \(n=2\) are terminal. The planted-twin detection is recorded in the control log. I did not rerun that particular injection.
- **Line 65.** The \(n\le30\) totals above match the earlier extract, including \(n=0\). The separate \(n\le24\) run is absent from the frozen materials.

## 4. Prior-work checks — search evidence

Search date **2026-12-26 JST**. Line 69 correctly identifies the latest version, the three Semantic Scholar records, and the limitations of its search. The following is the scope of my own check.

- **DataCite, including Zenodo and figshare.** The exact game title, the four title words joined by `AND`, both phrases together in descriptions, and both phrases with each of the prefixes `10.5281` and `10.6084` returned zero records. `optiongraphs` returned the original preprint. I inspected the 17 results for descriptions combining `almonds` and `game`, and the 22 combining `impartial`, `games`, `congruence`, and `simple`. I found no matching treatment of the conjecture in those records. [DataCite title query](https://api.datacite.org/dois?query=%22Fair%20Shares%20and%20Varied%20Pairs%22) · [Zenodo](https://api.datacite.org/dois?query=prefix:10.5281%20AND%20%22Varied%20Pairs%22%20AND%20%22Fair%20Shares%22) · [figshare](https://api.datacite.org/dois?query=prefix:10.6084%20AND%20%22Varied%20Pairs%22%20AND%20%22Fair%20Shares%22)
- **Citations.** Semantic Scholar returned three papers. I confirmed the citation in each bibliography and searched the PDF text for `almond` and `Varied Pairs`. Neither term occurred in any of the three. The papers concern removing games on graphs and grids, and recursive coalgebras. [2606.05483, ref. 3](https://arxiv.org/pdf/2606.05483) · [2510.22886, BES25](https://arxiv.org/pdf/2510.22886) · [2505.08655, ref. 2](https://arxiv.org/pdf/2505.08655)
- **OpenAlex.** Both DOIs resolved to `W4415612039`. The record reported four citations, while the citing-works query returned two. One overlapped with Semantic Scholar. The other, *The Category Gm for Extensive-Form Games*, had no searchable match for the first author, arXiv ID, `almond` or `Varied Pairs` in the available PDF. I could not verify that citation. The index discrepancy limits coverage. [OpenAlex citing works](https://api.openalex.org/works?filter=cites:W4415612039) · [2105.11398](https://arxiv.org/pdf/2105.11398)
- **GitHub.** I searched local copies of `trureturing` (`899c355df5`) and `kiwi-math-slopdrop` (`3bf9da3005`), including problem statements and the latter’s catalog, and the `upstream/main` snapshot of `open-math-agents` (`382e5f7d5d`, 2026-12-17). Terms included `Varied Pairs`, `Fair Shares`, `optiongraph`, `2505.04919`, `Baltushkin` and the journal DOI. I found no matching solution. The more recent `open-math-agents` recursive API tree was truncated, and GitHub rate-limited the issue search. The companion `Optiongraphs` repository links the source paper. [trureturing](https://github.com/the-omega-institute/trureturing) · [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop) · [open-math-agents](https://github.com/lefttosolve2/open-math-agents) · [Optiongraphs](https://github.com/nandorsieben/Optiongraphs)
- **Google DeepMind.** The recursive trees were truncated. I therefore obtained the complete, nonrecursive `arxiv` directory listings for both years. They contained 4,225 and 4,837 directories respectively. Neither listed `2505.04919`. I also searched the returned recursive paths for the game and optiongraph names. This check covers paper identifiers and the paths returned by GitHub. A differently titled formalization embedded in another paper could escape it. [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025/tree/main/arxiv) · [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026/tree/main/arxiv)

The searches located the conjecture, game rules and related optiongraph theory. I found no earlier proof in the material examined. These searches are incomplete.

## 5. Disposition

**Theorem 1 and Corollaries 1–2 — CORRECT, PROVED.** The proof stands independently of the computer checks. **Section 4 — CORRECT, COMPUTED** for the counts and reconstruction tests reproduced above. The independent large run verified distinct successor sets through \(84\). An independent computation of the maximum congruence beyond the manuscript’s range remains unverified. The wording clarification at line 31 and the citation to Lemma 5.4 at line 57 are editorial improvements.