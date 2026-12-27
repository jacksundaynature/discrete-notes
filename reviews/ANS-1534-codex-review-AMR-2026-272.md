# Independent referee report — Exact cop and round counts for directional localization on nearly complete bipartite graphs, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-272](../papers/directional-localization-rounds/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the classification and independently checked the bounded-round calculations. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `6de5dcbe2a8fe184a9522c39ee49b67e13231542799064b5e7577658e206e3f5`.

CORRECT

**PROVED — CORRECT overall.** The theorem in `paper.md:29–42` holds for every \(k\ge 2\) and every allowed choice of class sizes. The round lower bounds cover adaptive strategies. The direct construction answers Question 6.2 affirmatively for every \(k\ge 3\). The Cartesian product argument also works, and the graphs in the classification are Cartesian-prime.

**COMPUTED — CORRECT.** My independent program reproduced all 56 territory rows, covering 719,078 indexed probe cases, and all 15 round-count rows. I also solved the unrestricted-duration game on 20 instances by iterating to a fixed point or a win. Both supplied programs reproduced their saved outputs byte for byte.

**OPEN — Outside the classification.** The minimum order among all tight graphs of a given degeneracy is undetermined by this argument. The minimality claim at `paper.md:42` is correctly restricted to the stated family.

## 1. Source, rules and abstract

**PROVED — CORRECT, `paper.md:13–25, 98, 104`.** I read the source PDF, including the formal response rule on printed p. 3, the two feedback models on p. 4, the degeneracy condition and Theorem 3.1 on p. 9, the discussion on p. 10, Theorem 3.8 on p. 13 and Question 6.2 on p. 29. I compared the question text directly, joining the line break. The quotation matches. The source uses “maximum” for the admissible \(k\), although every larger integer also qualifies. The least admissible \(k\) equals \(\max_{J\ne\varnothing}\delta(J)\), since \(k\) must dominate every such minimum degree. The source’s ordering proof and discussion of tightness agree with this reading. [Jones and Kinnersley, *The directional localization game on graphs*](https://arxiv.org/pdf/2609.01745)

The source first restricts the answer to a nonempty subset of the closed neighborhood, with the probe itself present exactly on a hit. Partial feedback then requires a singleton. For a miss, a neighbor \(w\) of \(p\) lies on a shortest path to \(v\) exactly when \(d(w,v)=d(p,v)-1\). This justifies the draft’s rule even though the partial-feedback paragraph read in isolation says only that the answer lies on a shortest path. The simultaneous probes, shared information, stay-or-move rule, bounded guarantee and anticipation of cop play all agree. The draft specifies its finite simple setting explicitly and defines the round optimization separately. [Source, pp. 3–4](https://arxiv.org/pdf/2609.01745#page=3)

**PROVED — CORRECT, `paper.md:1–9, 25, 31–42, 86`.** The abstract’s counts are at the minimum winning team size, as specified on line 25. With \(k\) fixed, the number of distinct omissions suffices, independently of multiplicities. The three-omission construction, product existence statement and exclusion of nontrivial Cartesian products all follow below. The abstract makes no global order-minimality claim.

## 2. Family and exact values

**PROVED — CORRECT, `paper.md:29–42`.** There are \(k+1\) possible neighbors for each added vertex, so degree \(k\) means precisely one omission. The core and \(A\) induce \(K_{k+1,k}\), witnessing minimum degree \(k\) in a connected subgraph. Each added vertex attaches to this subgraph. Removing all added vertices, then \(A\), then \(U\), gives remaining degrees at deletion of \(k,k,0\), respectively. For any nonempty subgraph, its earliest deleted vertex has degree at most \(k\) in that subgraph. This proves connectedness and exact degeneracy.

The values I obtain are

| Number \(s\) of nonempty classes | Minimum cops | Minimum worst-case rounds at that size |
|---|---:|---:|
| 0 | \(k\) | 1 |
| 1 | \(k\) | 2 |
| 2 | \(k\) | 3 |
| \(3\le s\le k+1\) | \(k+1\) | 1 |

For the ten-vertex example, take \(A=\{a_1,a_2,a_3,a_4\}\), \(U=\{u_1,u_2,u_3\}\) and \(b_1,b_2,b_3\). Each \(u_j\) sees all of \(A\), while the three added neighborhoods are \(\{a_2,a_3,a_4\}\), \(\{a_1,a_3,a_4\}\), and \(\{a_1,a_2,a_4\}\). These are all edges. The proof below gives degeneracy three and four cops in one round. In general the order is \(2k+1+\sum_i|F_i|\). Tightness requires \(s\ge3\), so the least order in the family is \(2k+4\), attained by three singleton classes.

## 3. Lower bounds and compatible histories

**PROVED — CORRECT, `paper.md:46–54, 60`.** Given a fixed transcript, let \(R\) contain exactly the endpoints of compatible walks before probing. Intersecting \(R\) with the legal target set of each answer gives exactly the possible endpoints after probing. Every surviving endpoint has a witnessing past, and all the answers are legal together there because they concern the same target and each probe permits its own choice. The subsequent territory is the union of the closed neighborhoods of those endpoints. Staying ensures that movement cannot turn ambiguity into uniqueness.

For a fixed adaptive cop strategy, each constructed reply prefix fixes its own probe history. Every finite prefix has a witnessing walk by the preceding update. Attach the finite walks matching the prescribed replies to a common root, ordered by extension. The root has descendants at unbounded depths. Finitely many children at each node imply that some child still has descendants at unbounded depths. Iteration gives a single infinite walk, including its initial position. This resolves the potential dependence of the initial choice on later probes under the source’s foreknowledge convention. For the bounded-round lower bounds, a finite witnessing walk already suffices.

**PROVED — CORRECT, `paper.md:48–56`.** The equality \(S_h=V\setminus F_h=A\cup N(a_h)\) holds even if \(F_h\) is empty. Suppose \(S_h\subseteq R\). If some \(u\in U\) is unprobed, forbid the indices of probed \(A\)-vertices and the omitted indices of probed noncore \(B\)-vertices. Each probe forbids at most one index. At most \(k\) probes leave some \(i\) among \(k+1\) indices. Then \(a_i\) is unprobed and adjacent to every probed \(B\)-vertex.

For each probed \(a\in A\), the reply \(u\) is direct for \(u\) and starts \(a,u,a_i\) for \(a_i\). For each probed \(b\in B\), the reply \(a_i\) is direct for \(a_i\) and starts \(b,a_i,u\) for \(u\). The two-edge paths have distinct endpoints in one independent part, hence are shortest. Both targets belong to every \(S_h\). Their closed neighborhoods have union \(A\cup N(a_i)=S_i\). This works for every multiplicity, including no added vertices, and always applies to at most \(k-1\) cops.

**PROVED — CORRECT, `paper.md:58–60`.** Covering \(U\) with at most \(k\) probes forces precisely one probe per core vertex. For \(s\ge3\), discarding index \(h\) leaves at least two distinct nonempty classes. Take \(b_i,b_j\) there. Every core probe can return \(a_h\) for all of \(a_h,b_i,b_j\), since the last two targets are distinct from the probe and have distance two through \(a_h\). All three are in \(S_h\). The two added vertices together see all of \(A\), and \(a_h\) sees \(B\setminus F_h\). Movement therefore restores \(S_h\). In particular the boundary \(k=2,s=3\) works when precisely two classes remain available after discarding \(h\).

These arguments defeat \(k-1\) cops throughout the family and \(k\) cops for \(s\ge3\). Repeated probes can receive duplicate replies, so repetition creates no exception.

## 4. Winning schedules and their optimality

**PROVED — CORRECT, `paper.md:64–68`.** Probing all of \(A\) either hits or gives at least \(k\) forced copies of the target in \(B\), with at most one other entry. Since \(k\ge2\), only the target can occur twice or more. For \(s\le2\), \(a_3\) exists and sees all of \(B\). Each of \(P_1,P_2\) includes it, and a probe there returns the target itself for every target in \(B\). A hit at any probed vertex is recognizable. If \(s=0\), probing \(U\) hits every possible \(B\)-target and directly names each \(A\)-target. At least one round is necessary because the initial graph has multiple vertices.

**PROVED — CORRECT, `paper.md:69, 72`.** With one class, probing \(U\) hits every core target. Only \(a_1\) can give the constant \(a_1\) word, since \(F_1\) misses \(a_1\) and every other \(A\)-target forces its own name. An unresolved location therefore lies in \((A\setminus\{a_1\})\cup F_1\). Its closed neighborhood excludes \(a_1\), so \(P_1\) resolves the next round. For any \(s\ge1\), the first batch \(U\) admits the common constant answer \(a_2\) for \(a_2\) and any \(b\in F_1\). Every other first batch of at most \(k\) probes misses a core vertex and admits the pair from Section 3. This proves the two-round lower bound whenever used.

**PROVED — CORRECT, `paper.md:70`.** For \(s=2\), each \(b\in F_1\) forces the constant word \(b\) on \(P_1\). The probe at \(a_3\) distinguishes it from every other \(B\)-target. The only unprobed \(A\)-target is \(a_1\), at distance two from \(a_3\), and \(b\) is not adjacent to \(a_1\). Thus this word identifies \(b\). An unresolved first round leaves a subset of \(\{a_1\}\cup U\cup F_2\). No vertex in this set lies in or can move to \(F_1\).

Probing \(U\) next hits core targets. A constant \(a_2\) now identifies \(a_2\), since the only possible noncore \(B\)-targets belong to \(F_2\). The remaining unresolved positions are contained in \((A\setminus\{a_2\})\cup F_2\), whose closed neighborhood excludes \(a_2\). Thus \(P_2\) suffices. To see explicitly how \(F_1\) can return, answer \(P_1\) constantly with \(u\in U\) for \(u,a_1\). After movement all of \(A\) and \(F_2\) are possible. Answer \(U\) constantly with \(a_3\) for \(a_3\) and any \(b_2\in F_2\). From \(a_3\) the robber can move to any \(b_1\in F_1\). The final probe at \(a_3\) still distinguishes these vertices.

**PROVED — CORRECT, `paper.md:72–74`.** After an ordinary first batch the robber can restore \(S_i\). An ordinary second batch admits the same pair argument. Against \(U\) in round two, choose \(j\in\{1,2\}\setminus\{i\}\). Both \(a_i\) and any \(b_j\in F_j\) belong to \(S_i\) and allow the constant answer \(a_i\). If the first batch is \(U\), the constant \(a_3\) word keeps \(a_3\) and both classes. The classes together see all of \(A\), while \(a_3\) sees all of \(B\), restoring the full graph. Line 72 then defeats any second batch. This covers the second batch chosen in response to the actual first word, proving the adaptive lower bound.

## 5. Source theorems, product and factorization

**PROVED — CORRECT, `paper.md:78–84, 104–105`.** The cited issue records the edges \(va,aw,vb,bw,vc,cw,xa,ay,xb,bz,yc,cz\). Hence \(v,w\) are universal to \(\{a,b,c\}\) and \(x,y,z\) miss \(c,b,a\), respectively. This is the \(k=2,s=3\) singleton example \(H\), so the preceding proof gives \(\zeta_d(H)=3\). The issue discusses the product route conditionally. The source caption asserts the base equality, and its Theorem 3.8 states the lower bound with minimum degrees for nonempty connected factors. [Public discussion, issue 27299](https://github.com/the-omega-institute/trureturing/issues/27299) · [Source, p. 10](https://arxiv.org/pdf/2609.01745#page=10) · [Source, p. 13](https://arxiv.org/pdf/2609.01745#page=13)

For \(k\ge3\), the cube \(D\) has degree \(k-2\), is connected by bit flips and is bipartite by parity. The product is connected by moving in each coordinate in turn and bipartite by adding the two part colors modulo two. Degrees add, giving minimum degree \(k\). Deleting the \(D\)-layers in the deletion order of \(H\) leaves at most \(k-2\) neighbors inside the current layer and at most two outside at each deletion. Thus the degeneracy is exactly \(k\). Theorem 3.8 gives \((k-2)+3=k+1\) as a lower bound, and Theorem 3.1 gives \(k+1\) as an upper bound.

I also derived the needed product lower bound directly. This avoids any dependence on a round-zero territory convention in the source proof. Maintain a possible set containing
\[
N_{D\square H}[\{x\}\times W],
\qquad |W|\ge2,\qquad N_H[W]\supseteq S_h
\]
for some \(x,h\). Initially take \(W=V(H)\). If some \(y\in N_D[x]\) is absent from the first coordinates of the probes, answer each \((p,q)\) by stepping in \(D\) toward \(y\), keeping \(q\) fixed. Distances add, so every member of \(\{y\}\times W\) survives. Its closed neighborhood restores the invariant at \(y\).

Otherwise all \(k-2\) neighbors of \(x\) occur, leaving at most two of the \(k\) probes at first coordinate \(x\). The layer at \(x\) contains \(\{x\}\times S_h\) among the possible positions. Use Section 3 on \(H\) for those at most two probes, obtaining \(W'\) of size at least two with \(N_H[W']\supseteq S_{h'}\). Answer all other probes by a step toward \(x\) in \(D\). This retains \(\{x\}\times W'\), restoring the invariant after movement. The compatible-walk argument applies again. This proves the required evasion with \(k\) cops even for \(D=K_2\).

For completeness, reverse the deletion order to give each vertex at most \(k\) earlier neighbors. Probe a base and all its earlier neighbors. On an unresolved round, if the base points forward, use that returned vertex as the next base. Its distance to the robber after movement is at most the old distance. If the base points backward, the indicated vertex was probed and missed, so its own reply goes a second step toward the robber. Use this second reply as base, decreasing the distance after movement by at least one. A run of forward steps has length at most \(|V|-1\), and the initial distance is bounded by the diameter. This supplies the bounded upper bound used in the product argument. [Source, Theorem 3.1, pp. 9–10](https://arxiv.org/pdf/2609.01745#page=9)

**PROVED — CORRECT, `paper.md:86`.** Every core vertex reaches \(A\) in one step and every other \(B\)-vertex in two. In a nontrivial two-factor Cartesian decomposition, both factors are connected by projection and bipartite by taking layers. Distances add because any path must make the required moves in each factor, and concatenating shortest paths attains the sum. If either coordinate of the core vertex had eccentricity at least two, pair a vertex at distance two there with a neighbor in the other factor. This contradicts eccentricity at most two. Both coordinates are therefore universal. Bipartiteness makes each factor a star, including the possibility \(K_2\). A pair of leaves has degree two, so the family’s minimum degree \(k\ge2\) forces \(k=2\). The two center degrees sum to \(k+1=3\), forcing \(K_2\square P_3\). It has \(2\cdot3=6\) vertices and \(1\cdot3+2\cdot2=7\) edges. At order six the family requires \(k=2\) and one added vertex, giving \(3\cdot2+2=8\) edges. This excludes all nontrivial factorizations, since more factors could be grouped into two.

## 6. Programs, outputs and controls

**COMPUTED — CORRECT, `paper.md:90–94`, `output/territories.txt:2–57`, `output/rounds.txt:2–16`.** I wrote `referee.py` before reading the supplied implementations. I used breadth-first distances from every vertex. For each probe \(p\) and neighbor \(w\), I formed the mask of targets \(v\) satisfying \(d(w,v)<d(p,v)\). Across an edge this is precisely a one-unit decrease. I intersected masks successively, retaining inclusion-maximal ambiguous sets. Hits give singletons. If \(X\subseteq Y\), then \(X\cap R\subseteq Y\cap R\) and \(N[X]\subseteq N[Y]\). Thus pruning subsets preserves the existence of a restoring answer. It also preserves worst-case cop search, since every strategy winning from a larger territory wins from any subset by ignoring the extra information.

For each tested graph I searched for **any** restoring answer for every indexed state and probe set. The 56 rows matched exactly, including 719,078 cases and 60 failures of restoration, all at the expected controls. For \(k=3\) and three singleton classes, the three-cop count is \(4\binom{10}{3}=480\), with zero failures (`output/territories.txt:19`). The ranges were \(2\le k\le6\) with zero through three singleton classes and all \(k+1\) singleton classes, \(2\le k\le4\) with all \(k+1\) classes of size two, and \(k=3\) with sizes \((1,2,3)\). Coincident parameter choices were counted once.

For the game search I formed successor territories for each batch and iterated from an empty winning collection. At each step add any territory with some batch whose every ambiguous successor already belongs to the collection. A batch with no ambiguous successor wins immediately. A batch with a successor equal to the current territory cannot be the first to certify that territory and can be discarded. Induction gives exactly the territories winnable within each depth. At stabilization every remaining territory admits a remaining successor against every batch, proving indefinite evasion there. Distinct batches suffice because the robber can copy replies at duplicate probes, and additional distinct probes can be ignored by the cops.

I checked all \(k=2,3,4\) territory instances above, plus \(k=2\) with \((2),(2,1),(1,2,1)\), for 20 graphs in total. I tested \(k-1\) and \(k\) cops and, where needed, \(k+1\), checked the deletion degrees and fixed schedules, and checked reappearance of \(F_1\) for two classes. All 15 saved round rows matched. The five extra instances gave

| \(k\) | Sizes | Cops | Rounds |
|---:|---|---:|---:|
| 2 | \((2,2,2)\) | 3 | 1 |
| 3 | \((1,1,1,1)\) | 4 | 1 |
| 3 | \((2,2,2,2)\) | 4 | 1 |
| 4 | \((1,1,1,1,1)\) | 5 | 1 |
| 4 | \((2,2,2,2,2)\) | 5 | 1 |

**PROVED — CORRECT, `paper.md:93`, `programs/territories.py:47–77`.** Against \(U\), a core target is hit and an \(A\)-target forces its own constant word. Thus ambiguity requires an added target. With zero classes none exists. With one class, any retained \(A\)-target must be adjacent to the retained added target, so movement from the ambiguous set misses \(a_1\). With two singleton classes from \(S_1\), only the member of \(F_2\) is available among added targets. Any retained \(A\)-target is adjacent to it and differs from \(a_2\). Thus \(a_2\) is absent after movement, precluding every \(S_i\). Interchange indices for \(S_2\). For other indices both classes survive the constant reply \(a_h\) together with \(a_h\), restoring the full graph. This yields exactly \(2\sum_{k=2}^6(k+1)+2\cdot5=60\) failures across the controls. Probing all of \(A\) resolves by line 64.

**PROVED — CORRECT, `programs/territories.py:6–45, 57–108` and `programs/rounds.py:6–97`.** The first program’s relaxation propagates shortest distances one edge per iteration. Its cones implement the legal first step. Discarding intersections of size below two is sound because later intersections only shrink. Lines 67–77 handle the exceptional batch separately, and lines 79–94 count it once per index. The ordinary forbidden set uses disjoint labels for core and left vertices, so a core probe excludes no left index. The second program enumerates simple paths in increasing length, collecting every possible first step at the first successful length. Its reply groups may overlap, as required for adversarial feedback. Intersecting with the current state before movement, including stays, and quantifying existentially over batches and universally over ambiguous outcomes implement bounded adaptive play. The tests at lines 74–89 suffice by monotonicity in team size and horizon. The return test at lines 82–85 uses an unresolved second round, and line 70 of the paper explains why the first class was absent before it.

**COMPUTED — CORRECT, `run_checks.sh:4–10`, `SHA256SUMS`, both saved outputs.** I verified all seven SHA-256 entries and ran each supplied Python program sequentially with assertions enabled, capturing output in memory. Both byte comparisons passed. The release directory stayed read-only.

## 7. Scope and source attribution

**PROVED — CORRECT, `paper.md:98–105`, for the checkable source descriptions.** The source distinguishes the two feedback models and requires all legal neighboring directions under full feedback, with the common hit rule. The issue supplies the stated edge list and describes the product approach as conditional. The two linked commit diffs concern Questions 6.1 and 6.4 and the balanced complete bipartite graph with a perfect matching removed, respectively. [Source, §2.1](https://arxiv.org/pdf/2609.01745#page=4) · [Issue 27299](https://github.com/the-omega-institute/trureturing/issues/27299) · [Product and full-feedback notes](https://github.com/Caleshu/math-conjectures/commit/2c4caf2c25401ef1637768e802e00a25d630dedf) · [Crown graph audit](https://github.com/SCOPE-Science/SCOPE2026/commit/4a1b1200acc867c02b7200e97ca7aa80680dbe3d)

## What failed and what I did not check

**OPEN — Source access and review limits.** The PDF text exposed the Figure 1 caption and surrounding assertion. The screenshot and HTML requests failed, so I could not independently read the drawing or its original TikZ. I verified the edge list in reference [2] and proved the result for that list. The direct classification and the product construction using the explicitly defined \(H\) both stand independently of the drawing.

The system denied the requested `nice` priority adjustment. The independent Python process continued and completed with exit status zero. I did not run `run_checks.sh` itself because it creates a temporary directory inside the read-only release. I checked its hashes, programs and output comparisons separately. I did not test other Python versions, audit unrelated source proofs, reconstruct the author’s search history, verify a complete version history, or determine the minimum order outside this family.
