# ANS-953 — Referee report on AMR-2026-144

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-144](../papers/iterated-round-robin/paper.md) with another proof of Lemma 4; its line numbers refer to that draft, which is not included. The programs of the reviewer are not included. In this copy the request number in the title is replaced, and this note and a newline at the end of the file are added; nothing else was changed. SHA-256 of the original report: `05b3065f328dd7c826874893bc313219d93a6ab94720757eadc72182292b2fcc`.

**Verdict — CORRECT, PROVED.** Theorem 1 proves Conjecture 3.15 of arXiv:2610.23040v1. The proof works for every fixed two-agent picking sequence, arbitrary initial bids, and arbitrary real additive values. I found no mathematical gap in Lemmas 2–4 or Section 5. There is a minor overstatement about the scope of the supplied tests at line 107. The prior-work search was incomplete, particularly for citations, DataCite and live GitHub code search.

Line numbers refer to the frozen `paper.md`. I verified all ten entries of `SHA256SUMS`, including the paper with SHA-256 prefix `a54111f7`. I derived the swap and word arguments independently before reading their proofs and wrote my own checks before inspecting the supplied programs.

## 1. Source and scope

**CORRECT — lines 11, 15–23, 101, 113.** I checked v1 of Lucet, Surugue, Benabbou, Beynier, Maudet and Novaro, *On the Convergence of Iterated Round Robin*. The downloaded PDF agreed byte for byte with the project’s source PDF. The quotations below preserve the wording, with mathematical typography and spacing restored. [Source paper, v1](https://arxiv.org/pdf/2610.23040v1)

**Conjecture 3.15, p. 12**

> When \(n = 2\), and \(m \ge 5\), IRR converges to a PNE under adjacent swaps.

**Dynamics, §2, “Iterated setting,” p. 5**

> We study an iterated version of the static setting, which allows agents to manipulate sequentially. More precisely, we start from the truthful bid profile \(r^0 = \succ\). At each iteration \(t\), the picking-sequence mechanism constructs a complete allocation \(A^t\) from \(r^t\), and one agent \(i \in N\) is chosen arbitrarily among those who have a strictly profitable manipulation given \(r^t\). This agent is then allowed to change her bid: \(r_i^{t+1}\) is a best response to \(r_{-i}^t\), while \(r_{-i}^{t+1} = r_{-i}^t\). The process is then repeated as long as some agent has a strictly profitable manipulation.

**Restriction, §3, p. 6**

> Under such restrictions, both best responses and PNE are understood with respect to the corresponding subsets of admissible bids.

The restriction is essential for reading Definitions 2.2–2.3. Definition 3.6 makes the available changes single exchanges of consecutive positions in the **current** ranking. The source assumes strict true item orders and consistent nonnegative additive values. Strictness concerns individual items. Different bundles can have equal utility. [Source, §§2–3 and Definition 3.6](https://arxiv.org/pdf/2610.23040v1)

The containment argument at line 23 is exact. Set \(s=1212\cdots\), start at the true bids, and retain the source’s utilities. At every nonterminal profile, the selected agent has an adjacent swap giving strictly more than her present utility. Every maximizer among the admissible swaps therefore gives strictly more too, including when several maximizers tie. Only that agent changes her bid. A tie with the current allocation, an unchanged bundle, a pass, or a simultaneous update contributes no step of this dynamics. The agent selection can be arbitrary. At termination both agents lack a strictly profitable adjacent deviation, exactly the restricted PNE condition. The same reasoning covers every choice among best responses. Theorem 1 allows every strict improvement and every starting profile, so it includes every execution specified by the conjecture.

## 2. Mathematical review — PROVED

### Lemma 2 — CORRECT, lines 27–49

Write \(U=X\cup\{x\}\), \(Z=X\cup\{z\}\), with \(x\) the earlier of the two items in the other bid \(b\). Thus \(X=A_{j-1}\cup B_{\rho-1}\) excludes both items, is invariant under the swap, and has size \(n\le m-2\). Removing either member of the adjacent pair makes the two mover orders identical on the remaining items. This proves the suffix-bundle assertion in line 43 for both \(U\) and \(Z\), even when these sets are hypothetical removal sets.

Here is my derivation of the timing argument. In a common run prefix the set of items taken is a union of two bid prefixes. For each agent take the prefix through her last pick, or the empty prefix if she has yet to pick. All earlier items in that prefix were already taken when she picked, and the two prefixes cover all picks. At the first divergent turn \(\tau\), the mover \(M\) must have exhausted \(A_{j-1}\) and both \(x,z\) must still be available. Hence the common removed set \(T\) satisfies
\[
A_{j-1}\subseteq T\subseteq X,\qquad X\setminus T\subseteq B_{\rho-1}.
\]
Indeed neither prefix can have reached \(x\) or \(z\). Without divergence the bundles agree.

At \(\tau\) the runs take \(x\) and \(z\), respectively. While \(X\setminus T\) remains, any turn of \(O\) takes the same highest remaining item of \(B_{\rho-1}\) in both runs. Any turn of \(M\) before exhaustion or on the first turn after exhaustion takes the remaining member of the pair. The two bundles and remaining sets would then agree, and the restricted bids agree thereafter. Consequently a bundle change forces \(O\) to take all \(|X\setminus T|\) intervening turns **and the next turn**. Immediately before that next turn, precisely \(n+1\) items have gone. Thus \(s_{n+2}=O\). The phrase “At this point” in the long proof at line 45 should be read just before that turn is played.

Writing \(C\) for \(M\)’s common bundle before \(\tau\), the two bundles are the disjoint unions
\[
C\sqcup\{x\}\sqcup g_M(U),\qquad C\sqcup\{z\}\sqcup g_M(Z).
\]
Subtracting their additive values cancels \(v_M(C)\). Adding \(v_M(X)\) to both sides of the comparison gives exactly
\[
v_M(\text{bundle under }a^z)-v_M(\text{bundle under }a^x)
=\psi_M(Z)-\psi_M(U).
\]
This orientation matters for a deletion. The conditional hypothesis is a change of bundle, which can occur even when this difference is zero.

### Order and ownership of the words — CORRECT, line 53

Each \(Y\in F_N\) is the union of its two maximal contained prefixes. For distinct sets of the same cardinality, the two pairs of maximal prefix lengths are incomparable in the coordinatewise order. Otherwise inclusion and equal size force equality. In particular neither coordinate can tie, and sorting by increasing \(i\) is exactly sorting by decreasing \(k\). The endpoints follow by maximizing \(k\) or \(i\), respectively. They can coincide, in which case the family is a singleton.

The owner of \(W_N\) is determined by the fixed letter \(s_{N+1}\). The owner’s own maximal prefix length must increase along the word. Thus if \(M\) picks next, the owner is \(O\), the numbers are \(\psi_O\), and the order runs from \(A_N\) to \(B_N\). This reversal makes the word a function of the profile and \(s\), independent of which agent is being considered as a possible mover. The family exists at \(N=m\), while the last word used is \(W_{m-1}\).

### Lemma 3(a) — CORRECT, lines 55–57, 61–67

Only the prefix of length \(j\) differs. With \(k\ge\rho\), the union using this prefix is representable by length \(j-1\) on the \(x\)-first side and length \(j+1\) on the \(z\)-first side, since \(B_k\) already supplies \(x\). With \(k<\rho\), either exceptional union has at most \(n+1\) items. This proves equality of the families for \(N\ge n+2\).

A union missing \(x\) must be contained in \(X\cup\{z\}\), so every member at these larger sizes contains \(x\). Both residual orders, hence both agents’ residual bundles and labels, agree. The \(k\)-coordinate uses only the fixed bid \(b\), so its order and its reverse both stay fixed. This proves equality as **ordered words**, for either possible owner.

### Lemma 3(b) — CORRECT, lines 59–73

By Lemma 2 the owner at \(N=n+1\) is the mover. On both sides \(U=A_{j-1}\cup B_\rho\) occurs. On the \(z\)-first side \(Z=A_j^z\cup B_{\rho-1}\) occurs. On the \(x\)-first side any union missing \(x\) is contained in \(X\), so \(Z\) is absent. The prefix calculation for part (a) shows that at size \(n+1\) the only candidates for a difference are \(U,Z\). Every common set contains \(x\), and its value and its relative order among the common sets are fixed.

The direct-predecessor assertion at line 71 survives overlap of the prefixes. In the \(z\)-first bid,
\[
k(Z)=\rho-1,\qquad k(U)\ge\rho,\qquad i(U)\ge j-1.
\]
An intermediate set \(Y\) would satisfy \(k(Y)\ge\rho\) and \(i(Y)>i(U)\ge j-1\). It therefore contains \(A_{j-1}\cup B_\rho=U\), impossible for a distinct set of the same size. Only \(k(U)\ge\rho\) is needed. Equality can fail when \(X\) already contains further items of \(b\).

Thus the \(x\)-first to \(z\)-first change inserts \(\psi_M(Z)\) immediately after \(\psi_M(U)\). The reverse change deletes that particular occurrence. The difference formula makes the inserted value strictly larger or the deleted value strictly smaller than its predecessor for a profitable step. Repeated values elsewhere cause no ambiguity because the set index specifies the occurrence.

### Lemma 4 — CORRECT, lines 77–85

A proposed finite cycle uses finitely many values, even with real labels and unbounded allowed word lengths. Fix the unchangeable first token \(c\). Count the distinct values appearing **anywhere during the cycle** in the tail \(S\).

If \(c\le\max S\), where the maximum is over the entire history of the tail, a maximum token cannot be deleted. If \(c>\max S\), a minimum tail token cannot be inserted. In either case equality of the initial and final multiplicities forces zero insertions and zero deletions of the selected value \(\lambda\) in the tail.

These occurrences persist in their original order. Splitting at them gives subwords with fixed left anchors. A move immediately after a separator belongs to the part on its right. No move within a part requires knowledge beyond the part and its anchor. At return, the successive occurrences of \(\lambda\) in the tail determine the same cuts even if their values are indistinguishable or \(c=\lambda\). Each tail part has fewer distinct values over its history. Induction, including empty parts, excludes all moves. The strict comparisons in line 77 are indispensable.

### Section 5 and Theorem 1 — CORRECT, lines 19–21 and 87–89

Take the greatest level \(n\) occurring in a supposed nonempty cycle. A lower level \(q<n\) satisfies \(q+2\le n+1\), so its swap fixes \(W_{n+1}\). Every profitable swap at level \(n\) must be made by the unique agent different from \(s_{n+2}\). **Two different agents cannot both make bundle-changing swaps of the same level**, even at different profiles along the path. Bundle-preserving swaps at that level are irrelevant to a strict improvement path.

Project the cycle to \(W_{n+1}\) and remove the stationary steps. At least one move remains, and the word returns to itself, contradicting Lemma 4. There are \((m!)^2\) bid profiles. Every improvement path therefore has at most \((m!)^2-1\) steps, and maximality gives the terminal condition. For \(m=0,1\) there is no adjacent pair.

### One-item exchange — CORRECT, lines 91–95

The auxiliary claim about \(D(Mw;R)\) and \(D(Ow;R)\) is valid for nonempty \(R\). With the same top item, both runs remove it and the continuation is identical. This includes \(|R|=1\). With distinct tops \(g,p\), a second turn exists. If that turn is \(O\), both comparisons reduce to the first-turn comparison on \(R\setminus\{p\}\). If it is \(M\), remove the common receipt \(g\) of \(M\) and compare on \(R\setminus\{g\}\). In each case the reduced comparison has one fewer item and the same remaining suffix. This proves containment with exactly one additional item.

For \(R=G\setminus U\), the mover’s top is \(z\). After removing \(Z\), the other agent takes \(x\) first. Thus the two sides of the auxiliary comparison are \(\{z\}\sqcup g_M(Z)\) and \(g_M(U)\). The extra item \(y\) is in \(R\) and may equal \(z\). Reattaching the common prefix proves the exchange of \(x\) for \(y\). In particular, the gain is \(v_M(y)-v_M(x)\), so ordinal comparisons suffice for adjacent profitability.

### Boundary cases and limits — CORRECT, lines 29–45, 61–73, 89–97

- If \(j=m-1\), the prefix \(A_{j+1}\) is all of \(G\). If \(z\) is last in \(b\), the argument only uses \(B_{\rho-1},B_\rho\). By definition \(x\) cannot be last in \(b\), since \(z\) follows it. Either item may be last in one orientation of the mover’s bid.
- If \(X=G\setminus\{x,z\}\), then \(n=m-2\), \(s_{n+2}=s_m\), the relevant word is \(W_{m-1}\), and the higher-word range is empty. The exchange has \(y=z\). The suffix after turn \(m\) is empty.
- Equal, zero and negative item values respect the difference identity and the word induction. A changed bundle with equal utility cannot supply a profitable edge. Allowing indifferent steps would invalidate the conclusion, for instance by swapping back and forth with all values zero.
- The two controls in line 97 agree with [Propositions 3.11 and 3.16 of the source](https://arxiv.org/pdf/2610.23040v1). The finite-state argument gives a factorial-squared bound. The comment about the lack of a good bound is consistent with that bound.

## 3. Independent checks — COMPUTED

I wrote `review.py`, `truth.py`, `rr9.cpp` and `nonpres.py` in the task workspace. The allocation routine selects the first available item in the announced order at each turn. For the structural tests I enumerated unions of prefixes, independently checked membership against all subsets for \(m\le4\), and retained set identities alongside numerical labels. I checked the order in both orientations, endpoints, suffix allocations, the level and sign equations, higher-word invariance, exact predecessor and edit, and the one-item exchange including the identity of \(y\). I also tested the auxiliary first-turn comparison on every nonempty residual set for \(m\le4\) and on sampled residual sets above that range.

The exhaustive runs used every pair of bids and every binary picking sequence, including constant sequences. Each directed swap was counted from its starting profile. Values were sampled independently from \(\{-3,-2,\ldots,3\}\) with Python seed 953. The structural and bundle checks do not depend on those samples.

| \(m\) | Bid-pair/sequence profiles | Directed swaps | Bundle changes | Changes with \(n=m-2\) |
|---:|---:|---:|---:|---:|
| 0 | 1 | 0 | 0 | 0 |
| 1 | 2 | 0 | 0 | 0 |
| 2 | 16 | 32 | 8 | 8 |
| 3 | 288 | 1,152 | 240 | 144 |
| 4 | 9,216 | 55,296 | 9,984 | 4,224 |
| 5, 6, 8, 12, 16, random, 400 each | 2,000 | 33,600 | 3,384 | 627 |

All assertions passed. The exhaustive portion included 1,546 bundle changes with zero sampled gain. The larger sample included 474. I made 299,656 first-turn containment comparisons for \(m\le4\), counting the additional random residual checks, and 4,000 for larger \(m\).

**Lemma 4 separately.** I generated all nonempty words over ordered alphabets of the following sizes up to the indicated length. I included every legal insertion and deletion staying in range and removed vertices of indegree zero until the graph was empty.

| Alphabet size | Maximum length | Words | Directed edges | Cycles |
|---:|---:|---:|---:|---:|
| 2 | 14 | 32,766 | 196,610 | 0 |
| 3 | 9 | 29,523 | 147,624 | 0 |
| 4 | 7 | 21,844 | 92,844 | 0 |

**Direct search from all bids.** I built improvement edges by recomputing utilities from the allocations at both endpoints, without the level, family or word tests. Simultaneous item renaming fixes the first true order, leaving \(m!\) choices for the second. I used powers of two and tested the full graph by indegree elimination. The proved one-item exchange justifies extending these direct strict-order checks to every additive representation of those orders. Any cycle with ties would also survive a strict refinement preserving its strict item comparisons.

| \(m\) | Graphs \(2^m m!\) | Profiles per graph | Total improving edges | Cyclic graphs |
|---:|---:|---:|---:|---:|
| 0 | 1 | 1 | 0 | 0 |
| 1 | 2 | 1 | 0 | 0 |
| 2 | 8 | 4 | 8 | 0 |
| 3 | 48 | 36 | 720 | 0 |
| 4 | 384 | 576 | 119,808 | 0 |

**Direct Round Robin search from truthful bids.** I explored every strictly improving adjacent successor with memoized depth-first search and detection of an edge to the active recursion stack. The independent C++ run for nine items recomputed both agents’ additive utilities after each candidate move. All rows below cover every pair of true orders up to item renaming. The two maxima in a row may occur for different orders.

| \(m\) | Normalized starts | Cycles | Longest path in steps | Maximum reachable profiles from one start |
|---:|---:|---:|---:|---:|
| 4 | 24 | 0 | 4 | 5 |
| 5 | 120 | 0 | 6 | 11 |
| 6 | 720 | 0 | 11 | 30 |
| 7 | 5,040 | 0 | 18 | 94 |
| 8 | 40,320 | 0 | 26 | 278 |
| 9 | 362,880 | 0 | 35 | 837 |

The \(m=9\) frozen output reports 9,072 starts, longest path 33 and maximum reachable count 570. Both zero-based lexicographic offsets 2 and 3 modulo 40 reproduce those three figures. The output alone does not identify which sample was used. The full search confirms the stated no-cycle observation and gives the larger maxima above.

**Positive controls for cycle detection.** I independently evaluated all permitted alternatives for the designated mover at every step of the following two cycles. In each case the mover made a strictly profitable best response within the enlarged rules. Values decrease by one along each initial true order, starting at \(m\). The numbers above arrows denote movers.

- Two agents, arbitrary transpositions, \(s=1212\):
  \[
  (dbac,bcda)\xrightarrow{1}(bdac,bcda)
  \xrightarrow{2}(bdac,dcba)\xrightarrow{1}(dbac,dcba)
  \xrightarrow{2}(dbac,bcda).
  \]
  The movers’ utilities change by \(6\to7,\ 4\to5,\ 5\to7,\ 4\to7\).
- Three agents, adjacent swaps, \(s=12312\), with the third bid fixed at \(ebdac\):
  \[
  (deacb,badec)\xrightarrow{2}(deacb,abdec)
  \xrightarrow{1}(edacb,abdec)\xrightarrow{2}(edacb,badec)
  \xrightarrow{1}(deacb,badec).
  \]
  The movers’ utilities change by \(6\to9,\ 7\to9,\ 5\to6,\ 7\to8\).

These controls use the source’s examples. The third utility row in Proposition 3.16 belongs to agent 3 despite its repeated subscript in v1. [Source, Propositions 3.11 and 3.16](https://arxiv.org/pdf/2610.23040v1)

## 4. Programs and wording in Section 7

**CORRECT — lines 105, 108–109, COMPUTED.** I ran `run_checks.sh` with a separate output directory. It exited successfully with `ALL OK` and both generated files matched their frozen counterparts. The direct graph counts agree after accounting for the normalized first order. The truthful-start maxima through eight items agree exactly. For nine items, specifying the stride and offset in the reproduction instructions would make the frozen sample unambiguous.

**GAP in the description of test coverage — lines 7, 107, repairable by wording.** Line 107 says the program checks the lemmas and first remark “literally.” In `check_proof.py`, lines 47–49 test the higher words for both agents, and lines 52–62 test the exchange, turn, edit and numerical gain. Lines 56–60 infer the direction from word length and use a sampled scalar gain. They do not separately assert that the larger family is the \(z\)-first one or compare both suffix bundles under both bids. Lines 61–62 infer \(y\) from the observed difference without computing the alternative first-turn experiment of lines 91–95. The comments at program lines 46 and 53 also use obsolete lemma numbers. `run_checks.sh`, line 5, starts at \(m=2\), omitting the vacuous smaller cases. Suggested wording is “checks the higher words, the edit and gain equations, and the exchanged items for every adjacent swap in the tested profiles.” The independent tests above cover the extra identities. This issue affects the description of the checks alone.

## 5. Prior work and limits of the search

**CORRECT — lines 11, 97, 101, 113 for the source identification and stated neighboring results.** Theorem 3.14 settles \(m=4\). Theorems 3.12–3.13 treat item-preserving swaps. **I found no immediate deduction of Theorem 1 or the conjecture from those results.** In particular, the difference between the two move restrictions persists on truthful-start best-response paths. [Source, Definitions 3.6–3.7 and Theorems 3.12–3.14](https://arxiv.org/pdf/2610.23040v1)

**PROVED example.** Take \(s=12121\), true orders \(abcde,bdace\), and values \(5,4,3,2,1\) in the respective true orders. Consider
\[
(abcde,bdace)\xrightarrow{1}(bacde,bdace)
\xrightarrow{2}(bacde,badce)\xrightarrow{1}(abcde,badce).
\]
The selected movers’ utilities before the three moves are \(9,6,8\). Their lists of utilities after each possible adjacent swap, in position order, are respectively
\[
(10,9,8,9),\quad(6,7,6,5),\quad(9,8,7,8).
\]
These follow by picking in order and were also recomputed directly. On the last move agent 1 demotes \(b\) and goes from \(\{b,c,e\}\) to \(\{a,c,e\}\), losing \(b\). Thus the item-preserving theorems cannot be applied step by step even in the source dynamics.

**SEARCH RECORD — 26 December 2026 JST.** I found no solution in the material I could inspect. Coverage was incomplete. I make no novelty claim.

- **Citations and author follow-up.** I searched by exact title, arXiv number, “cited by,” “iterated round robin,” “picking sequences,” “adjacent swaps,” two agents, convergence, cycles, best response, and finite improvement. I searched each of the six authors by full name for work after 16 October 2026, including arXiv and publication listings, and searched the available 47-paper local text collection for source and author matches. I identified a later paper by source authors on weighted satellite scheduling. Its weighted Round Robin heuristic does not resolve these dynamics. OpenAlex, Semantic Scholar and OpenCitations requests failed at DNS resolution. I could not establish a complete list of citing papers. [Source record](https://arxiv.org/abs/2610.23040) · [Later paper, arXiv:2610.34282](https://arxiv.org/abs/2610.34282)
- **DataCite.** The direct title query `titles.title:"iterated round robin"` returned zero records. Further API requests failed at DNS resolution. They covered the identifier, Round Robin with convergence, adjacent swaps or best response, picking sequences and sequential allocation with response or convergence terms, and `"He, Zixuan"` combined separately with the topic group and with the disjunction of Lucet, Surugue, Benabbou, Beynier, Maudet and Novaro. DataCite Commons web-index searches for the topic and both author combinations yielded no indexed match. The full API searches remain unverified. [DataCite Commons](https://commons.datacite.org/)
- **GitHub.** The requested `gh api` code search using GET and `q="2610.23040"` could not connect to `api.github.com`. The connected GitHub code search returned HTTP 429. I searched GitHub issues and pull requests by identifier and topic, including the requested unsolved-science issues and open-math-agents pull requests. I searched the local `upstream/main` statements, proofs and reductions of open-math-agents at `ee260937…`’s separately indexed project and checked the actual local upstream revision `382e5f7d…` by `git grep`. I also searched available local checkouts or tree listings for trureturing, kiwi-math-slopdrop, open-math-swarm and formal-papers-2025/2026. Several recursive tree listings were truncated. The two smaller repositories’ public landing pages had no match for `2610.23040` or `round robin`. These checks give partial coverage of repository contents. [Open Math Agents](https://github.com/lefttosolve2/open-math-agents) · [TrueTuring](https://github.com/the-omega-institute/trureturing) · [Unsolved Science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [Math](https://github.com/blakestone-x/math) · [AI math open problems](https://github.com/aomussi/ai-math-open-problems)
- **AFTD.** The inspected `docs/open-problems.md`, lines 30884–30897, lists OP-339 and marks `iterated_round_robin_two_agents_adjacent_swaps_converges` as a statement. Its source field says “Conjecture 3.14.” The v1 PDF numbers the four-item theorem **3.14** and the conjecture **3.15**. The draft uses the correct number. The local Lean material includes definitions of a restricted step and an adjacent swap and a lemma that a step strictly improves the mover’s utility. I found no proof of the general convergence statement there. [AFTD open-problem list](https://github.com/rainwangphy/aftd/blob/HEAD/docs/open-problems.md)

**Final assessment — PROVED.** The maximum-level argument, the change of exactly one indexed letter, and the acyclicity of the resulting word moves establish Theorem 1 and hence Conjecture 3.15. The computational evidence is independent of that conclusion. The remaining limitations concern the description of the test coverage and the completeness of the literature search.
