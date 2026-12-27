# Independent referee report on *Synchronous diamond-closure times of cographs*, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-278](../papers/cograph-diamond-closure/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the time formulas and extremal cases and independently simulated closure. The abstract now specifies isomorphism classes as in §3. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `3143d1a2f97ad3f0bf985211be74318b6a0567dce60f78f28fc81153d8f7f911`.

CORRECT

## Results

**PROVED — CORRECT.** The reduced-cotree formula, the first-round formula for every cover edge, both extremal classifications, and the full integer spectrum hold for every nonempty cograph. The proof handles upper-half triggers, including those that use coordinates outside the target head. I found no mathematical gap.

**COMPUTED — CORRECT.** My independent synchronous simulation agreed with every predicted edge time for one representative of each cograph isomorphism class through order 10. It also agreed with the generation criterion, completion times, and both extremal classifications for every labeled simple graph through order 6. Both supplied programs reproduced their saved outputs exactly.

**PROVED — CORRECT, with one wording clarification.** The abstract’s “complementary pair” means two **isomorphism classes** for \(n\ge2\), as stated explicitly in `paper.md:76`. On a fixed labeled vertex set there are \(n!\) maximizers for \(n\ge2\). I recommend inserting “of isomorphism classes” at `paper.md:9` to make the scope explicit.

## Source and scope

**PROVED — CORRECT. `paper.md:9,13–26,54,70,101,107,112`.** I read the version-one source, including Theorem 1.1, Definition 2.1, the proof of Lemma 2.2, the cograph construction, Proposition 5.1, and Question 8.1. The neighborhood seeds, round-zero convention, two triggering halves, retention of existing edges, and simultaneous update agree. The quoted second sentence matches the source. The source assumes a finite nonempty vertex set in its classification theorem. [Ramani, §§1–2](https://arxiv.org/html/2607.19048v1#S2) · [§§4–5](https://arxiv.org/html/2607.19048v1#S5) · [Question 8.1](https://arxiv.org/html/2607.19048v1#S8)

The source’s closure symbol denotes the union of all iterates. For a generating seed set this union is fixed independently of the round. The phrase “first round” and the preceding sentence about synchronous rounds identify the intended quantity as the least \(t\) with \(S^{(t)}=E(\mathcal B_X)\). The paper defines precisely that quantity and records the interpretation at line 101.

The distinction at line 26 is also correct. A cograph of order at least two is disconnected or has disconnected complement. Both \(P_4\) and its complement are connected. Restricting a construction to an induced subgraph, dropping empty parts and suppressing unary operations, preserves the cograph property. Thus \(P_4\) with any number of isolated vertices is a noncograph. By the source’s Theorem 1.1(ii), for each \(n\ge4\) the maximizers over **all** graphs with failure valued at infinity are exactly the noncographs. All graphs of orders 1 through 3 are cographs, as is also immediate by considering the number of edges up to complementation.

## Proof audit

### 1. Reduced cotrees and reversal

**PROVED — CORRECT. `paper.md:28,32–52`.** Flattening successive unions or successive joins preserves the graph. At a reduced union node every nonsingleton child is a join, hence connected, and there are no edges between children. These children are exactly the connected components. At a join the same argument applies in the complement. A disconnected graph with at least two components has connected complement because vertices in distinct components are adjacent there, and two vertices in the same component have a common neighbor outside it. The decomposition therefore determines the reduced cotree up to child order.

For the order reversal \(A\mapsto X\setminus A\), the reoriented image of \(e_i(A)\) has tail \(X\setminus(A\cup\{i\})\). Applied to \(A=N_G(i)\), this gives \(N_{\overline G}(i)\). The reversal swaps lower and upper halves and commutes with each simultaneous update. Induction on rounds gives equality of corresponding arrival times, including failure. It also swaps union and join labels throughout a reduced cotree.

### 2. Local arrival times

**PROVED — CORRECT. `paper.md:44–50,54`.** For a union and a child \(Y\), every neighborhood seed in a direction of \(Y\) lies in the face \(2^Y\). Each local derivation thus works globally by the same round.

For the reverse inequality, project retained directions by \(e_i(A)\mapsto e_i(A\cap Y)\). The seed projection is the seed set of \(G[Y]\). If both directions survive, the triggering half projects to the same kind of half. If exactly one survives, the retained output projects to the retained input, which was already present. If neither survives, there is no projected output. Induction gives inclusion of the projected global round in the corresponding local round. For edges in the face the projection is the identity, proving equality of first rounds. This is the roundwise inclusion in the proof of [Ramani, Lemma 2.2](https://arxiv.org/html/2607.19048v1#S2).

At a join, \(X\setminus A\subseteq X_a\) means that \(A\) contains every vertex outside \(X_a\). Reversal puts the edge in the child’s bottom face. Reversing locally gives tail \(A\cap X_a\), as required by line 44. At a singleton the unique edge is a seed, so recursion terminates at zero.

### 3. Delay across a cut

**PROVED — CORRECT. `paper.md:56–62`.** This is the essential lower bound. I checked it independently by tracing a derivation backward.

Let \(X=C\sqcup D\) have no graph edges across the cut. Call a head mixed if it meets both blocks. No seed has mixed head. Suppose all local bottom edges of \(C\) have first round at least \(b\). For a finite-time mixed edge with head \(H\) and first round \(t\), consider the half that caused its first appearance.

- If the input was the upper half, both input heads are the same set \(H\cup\{j\}\) for a coordinate \(j\notin H\). Either input has mixed head of size \(|H|+1\) and first round at most \(t-1\).
- If the input was the lower half, the two input heads are \(H\setminus\{i\}\) and \(H\setminus\{j\}\). When \(|H|\ge3\) they intersect and their union is \(H\). If both lay in single blocks, the intersection would force those blocks to coincide, contradicting mixedness. Thus a mixed predecessor of size \(|H|-1\) exists.
- When a lower half produces a mixed head of size two, its two inputs are bottom edges with one direction in each block. Projection to \(C\) forces the input in \(C\) to have first round at least \(b\).

Follow mixed predecessors until reaching the last case. Times strictly decrease, and no mixed seed exists, so this must terminate. Every backward step changes size by one. Reaching size two from \(|H|\) requires at least \(|H|-2\) steps, and the size-two edge itself takes at least \(b+1\) rounds. Consequently
\[
t\ge b+1+|H|-2=b+|H|-1.
\]
The bound holds trivially for an absent edge. This argument also covers a size-two target first obtained from an upper half and any derivation that temporarily leaves the face \(2^H\).

### 4. Individual edge times and completion time

**PROVED — CORRECT. `paper.md:32–50,64–70`.** The simultaneous induction closes. The auxiliary statements needed are that every top edge of a disconnected cograph arrives at completion and every bottom edge of a connected cograph arrives at completion. The singleton has its sole edge at round zero.

At a union root, the children \(G_a\) are connected. For a mixed head \(U=A\cup\{i\}\), let \(I\) be the represented children and put \(b=\max_{a\in I}T(G_a)\). By induction each represented child has all its bottom edges first appearing at its own completion time. Local equality transfers these times to the union. Choose one child attaining \(b\) as \(C\) and all other children as \(D\). The cut bound gives the required lower bound, even if some children outside \(I\) have larger times.

For the upper bound, by round \(b\) all bottom directions in \(U\) are present. For every \(B\subseteq U\) and \(k\in U\setminus B\), the edge \(e_k(B)\) is present by round \(b+|B|\). The base is the bottom star. For \(j\in B\), the two edges in directions \(k,j\) at \(B\setminus\{j\}\) are available by the preceding round and generate the desired edge. Hence
\[
\tau_G(i,A)=|U|-1+\max_{a\in I}T(G_a)
\qquad (|I|\ge2).
\]

Taking \(U=X\) gives the same arrival time for every top edge. The bottom-star construction on \(X\) bounds every edge by that time. Thus
\[
T(G)=n-1+\max_a T(G_a).
\]
Reversing a join gives a union with connected children, with corresponding head \(X\setminus A\). This proves the join formula and the auxiliary assertion about connected graphs. Each use of the induction hypothesis involves a strictly smaller graph.

Expanding the recurrence to a singleton gives
\[
T(G)=\max_{P}\sum_{\substack{v\in P\\v\text{ internal}}}(s(v)-1).
\]
For \(n=1\) the sum is empty and equals zero. Reduction is essential because an arbitrary grouping of same-operation children can introduce spurious positive weights.

### 5. Extremizers and spectrum

**PROVED — CORRECT. `paper.md:9,74–78,112`.** For \(n\ge2\), the root contributes \(n-1\). Any internal child contributes at least one more along a path through it. Equality at the minimum therefore means that all children are leaves, giving exactly the edgeless and complete graphs.

Along any path the internal sizes are distinct members of \(\{2,\ldots,n\}\). All weights are positive, so equality in the upper bound \(\binom n2\) requires every size in that interval. A drop from \(k\) to \(k-1\) leaves exactly one leaf sibling, and the size-two node has two leaf children. Conversely, this shape realizes equality. The two choices of root operation force all remaining labels by alternation and are interchanged by complementation. They are nonisomorphic for \(n\ge2\) because one graph is connected and the other disconnected.

For a fixed label set and \(n\ge2\), either choice of operation gives \(n!/2\) graphs. The leaf at each size above two is distinguished by the reduced tree, and the final two leaves are unordered. The total is \(n!\). At \(n=2\) both graphs attain both extrema. At \(n=1\) there is one graph and both bounds are zero.

For the spectrum at \(n\ge2\), choose any subset \(F\subseteq\{1,\ldots,n-2\}\). Below the root take the descending sizes \(f+1\) for \(f\in F\), filling each drop with leaf siblings and the last node entirely with leaves. Every internal node has at least two children. Alternating labels makes the tree reduced, and paths departing the chain early cannot increase its weight. The time is \(n-1+\sum_{f\in F} f\). If the sums through \(m-1\) fill \([0,m(m-1)/2]\), adding \(m\) gives a second interval starting at \(m\le1+m(m-1)/2\). Starting with the empty sum proves that every integer through \(\binom n2\) occurs. The singleton case was already settled.

## Computational audit

### 6. Independent exhaustive checks

**COMPUTED — CORRECT. `paper.md:80–95`, `output/edges.txt:1–11`, `output/labeled.txt:1–7`.** I wrote `independent.py` in the working folder before reading either supplied program. I represented each direction \(i\) by an integer \(M_i\) whose bit at position \(A\) indicates that the edge with tail mask \(A\) is present. For \(d_i=2^i\) and \(i<j\), I computed from the old columns
\[
L=M_i\mathbin{\&}M_j,\qquad
H=(M_i\gg d_j)\mathbin{\&}(M_j\gg d_i).
\]
In fresh copies I ORed \(H\) and \(L\ll d_j\) into column \(i\), and \(H\) and \(L\ll d_i\) into column \(j\). The shifts remove or insert the partner coordinate. Valid tails in column \(i\) omit \(i\), and in column \(j\) omit \(j\), so the common shifted positions encode exactly the upper triggers. I installed the copies only after processing every pair.

I generated unordered rooted tree shapes by multisets of smaller shapes with prescribed total leaf count, starting with a leaf and forbidding unary nodes. Each nonsingleton shape received both alternating labelings. The uniqueness argument in §1 gives one representative per isomorphism class. I constructed the adjacency masks from joins and assigned predicted edges in batches by the first node at which their relevant set met multiple children. I compared the entire cumulative direction masks at every round, including round zero and the first full round. I also checked the full spectrum and the multiplicities at both endpoints.

| Order | Classes | Cover edges | Minimum | Maximum | Distinct times |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 | 0 | 1 |
| 2 | 2 | 8 | 1 | 1 | 1 |
| 3 | 4 | 48 | 2 | 3 | 2 |
| 4 | 10 | 320 | 3 | 6 | 4 |
| 5 | 24 | 1,920 | 4 | 10 | 7 |
| 6 | 66 | 12,672 | 5 | 15 | 11 |
| 7 | 180 | 80,640 | 6 | 21 | 16 |
| 8 | 522 | 534,528 | 7 | 28 | 22 |
| 9 | 1,532 | 3,529,728 | 8 | 36 | 29 |
| 10 | 4,624 | 23,674,880 | 9 | 45 | 37 |

For the labeled check I enumerated all subsets of vertex pairs. I tested for an induced \(P_4\) by checking whether any four vertices had induced degree multiset \(1,1,2,2\). This forces three edges and no isolated vertex, hence a path. I evaluated the recurrence on generators and compared the maximizing set against graphs built in every vertex order with either alternating starting choice.

| Order | Labeled graphs | Generating | Minimizing | Maximizing |
|---:|---:|---:|---:|---:|
| 1 | 1 | 1 | 1 | 1 |
| 2 | 2 | 2 | 2 | 2 |
| 3 | 8 | 8 | 2 | 6 |
| 4 | 64 | 52 | 2 | 24 |
| 5 | 1,024 | 472 | 2 | 120 |
| 6 | 32,768 | 5,504 | 2 | 720 |

At order six the counts for times \(5,6,\ldots,15\), in order, were
\[
2,\ 150,\ 180,\ 840,\ 552,\ 540,\ 960,\ 780,\ 540,\ 240,\ 720.
\]
The other 27,264 graphs stalled before full closure.

### 7. Supplied programs and saved results

**PROVED — CORRECT. `paper.md:84`, `programs/edges.cpp:25–75,80–109,112–147`.** Twin duplication replaces a cotree leaf by two siblings. Conversely, deleting either of two leaf siblings at a deepest internal node and suppressing any unary node gives a smaller cograph from which duplication recovers the graph. Trying both adjacency choices at every vertex of each representative therefore covers all classes. The component searches restrict new vertices to the remaining mask, which also excludes self-loops in the complement search. The sorted, operation-labeled, parenthesized keys determine the unordered reduced tree uniquely.

For a queued edge \(e_i(A)\) and second direction \(j\), the partner tail is \(A\) if \(j\notin A\), and \((A\setminus\{j\})\cup\{i\}\) otherwise. The two output tails toggle the other direction. The queue starts at zero and every insertion from round \(t\) receives \(t+1\), so processing is in nondecreasing time order. A partner already enqueued for a future round is excluded. When the later input is processed, the other input is available, including ties. This establishes the synchronous update and justifies keeping the first timestamp. The code checks each dequeued edge, the full count, and the last time. All indices and shifts fit the stated range.

**PROVED — CORRECT. `paper.md:85`, `programs/labeled.py:5–50,53–96,105–124`.** The loops enumerate all direction pairs and all tails avoiding both directions. The scan accumulates additions separately until the round ends. The decomposition propagates a failed child and recognizes the singleton base case. The alternating test may choose any eligible vertex because two isolated vertices or two universal vertices can be exchanged by an automorphism, and an isolated and a universal vertex cannot coexist at order at least two. The extrema assertions concern generators, in agreement with the paper. The program explicitly rejects disabled assertions.

**COMPUTED — CORRECT. `README.md:7–16`, `run_checks.sh:3–14`, both saved outputs.** All seven listed SHA-256 digests matched. I compiled the supplied C++ source under C++17 in the working folder and ran it and the supplied Python program sequentially. Both exited successfully and their standard outputs matched the saved files byte for byte. The independent counts agree with every displayed row.

### 8. Negative controls

**PROVED and COMPUTED — CORRECT. `paper.md:70,97`, `programs/labeled.py:111–124`, `output/labeled.txt:8–13`.** My simulation gave the following cumulative counts. The examples below specify all rounds.

- **\(P_4\).** With path \(1,2,3,4\), the tails are \(\{2\},\{1,3\},\{2,4\},\{3\}\). The heads are \(\{1,2\},\{1,2,3\},\{2,3,4\},\{3,4\}\). Neither list has a repetition, so the four seeds are stable out of 32 edges.
- **Mixed pair.** The seeds \(e_1(\varnothing),e_2(\{1\})\) have distinct tails and distinct heads. They occupy different halves of the only square. Exactly two of four edges remain present.
- **Three isolated vertices.** Round zero contains the three bottom edges. Round one adds all six edges with singleton tails. Round two adds all three edges with two-element tails. The cumulative counts are \(3,9,12\). Immediate reuse would allow completion in one sweep with a suitable order. Grouping two isolates under an extra union would give the false sum \(2+1=3\).
- **\(K_2\) plus a singleton.** Write \(12\) for the graph edge and take vertex \(3\) isolated. With concatenated digits denoting sets, the complete list of new edges is

| Round | New edges |
|---:|---|
| 0 | \(e_1(2),e_2(1),e_3(\varnothing)\) |
| 1 | \(e_1(\varnothing),e_2(\varnothing)\) |
| 2 | \(e_1(3),e_3(1),e_2(3),e_3(2)\) |
| 3 | \(e_1(23),e_2(13),e_3(12)\) |

Round one uses the upper pair with head \(12\). Round two uses the bottom pairs in directions \(1,3\) and \(2,3\). At the start of round two the only singleton tail with two available directions is absent, since tails \(1\) and \(2\) each have just one direction and tail \(3\) has none. Thus no top edge has yet appeared. The round-two additions enable the three lower pairs at singleton tails, yielding the final three edges. The cumulative counts are \(3,5,9,12\). The largest symmetric-difference distance from a same-direction seed tail is two, attained for example by direction \(3\) at tail \(12\). The actual completion time is three.

## What failed and what I did not check

**OPEN — Verification limits.** The browser could not retrieve the cited PDF. I verified the source text against the version-one HTML and its local copy, including the quoted question, but could not independently confirm the printed page number at `paper.md:9,22`. I did not audit the historical search record in `paper.md:101–103` or the second reference in full.

The sandbox denied a process-priority adjustment, and Python rejected an attempted address-space limit. The independent checker completed with reported peak resident memory of 10,682,368 bytes. I ran the supplied programs separately because `run_checks.sh:5` creates a temporary directory inside the read-only release. I did not exercise the wrapper’s temporary-directory cleanup or test other compiler and interpreter versions.

I did not enumerate all labeled graphs above order six or all unlabeled cographs above order ten. The general results follow from the proofs above.
