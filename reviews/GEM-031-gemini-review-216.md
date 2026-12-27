# GEM-031: review of AMR-2026-216

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by Google Gemini (model gemini-4-neon-high) and is about an earlier draft of [AMR-2026-216](../papers/level-four-networks-quinnets/paper.md). Section 4 now rules out one sink and one parallel pair when a central reversal and an interchange coexist. It also gives the compatibility argument for two sinks. The revision was not reviewed again. The reviewer’s separate programs are not included. In this copy a title and this note are added. Nothing else was changed. SHA-256 of the original report: `a578759396440767009f4a422d74092c64014014a910689d5943c3eeb154148c`.

GAP

Overall verdict: **GAP** (one small, easily reparable missing case in Section 4: the exclusion of $(s,p)=(1,1)$ when $c=2$ has both a central reversal and interchangeable internal reticulations). The main theorem itself holds, all other steps of the proof are sound, every source result is quoted and applied within its hypotheses, and every computational count and control reproduces identically from scratch using exact semi-directed network restrictions.

---

### Per-Claim Assessment

#### 1. Question scope, definitions, and citations from arXiv:2610.07855v2 — **CORRECT**
- **Reason:** The verbatim quotation of the open question matches Section 5 (Discussion, printed/PDF p. 15) of arXiv:2610.07855v2 (dated 8 December 2026). The definitions of binary rooted LSA networks, binary semi-directed networks, subnetwork restrictions $N|_Y$, level, simple networks, generators, crucial leaves, and the encoding convention for $|X|<5$ (competing binary network of arbitrary level) match Definitions 2.1–2.4 and Section 2 of the source. All cited results (Proposition 2.5, Observation 2.7, Proposition 3.1, Lemma 3.2, Lemmas 3.6–3.7, Proposition 3.8(a), Proposition 3.11, Theorem 4.5(b)) are accurately quoted and invoked within their hypotheses (in particular, the $|Y|\ge 3$ hypothesis of Lemma 3.2 is respected via explicit padding when $c<3$).
- **How checked:** Line-by-line comparison against the full text and figures of arXiv:2610.07855v2 and the restriction/suppression definitions in Huber et al. (arXiv:2408.12997v3, Sections 2–3).

#### 2. Section 1: Restriction transitivity $(N|_B)|_A \cong N|_A$, exclusion of level $>4$, and reduction to simple strictly level-4 networks with $\ge 6$ leaves — **CORRECT**
- **Reason:**
  - In a rooting, a simple path is up-down iff it has no internal collider (both incident path edges directed into a reticulation), which is preserved in the semi-directed graph. Checking each single reduction step (degree-2 suppression, parallel arc identification, leafless 2-blob collapse with root outside or inside) shows path projection/lifting commutes with taking the $A$-path union; confluence of suppression (Lemma 3.2 of Huber et al.) yields $(N|_B)|_A \cong N|_A$.
  - For $|X|<5$, $S_5(N)=\{N\}$ gives isomorphism directly. For $|X|\ge 5$, if a competitor $N'$ has strict level $k\ge 5$, Proposition 3.11 with $k'=5$ yields a $k''$-net ($k''\le 5$) not of level 4; since a 2-net is a single edge (level 0), $3\le k''\le 5$, contradicting $S_5(N)\simeq S_5(N')$ and the fact that restriction cannot increase maximum level.
  - Proposition 3.1 gives isomorphic trees of blobs. Cut-edges are undirected (every incoming reticulation arc lies on a cycle), and selecting one leaf per incident component of each internal tree-of-blobs vertex yields local simple networks (with equal quinnets, hence isomorphic directly if degree $\le 5$) whose gluing along the common tree of blobs uniquely reconstructs the network. Theorem 4.5(b) handles blobs of level $\le 3$.
- **How checked:** Direct mathematical verification of every case of the reduction, including $|X|<5$ and local blob degree $m\in\{3,4,5\}$.

#### 3. Section 2: Core anchors $C$, alignment of generators, and parallel-pair leaf reconstruction — **CORRECT**
- **Reason:** Every level-4 simple generator has $s\ge 1$ sinks and $c=s+p\le 4$ (a parallel pair cannot enter a sink without creating a bridge at its split vertex). Alignment of generators and core roles works for $c\ge 3$ via $N_1|_C\cong N_2|_C$ and Lemma 3.2, and for $c<3$ via all triples $T\supseteq C$ (using $n\ge 6$, intersecting triples forces sink labels into $C$, and any triple isomorphism identifies the sink vs. parallel-pair role of members of $C$). Fixing one representative per parallel pair breaks the local swap symmetry and allows reconstructing both ordered lists on every parallel pair via $C\cup\{x\}$ and $(C\setminus\{w\})\cup\{x,y\}$ (sizes $\le c+1\le 5$, always $\ge 3$ when $p\ge 1$).
- **How checked:** Case-by-case mathematical verification over all $(s,p)$ with $s\ge 1$, $s+p\le 4$.

#### 4. Section 3: Forest decomposition and bounds on $|H|$ ($|H_0|\le 4$, $|H|\le 2$ for $s=3$, $|H|\le 4$ for $s\in\{1,2\}$) — **CORRECT**
- **Reason:** Cutting the 8 incoming reticulation arcs and removing sinks yields an unrooted binary source tree $T_{\text{src}}$ and rooted binary trees $T_r$ at the $4-s$ internal reticulations. (Note: the text's remark that $T_{\text{src}}$ "may be a single edge" actually cannot occur for level $\ge 2$, since the root of $G^+$ cannot have both outgoing arcs directly entering reticulations without a directed cycle or a cut-edge; allowing it is harmlessly more general.) The action of $H_0$ on tips is faithful, embeds into $(\mathbb{Z}/2\mathbb{Z})^4$, and each exchange vertex disjointly consumes $\ge 2$ exchangeable colours (not split across components and not fixed parallel pairs), giving $|H_0|\le 4$ and $|H_0|\le 2$ when at most 3 colours are exchangeable. The connectivity/DAG arguments for $s=3,2,1$ are complete and establish $|H|\le 2$ for $s=3$ and $|H|\le 4$ for $s=1,2$.
- **How checked:** Line-by-line proof verification, plus independent exhaustive enumeration of all 1,993 rooted and 307 semi-directed level-4 generators from the Gambette–Berry–Paul construction and Proposition 2.5 (cross-checked on levels 1–3: 1, 4, 65 rooted and 2, 17 semi-directed). Every one of the 307 level-4 semi-directed generators satisfies all claimed bounds on $|H|$ and $(s,p)$.

#### 5. Section 4: Gluing small comparisons when $c\le 3$ — **GAP**
- **Reason:** All parts of Section 4 are valid *except* one omitted subcase in the $c=2$ central-reversal argument:
  - $|H|\le 2$ for all $c=3$ cases ($(3,0),(2,1),(1,2)$): valid and verified on all 131 $c=3$ generators.
  - Invariant orientation of non-central nonparallel edges and unoriented ordering on the central edge via Proposition 3.8(a): valid.
  - No central reversal when $c=3$: valid and verified (0 of 131 $c=3$ generators have a reversible edge).
  - Helly-type coset intersection for $c\le 2$ without reversal and $c=1$ with reversal: valid.
  - For $c=2$ with a central reversal and *fixed* internal reticulations, the argument showing $|H|\le 2$ (trivial downstream kernel) is valid for both $(2,0)$ and $(1,1)$.
  - For $c=2$ with a central reversal and *interchangeable* internal reticulations, the text asserts without proof: *"When the internal reticulations can be interchanged, $s=2,p=0$ and the two movable internal vertices have the one- or two-sink configurations described in Section 3."* It omits the case $(s,p)=(1,1)$, which also has $c=2$ and 3 internal reticulations, only 1 of which is fixed by the parallel pair. Among the 20 level-4 semi-directed generators with $(s,p)=(1,1)$, there actually exists one with $|H|=2$ that interchanges two internal reticulations (without a central reversal), and another with $|H|=2$ that reverses the central edge (without interchanging reticulations). Hence neither condition alone rules out $(s,p)=(1,1)$; their coexistence must be ruled out explicitly.
  - For $(s,p)=(2,0)$ with central reversal and $|H|=4$, the coset-compatibility argument is valid (and was verified directly on the 2 such generators by checking all coset triples).
- **Exact missing step:** Add the exclusion of $(s,p)=(1,1)$ when $c=2$ has both a central reversal and interchangeable internal reticulations: let $r_1$ be the internal reticulation receiving the fixed parallel pair and let $u$ be the split vertex of that parallel pair. Since $H$ fixes the parallel pair, $H$ fixes $r_1$ and $u$. Any central reversal moves every vertex of the source tree, so $u\notin T_{\text{src}}$. Any element exchanging the other two internal reticulations $r_2\leftrightarrow r_3$ swaps $T_{r_2}\leftrightarrow T_{r_3}$, so $u\notin T_{r_2}\cup T_{r_3}$. Acyclicity forbids $u\in T_{r_1}$. Contradiction.
- **How checked:** Mathematical analysis plus exhaustive enumeration of all 307 level-4 semi-directed generators (computing $|H|$, reticulation permutations, reversible edges, and edge-stabilizer cosets for all 20 generators with $(s,p)=(1,1)$ and all 65 with $(s,p)=(2,0)$).

#### 6. Four crucial leaves with at least one parallel pair ($c=4, p\ge 1$) — **CORRECT**
- **Reason:** Every nonsink reticulation is the head of a parallel pair (none can have the root $\rho$ as split vertex for $k\ge 2$), giving an exact bijection with unrooted binary trees on $2s$ coloured tips ($s\in\{1,2,3\}$, a single edge when $s=1$) bearing $p$ directed marked points, with every tree edge crossed by some colour. Fixing one directed mark makes $H$ trivial, so $C\cup\{x\}$ fixes the edge of each ordinary leaf $x$. For $p\ge 2$, deleting one representative keeps a valid single blob with $\ge 1$ remaining ordered mark (trivial group), determining the order of $x,y$. For $p=1, s=3$, deleting the representative resolves every non-central edge; on a reversible central edge (where each half has $\{A,B,C\}$), retaining the tip colour (if the mark is pendant) or one colour from each side of the mark (if internal) yields a 5-leaf restriction whose reduced quartet has two mixed cherries and a surviving directed mark that prevents reversal.
- **How checked:** Direct proof verification plus exhaustive computational check across all 45 level-4 semi-directed generators with $c=4, p\ge 1$ (2 with $(1,3)$, 14 with $(2,2)$, 29 with $(3,1)$) and all 396 nonparallel edges using exact Definition 2.3 restrictions (including all 36 mark-placement/drop configurations on $((A,B),C)\mid((A,B),C)$); all 396 edge-order tests passed (8 edges in $(3,1)$ required the sink-drop fallback, and all 8 were resolved).

#### 7. Reduction of the four-sink case ($s=4, p=0$) to the finite lemma and post-lemma gluing — **CORRECT**
- **Reason:**
  - Admissible 8-tip 4-colour trees are in exact bijection with 4-sink level-4 semi-directed generators.
  - Cleanness of a 1-colour deletion is equivalent to the actual 5-leaf restriction being simple with 3 reticulations adjacent to the 3 surviving sink leaves; an unclean deletion either loses a reticulation (same-colour cherry) or retains a nontrivial bridge separating two sets of $\ge 2$ leaves, so it can never be isomorphic to a clean card. Discarding unclean entries to a common empty symbol is therefore valid.
  - Since $|H|\le 2$ (and every order-2 automorphism reverses the central edge, exchanging two isomorphic 4-tip halves each containing $\{A,B,C,D\}$), pairwise compatibility from the finite lemma glues all off-centre positions, Proposition 3.8(a) determines the unoriented order on the central edge, and the 2-colour deletion keeping $\{c_1,c_2,z,x,y\}$ (with $c_1$ beyond $z$) produces a clean level-2 5-leaf restriction distinguishing $(x,y)$ from $(y,x)$ relative to $z$.
- **How checked:** Proof verification plus exhaustive computational verification: (i) 0 discrepancies between mixed-graph biconnectivity and the tree-split admissibility condition across all 8-tip 4-colour trees; (ii) 0 discrepancies between Definition 2.3 network cleanness and tree-deletion cleanness across all 313,404 deletions, and 0 collisions between any clean and unclean cards; (iii) exact Definition 2.3 verification of the 2-colour-deletion compatibility check on all 792 $(\text{core}, z\text{-edge}, c_1, c_2)$ combinations across all 15 symmetric 4-sink cores.

#### 8. Sections 5–7: Exhaustive finite enumeration, certificate, and controls — **CORRECT**
- **Reason:** An independent implementation built purely from the mathematical definitions (generating all 4 unlabelled 8-leaf binary tree shapes by leaf insertion, assigning all colourings, forming the actual mixed graphs with directed arcs into sinks, canonicalizing via exact 1-WL + backtracking mixed-graph isomorphism, and computing every 5-leaf restriction via exact Definition 2.3 up-down path union followed by exhaustive parallel-arc, degree-2, and 2-blob suppression) reproduced every single reported number identically:
  - 438 core trees with fixed colour names (30 up to colour permutation);
  - automorphism group sizes: 423 trivial, 15 of order 2 (all 15 central-edge reversals);
  - 78,351 joint two-leaf placement orbits (both orders on shared edges included);
  - clean deletion distribution: 43,575 (4 clean), 28,680 (3 clean), 5,904 (2 clean), 192 (1 clean);
  - 0 collisions for the clean-only signature (and 0 collisions for the full exact-card signature);
  - 24 excess classes omitting the two singletons;
  - 6,129 excess classes omitting all four sink deletions.
  In addition, auditing the split-based Python certificate printed in Section 6 confirms that `branch(127)`, `clean`, `attach`, `card`, and the reversal bit `b ^ int(x == y and u > 127)` accurately implement the mathematical specification.
- **How checked:** Independent Python implementation run to completion in 77.1s (single process, well below 4 GB memory) plus manual audit of the printed certificate logic.

#### 9. Sections 8–10: Sharpness example and controls — **CORRECT**
- **Reason:**
  - Section 8: Both networks on $((A,B),C)\mid((A,C),B)$ with $(x,y)$ vs. $(y,x)$ on the central edge are simple, strictly level-3, non-isomorphic, and have isomorphic exact Definition 2.3 restrictions on all 5 four-leaf subsets, establishing sharpness of 5 leaves for level $\le 4$.
  - Section 9: On $((A,B),(C,D))\mid((A,B),(C,D))$, reversing $(x,y)$ on the middle edge gives isomorphic 6-leaf networks (and identical 5-leaf restrictions), whereas placing $x$ on left-$A$ and $y$ on left-$B$ vs. right-$B$ gives non-isomorphic 6-leaf networks agreeing on both singleton 5-leaf restrictions and distinguished by deleting $C$.
  - Section 10: The specified 8-tip core has the exact 13 split masks `1,2,4,8,16,32,40,64,80,84,86,87,127` and trivial automorphism group; placing $x,y$ on port 0 vs. port 1 gives non-isomorphic networks distinguished by both singletons, with equal clean deletions on dropping $B,C,D$ and unclean (in fact also mutually isomorphic) deletions on dropping $A$.
- **How checked:** Independent construction of all networks as mixed graphs and exact Definition 2.3 restriction checks on all relevant 4-leaf and 5-leaf subsets.

---

### What I Did Not Check

1. **Cited theorems of the source papers:** Proposition 2.5, Proposition 3.1, Lemma 3.2, Lemmas 3.6–3.7, Proposition 3.8(a), Proposition 3.11, and Theorem 4.5(b) of arXiv:2610.07855v2, as well as confluence of suppression operations (Lemma 3.2 of Huber et al.) and the Gambette–Berry–Paul rooted generator characterization, were taken as external theorem inputs and not reproved from scratch.
2. **Supplied programs:** I did not inspect or execute any of the supplied Python scripts in the workspace; all computational checks were written independently from the mathematical definitions (and I audited only the short certificate listing embedded in the text of the answer).
3. **Formal machine verification:** My independent Python verification scripts were not formally verified in a proof assistant.
4. **External literature / citation coverage:** I did not perform any web or database searches to check the literature-coverage statements.
