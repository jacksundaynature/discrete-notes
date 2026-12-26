# ANS-993 — Referee report on AMR-2026-169, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a first draft of [AMR-2026-169](../papers/s-club-cluster-edge-deletion-fvs/paper.md), which it calls v1; the published text is version 1 too, but the line numbers refer to the draft. The repairs were made afterwards and not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `9faf661c5b030183d206345ee1df3860ec7fffda7dd004aafe66f85263335531`.

**Theorem 1 is CORRECT. I withdraw no claim from ANS-927.** The reduction proves W[1]-hardness for feedback vertex set number alone, with \(s\) and \(k\) part of the input. I found one false intermediate statement in the proof of Lemma 2, concerning roots in the **same** group. The diagonal hub supplies the required upper bound, so a local edit repairs the proof. Section 5 also overstates what the random-deletion test checks. I reproduced all 43 result lines and independently checked the stronger condition on the recorded random trials.

The request gives the wrong source identifier. Figure 1 and Theorem 3.1 are in Ajinkya Gaikwad’s **arXiv:2510.07065v5**, as cited in the report. **arXiv:2612.35164v1** is the separate paper by Feng, Xiao and Tian. The unversioned Gaikwad PDF identifies itself as v5 on page 1. [Gaikwad, v5](https://arxiv.org/pdf/2510.07065) · [Feng, Xiao and Tian, v1](https://arxiv.org/abs/2612.35164)

All paper line numbers below refer to frozen `paper.md`. The SHA-256 of `SHA256SUMS` begins `cb3df723`, and all eight entries verified. The paper’s own SHA-256 begins `163cc506`.

## 1. PROVED — Reduction and theorem

### Lines 9, 13, 17–19, 23 — CORRECT on the problem and parameter

The diameter condition is internal to each component after deletion. Both numerical inputs may vary. The reduction sets \(s=16n\) and \(k=K\), and only the feedback vertex set number must be bounded in terms of \(r\).

For completeness, start with parameterized Clique on a simple graph, make \(r\) colour copies of its vertex set, and join vertices in different copies exactly when their originals are adjacent. A colourful clique uses distinct originals because there are no loops. The converse follows by assigning the clique vertices to the copies. For \(r\ge2\), padding with isolated vertices preserves the answer. The cases \(r<2\) are trivial. This also gives a direct justification for line 23 using the standard W[1]-hardness of Clique.

The complexity consequence on line 17 holds on these polynomially encoded instances even if the running-time expression uses graph size alone. For the general problem one may write \(|I|^{O(1)}\) to include reading the integers.

### Lines 27–36 — CORRECT, Lemma 1

A colourful clique gives \(M[(a_i+1)+(n-a_i)]=(n+1)M\) threshold items per colour and \(p\) edge items. All of them are mutually compatible.

For the converse, take a compatible set of size at least \(Q\). With the empty-group convention \(-1\), the two maxima satisfy \(x_i+y_i\le n-1\) even when a group is empty. The threshold contribution of colour \(i\) is at most \(M(x_i+y_i+2)\). One unit of slack in any colour would give at most
\[
r(n+1)M-M+m=Q-(2p+1)<Q.
\]
Thus \(x_i+y_i=n-1\) for every colour. Neither group can be empty, since the other maximum would have to equal \(n\). Each selected edge incident with colour \(i\) has endpoint \(a\) satisfying \(x_i\le a\le n-1-y_i=x_i\). There are at least \(p\) selected edges and at most one per colour pair by simplicity. This proves the clique claim, including the cases \(m<p\) and \(m=0\).

Line 36 would read more precisely with “Conversely let \(S\) be pairwise compatible **of size at least \(Q\)**” at the start. The size hypothesis is implicit in the lemma and used later in the paragraph.

### Lines 40–63 — CORRECT, construction and lengths

There are \(2r+1\) groups and \(P=\binom{2r+2}{2}\) unordered group pairs with repetition. Even when \(E_*\) is empty, its named hubs receive links from every root.

The lengths \(2n+t,2n+u\) lie in \([2n,3n-1]\). The lengths \(n+1+u,2n-a,n+1+a\) lie in \([n+1,2n]\). In particular,
\[
2n-(n-1-a)=n+1+a.
\]
The two missing-colour substitutions both give length \(n+1\) on the edge side. Other named constant lengths are \(2n\), and default links and the \(K+1\) routes to \(h_0\) have length \(3n\) each. A root-to-root route through \(h_0\) therefore costs \(6n\).

The budget satisfies
\[
K=[r(n-1)+1]m+r(n-1)(p+1)-p\ge 3.
\]
Fresh interiors and lengths at least two ensure simplicity even for the repeated routes. Every root reaches \(h_0\), every pair hub reaches a root, and all other vertices lie on the specified paths. Thus \(G\) is connected.

### Lines 65–67 — CORRECT, Lemma 2. WRONG, one uniqueness sentence in line 67

The sentence “So only the hub \(h_{AB}\) of the two roots' own groups can give \(\le4n\)” fails when the groups coincide. Take \(r=n=2\), \(m=0\), and two distinct copies of \(R_i(0)\). Their links to \(h_{L_iR_i}\) cost \(3\) each, so this hub gives \(6<8=4n\). The diagonal hub \(h_{R_iR_i}\) gives \(8\). Even the assertion that the same-group distance is always exactly \(4n\) would be false.

**Repair.** First settle equal groups by the \(4n\) route through \(h_{AA}\). Begin the uniqueness argument with “Now suppose \(A\ne B\).” The following covers every path type.

A shortest path between distinct roots is simple, avoids pendant tails, and traverses complete links because their internal vertices have degree two. The resulting walk alternates between roots and hubs. It uses a positive even number of links. Four or more cost at least \(4(n+1)>4n\). Two via \(h_0\) cost \(6n\). For distinct groups any other pair hub except \(h_{AB}\) charges at least \(3n+(n+1)>4n\). At the intended hub the comparisons are as follows.

| Root types | Length of the indicated route | Condition for length \(\le4n\) |
|---|---:|---|
| Same group, including two edge items | \(4n\) via the diagonal | Always |
| Thresholds of different colours | \(4n\) | Always |
| \(L_i(t),R_i(u)\) | \(3n+1+t+u\) | \(t+u\le n-1\) |
| \(L_i(t),e\) incident at \(a\) | \(4n+t-a\) | \(t\le a\) |
| \(R_i(u),e\) incident at \(a\) | \(3n+1+u+a\) | \(u\le n-1-a\) |
| Threshold of level \(v\), edge missing its colour | \(3n+1+v\) | Always |

The same-group row only needs an upper bound. Each tip has a unique way out along its \(6n\)-edge tail, hence the distance between distinct tips equals the root distance plus \(12n\). This proves both equivalences.

### Lines 69–71 — CORRECT, Lemma 3 forward

Deleting the first edge of each unwanted tail costs exactly \(N-Q=K\). Each detached path has \(6n\) vertices and diameter \(6n-1\). All core edges survive, and every core vertex, including a pair hub, is within \(3n\) of some root. Hence the maximum distance to \(h_0\) is at most \(6n\) in the core and \(9n\) on a kept tail. This bounds core–core distances by \(12n\) and tail–core distances by \(15n\). On one tail the bound is \(6n\). Between distinct kept tails the surviving core route gives at most \(6n+4n+6n=16n\). This covers internal vertices of all paths as well as their endpoints.

### Line 73 — CORRECT, Lemma 3 backward

For each fixed root the \(K+1\) paths to \(h_0\) have disjoint edge sets. Any \(F\) of size at most \(K\) therefore leaves a complete route for every root. This argument applies simultaneously to all roots. Sharing \(h_0\) costs no edges.

The \(N\) tails have disjoint edge sets. At least \(N-|F|\ge Q\) are completely intact, and their tips belong to the component containing \(h_0\). For any two such tips,
\[
d_G(b_z,b_{z'})\le d_{G-F}(b_z,b_{z'})\le16n.
\]
Choose any \(Q\) of them and apply Lemmas 2 and 1. No assumption on the positions of the cuts is required. The reverse implication uses connectivity to \(h_0\) and the metric in the original graph. It needs no upper bound on all remaining core distances after arbitrary deletions.

### Lines 75–81 — CORRECT, Lemma 4 and Theorem 1

Removing all \(P+1\) hubs leaves one tree per root. All link remnants are private stubs meeting only at that root, and its own tail is a further branch. The exhibited set can be supplied with the instance. The minimum feedback vertex set number is at most its size, which depends only on \(r\). An algorithm whose parameter is the size of the supplied set is covered as well.

Each root contributes at most \(3n(P+K+1)+6n\) edges, with at most that many new vertices. Adding the roots and hubs gives the stated \(O(Nn(r^2+K))\) bound. The graph can be generated in polynomial time from an explicit input. Even for fixed \(r=2\) and \(m=0\), \(s=16n\) and \(K=4(n-1)-1\) grow without bound. The theorem makes no fixed-\(s\) or fixed-\(k\) hardness assertion.

For line 81, the subgraph consisting of the \(h_0\)-routes has cycle rank exactly \(NK\). For each root one can retain one reference route and pair each of its \(K\) other routes with that reference. Each resulting cycle has a private edge. Including pair hubs, the connected graph has cycle rank \(NK+P(N-1)\), by suppressing subdivisions and ignoring tails. Thus the feedback edge set number is unbounded already at fixed \(r\).

### Lines 5 and 85 — WRONG on the claimed sharpening, CORRECT on the bound

Line 5 says “including a sharper forward-direction bound”. ANS-927 lines 122–126 already give \(12n\) and \(15n\), as line 85 itself recognizes. Delete the parenthetical or describe the explicit preservation of core routes. The formulas at lines 49–54 agree with ANS-927 lines 91–99.

## 2. PROVED and source-checked — Earlier construction and scope

### Lines 9, 13, 15, 87–89 — CORRECT on the question and the obstruction in Theorem 3.1

Gaikwad’s Figure 1 on p. 8 marks feedback vertex set and modular width open. Section 8 on p. 47 also lists feedback edge set. Theorem 3.1 on p. 10 states pathwidth hardness. The source parameter in that reduction is the input vertex cover number. [Figure 1](https://arxiv.org/pdf/2510.07065#page=8) · [Theorem 3.1 and construction](https://arxiv.org/pdf/2510.07065#page=10) · [Future directions](https://arxiv.org/pdf/2510.07065#page=47)

An explicit family proves the obstruction. Take a unit-weight star with \(d\) leaves and outdegree bound \(1\). Its vertex cover number is \(1\). For each leaf the independent-set gadget has a reinforced path between its first two consecutive \(X\)-vertices. Its length is \(\alpha\ge2\), and \(k'=2d\). At the first augmented segment choose two of the \(k'+1\) internally disjoint length-two paths. They form a 4-cycle. The \(d\) gadgets give \(d\) vertex-disjoint cycles, so the output feedback vertex set number is at least \(d\). The displayed construction cannot give the requested parameter bound. [Gaikwad, pp. 11–13](https://arxiv.org/pdf/2510.07065#page=11)

**GAP, line 89.** The phrase “the only change needed to keep fvs bounded” suggests that rerouting alone converts the source reduction. The report proves a different reduction with a new source problem, selection rule and distance construction. Delete “the only change needed to keep fvs bounded”. The disjoint-cycle argument and the description of \(h_0\) suffice.

**WRONG as quotation locators, lines 13 and 15.** The wording on line 13 is in the **abstract**, with an equivalent formulation in §1. Section 8 is headed “Conclusion and Open Problems” and its closing paragraph is headed “Future directions.” The line 15 sentence and Figure 1 attribution are substantively accurate. [Gaikwad, abstract and §1](https://arxiv.org/pdf/2510.07065#page=1) · [Section 8](https://arxiv.org/pdf/2510.07065#page=46)

### Lines 9, 19, 81, 91, 117 — CORRECT on the reduction’s scope. GAP on unrestricted current-status wording

The \(6n\)-edge tail contains a path on \(6n+1\) vertices. A graph of treedepth \(d\) has no path on more than \(2^d-1\) vertices, by removing the top vertex of a witnessing tree and applying induction to the two possible subpaths. Thus the treedepth is at least \(\lceil\log_2(6n+2)\rceil\). One edge from each disjoint tail gives a matching of size \(N\). The treedepth and vertex cover comparisons on line 91 follow. The earlier algorithm of Montecchiani et al. uses \(s+\mathrm{tw}\), and here \(s\) grows. [Gaikwad, Theorem 4.1](https://arxiv.org/pdf/2510.07065#page=22) · [Montecchiani et al.](https://arxiv.org/abs/2205.10834)

The feedback edge set obstruction is proved above. Modular width is also unbounded in this family. A tail induces \(P_{6n+1}\), and a path on at least four vertices is prime for modular decomposition. Indeed, a proper module of size at least two has an outside neighbour adjacent to all of it, so it must consist of the two neighbours of one internal vertex. At least one of the two has another neighbour distinguishing them. Restricting a modular decomposition to an induced subgraph cannot increase its width. Thus neither parameter is bounded in terms of \(r\).

The source supports “left open by Gaikwad” for both parameters. I found no contrary resolution in targeted web and arXiv searches on 2026-12-26 JST for the problem name with “feedback edge set”, “feedback edge number”, “cyclomatic number”, “modular width”, “modular-width” and “feedback vertex set”. The unqualified “remain open” in lines 9 and 19 goes beyond what the proof or a limited search establishes. Suggested wording: “Gaikwad also asked about feedback edge set number and modular width. This reduction leaves both questions unresolved.” The search history in line 117 is the authors’ account. I did not independently reproduce that entire search.

### Lines 93, 117, 121–124 — CORRECT with two citation repairs

- **GAP, line 93.** Gaikwad’s Theorem 5.2 gives the vertex-cover kernel lower bound **unless \(\mathrm{NP}\subseteq\mathrm{coNP}/\mathrm{poly}\)**, even for \(s=2\). Restore the qualification. The journal metadata agree with the publisher. Attribute theorem numbers and Figure 1 specifically to arXiv v5. I checked the journal preview only. [Gaikwad, Theorem 5.2](https://arxiv.org/pdf/2510.07065#page=33) · [JCSS article 103820](https://www.sciencedirect.com/science/article/pii/S0022000026000668)
- **CORRECT, lines 93, 117 and 123.** Feng, Xiao and Tian cite the vertex-cover result in §1 and reference [9]. Their §6.5 explicitly draws the lower-bound consequence for the combined parameter \(s+k\). The restriction to \(s=2\) suffices for this kernel consequence. It gives no classification for the two structural parameters under review. [Feng, Xiao and Tian, §§1 and 6.5](https://arxiv.org/html/2612.35164v1)
- **WRONG, line 122.** The second author is **G. Ortali**, and the third is **T. Piselli**. The report prints “G. Ortali, T. Piselli” in the frozen text only if those spellings are present. The actual frozen line reads **“G. Ortali, T. Piselli”** with the surnames rendered in the supplied file as **“G. Ortali, T. Piselli”**. The authoritative full author list is Fabrizio Montecchiani, Giacomo Ortali, Tommaso Piselli and Alessandra Tappini. [arXiv record](https://arxiv.org/abs/2205.10834)
- **CORRECT, line 124, mathematical starting point.** The reduction from Clique above supplies the equal-part restriction independently. I did not verify a particular page of the book cited from memory.

## 3. COMPUTED — Frozen programs, logs and controls

I compiled the frozen C++ source in the working directory and reran all commands in `README.md` lines 5–8 using copies of both programs. All **43 non-timestamp lines** matched exactly. The four logs contain 5, 12, 20 and 6 result lines respectively.

| Paper lines | Verdict | Reproduced result |
|---|---|---|
| 97, 101 | **CORRECT** for S, D, F, W | `all22.log:2` covers all 16 inputs, 15 forward checks, maximum 8,248 vertices, zero failures. |
| 102 | **CORRECT** | `sample32.log:2–13` gives 12 draws, 5 yes, 7 no, \(3\le m\le6\), maximum 38,999 vertices. All 5 exact forward checks passed. |
| 103 | **CORRECT** as a sampling range | `sample_more.log:14–21` gives 8 yes draws, 7 distinct labelled inputs. The generator allowed \(1\le m\le7\), the observed range was \(1\le m\le6\). Maximum 43,744 vertices. All 8 exact forward checks passed. |
| 104 | **CORRECT** | `selection.log:2,4,6` gives 16, 512 and 4,096 inputs, with 15, 511 and 2,397 yes instances. Zero failures. |
| 110–111 | **CORRECT** for the recorded controls | `all22.log:3,5` gives 16 metric failures and three positive tip tests for each shortened construction. |
| 112 | **CORRECT** | `all22.log:4` gives zero flow failures. `sample_more.log:2–7` gives one failure, at \(m=6,K=33\). |
| 113 | **CORRECT** | `selection.log:3,5,7` gives 0, 0 and 613 failures with \(M=1\). |

**Program audit.** `reduction.py:16–115` implements the lengths, multiplicities, fresh interiors and tails. Lines 135–163 enumerate cliques and maximize compatible weight by branching on types. Identical copies can all be added whenever one is selected. Lines 165–192 compare all distinct tip pairs and construct the forward cuts. `graphcheck.cpp:10–21` computes the maximum finite distance by BFS from every vertex when the diameter flag is set. Lines 23–37 implement capped unit flow with a signed flow per undirected edge. The residual test permits cancellation. The extra `single` and `msmall` samples run with diameter flag zero, so their `forward=True` entries certify the budget and kept-tip test only. The ordinary rows claiming exact diameters use flag one.

### Line 97 — WRONG on the minimum budget and GAP on test A

**WRONG.** “\(K\ge4\)” fails for \(r=n=2,m=0\). Here \(p=1,M=2,N=16,Q=13,K=3\). This is the no-clique instance in `all22.log`. The general minimum is 3. Replace the exhaustive-search sentence by “We did not enumerate all deletion sets.”

**GAP.** The phrase “never leave \(Q\) tips in one component pairwise within \(16n\)” describes an existential subset test. `reduction.py:193–206` groups tips by connected component, picks one largest group, and requires **every pair in that group** to pass. It can miss a qualifying subset. The output name `adversarial_solutions` also overstates what a positive test certifies. A checks tip distances without computing all component diameters.

There is a concrete counterexample to equivalence of the two tests. In the `rshort` control on the empty \(r=n=2\) instance, cut the link from one \(L_1(1)\) root to \(h_{L_1R_1}\) and cut one edge on each of two different \(h_0\)-routes of another root. All 16 tips remain connected. The affected root loses its short comparison route to the two \(R_1(1)\) copies. All other pairs still have their own comparison routes of length at most 8 between roots. Omitting the affected tip leaves 15 mutually close tips, exceeding \(Q=13\), while the program’s all-pairs test fails. Independent BFS found exactly two offending pairs.

**Repair.** Describe A as testing whether a largest tip component has at least \(Q\) tips and all of its tips are mutually within \(16n\). For a direct check of the reverse proof, track the untouched tails, verify joint connectivity to \(h_0\), and on no-instances exhibit a pair of intact tips farther than \(16n\). This avoids a subset search.

### Independent computations from the definitions

I implemented a separate selection check by enumerating subsets \(B\) of available edge items. Let \(w_i(B)\) be the range of the endpoints of \(B\) in colour \(i\), zero for an absent colour. For a represented colour the greatest allowable left and right levels are \(\min a\) and \(n-1-\max a\). For an absent colour any complementary maxima attain the full threshold capacity. Thus the exact optimum is
\[
r(n+1)M+\max_{B\subseteq E}\left(|B|-M\sum_i w_i(B)\right).
\]
This formula is **PROVED** by filling every allowed level with all copies. Maximizing over edge subsets and comparing with direct enumeration of colour choices is **COMPUTED**. Across all \(16+512+4096=4624\) labelled inputs in line 104, I obtained zero discrepancies for the stated \(M\), and exactly \(0,0,613\) for \(M=1\). The first failing graph in `selection.log:7` has all four edges between two colours and one edge to the third, with no triangle. Taking all five edges loses two threshold items at unit multiplicity, reaching \(Q=12\).

I also independently built subdivided graphs, replayed the deletion draws, and ran BFS from the intact tips. The ordinary construction had **17 no-instance trials** in total, three for the empty two-colour input and fourteen for the seven no-clique draws in `sample32.log`. Every trial left at least \(Q\) intact tips connected to \(h_0\) and at least one pair farther than \(16n\). For the empty input the three intact-tip counts were \(16,16,15\), with eight distant pairs in each trial. Each shortened control gave the same intact-tip counts and zero distant pairs in all three trials. These computations verify the stronger interpretation for those particular draws.

### Lines 106–113 — PROVED explanations of the controls

- **CORRECT, line 110.** At length \(2n\), going through \(h_0\) gives every root pair a route of length \(4n\). The incompatible \(L_i(n-1),R_i(n-1)\) pair exists in every input.
- **CORRECT, line 111.** At length \(n+u\), the comparison becomes \(t+u\le n\). The pair \(t=n-1,u=1\) now passes in every input. For \(n=2,m=0\) all comparisons pass in the intact graph.
- **CORRECT, line 112.** With a single common-hub path, root-to-\(h_0\) edge connectivity is exactly \(P+1\) when \(N-1\ge P\). Use the direct path and one route through each pair hub to a different auxiliary root and then to \(h_0\). The cut around the root and its tail has size \(P+1\). For \(r=n=2\), \(P=15,N\ge16,K=3+3m\le15\). For \(r=3,n=2,m=6\), \(P=28\), so connectivity is \(29<34\). Failure of F shows loss of the stated guarantee. It does not by itself exhibit a false yes-instance.
- **CORRECT, line 113.** The unit-multiplicity control can trade threshold losses for extra edges, as the five-edge example shows. For \(r=2\), a single input edge already gives a clique, and the empty graph cannot supply the extra item required by \(p=1\).

## 4. Disposition

**CORRECT — Theorem 1, Lemmas 1–4, and the distinction from Gaikwad’s pathwidth construction.** Repair the same-group sentence at line 67, the computation description at line 97, and the source and attribution details above. The proof for arbitrary deletion sets stands independently of the experiments.
