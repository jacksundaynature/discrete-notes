# Referee report on AMR-2026-201, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about version 1 of [AMR-2026-201](../papers/nt-st-orientations-small-diameter/paper.md) as frozen before publication; its line numbers and checksums refer to that version. Afterwards the empty graph was excluded in Sections 2 and 3, with $`K_1`$ in its place in the reductions; the sentence of the proof of Lemma 7 that it calls wrong was replaced by its proposed wording; the wordings of the small checks were changed as proposed; the program and the run records of the independent check were added; and its computation on the Grötzsch graph is quoted in Section 5. The theorems were not changed. These corrections were not reviewed again. The programs of the reviewer are not included. In this copy the title is replaced and `\operatorname` is written as `\mathrm` in two places, and a newline is added at the end; nothing else was changed. SHA-256 of the original report: `3bc8672ed65d24e87e722903644fd50fdde99e9c459a37776875cbe4f49a7fc1`.

**No theorem or corollary needs to be withdrawn.** The reductions prove NP-completeness for every fixed diameter \(d\ge 3\), both exactly and at most, and for cover-graph recognition at diameter exactly three. Two statements need correction. Lemmas 5 and 6 must exclude the empty input graph from their equivalences, and the path-length assertion in line 75 of Lemma 7 is false when the path starts at a hub. Both repairs are local.

Line numbers below refer to `paper.md` unless another file is named.

## 1. Problem definition and starting theorem — CORRECT

**PROVED / source-verified, lines 9, 13–23, 33–35.** The journal article specifies an undirected graph and two given vertices \(s,t\). The orientation must be acyclic, have \(s\) as its unique source and \(t\) as its unique sink, and have no arc with a second directed path between its endpoints in the same direction. The authors assume connected input. They impose neither adjacency of \(s,t\) nor planarity. The remark on freely chosen terminals concerns a separate variant. Theorem 2 gives hardness for diameter **at most** six. Section 5 explicitly asks about the interval \([3,5]\). The report correctly treats the decision version and both readings of the diameter restriction. [Binucci et al., JGAA, §§1–2, 4–5](https://jgaa.info/index.php/jgaa/article/download/2921/3012) · [arXiv version](https://arxiv.org/pdf/2306.03196)

Line 19’s assertion that all constructed graphs are connected needs the nonempty-input convention in item 2. The sentence on diameter at most two in line 33 accurately attributes the observation to the source. None of the hardness proofs uses it.

**PROVED, line 35.** The cited Theorem 1.1 states unrestricted NP-hardness. For completeness, the reverse implication in the orientation characterization deserves one more sentence. Given an acyclic orientation, order the vertices by reflexive reachability. An arc with a strictly intermediate element would have a second directed path. Conversely, any comparable pair with no arc between them has a path of length at least two and hence an intermediate element. Thus the arcs are exactly the covers. In the other direction, orienting a poset’s covers upwards gives an acyclic orientation with no alternative path across any cover. [Nešetřil and Rödl, Theorem 1.1 and §1](https://cmuc.karlin.mff.cuni.cz/pdf/cmuc9502/nesetril.pdf)

For both recognition problems, a certificate gives one direction per edge. Check acyclicity, check the prescribed source and sink where applicable, and for each arc delete it and test reachability from its tail to its head. Undirected breadth-first search from every vertex verifies the diameter restriction. All these tests take polynomial time.

## 2. Theorem 1, Lemma 5 and Lemma 6 — CORRECT for nonempty inputs, WRONG for the unrestricted equivalences

**WRONG as written if the null graph is allowed, lines 19, 39–43, 55–59.** Line 39 says “any graph.” Lines 41 and 57 put the nonemptiness condition only on the diameter assertion. Take \(V_0=\varnothing\). The empty orientation is acyclic and non-transitive. In \(H\), both terminals are isolated. In \(H^+\), \(x\) is isolated alongside the path \(s,h,t\). Neither graph admits the required orientation. Both violate the connected-input assumption.

**Repair.** Require \(|V_0|\ge1\) in line 39 and throughout Sections 2–3. For a total reduction replace an empty input by \(K_1\) before applying \(H\) or \(H^+\). Both are yes-instances of cover-graph recognition. This also fixes the quantification of the small tests in lines 95–96.

### Lemma 5 and Theorem 1 — CORRECT after that repair

**PROVED, lines 39–49.** Extend a valid orientation of \(G_0\) by
\[
s\to p_v\to v\to q_v\to t.
\]
A topological order consists of \(s\), all \(p\)'s, a topological order of \(G_0\), all \(q\)'s, then \(t\). Every old vertex acquires an incoming and an outgoing arc, and the new internal vertices have both. Nonemptiness supplies an outgoing arc at \(s\) and an incoming arc at \(t\).

A directed path leaving the old vertices can only go to a \(q\) and possibly onward to \(t\). It cannot return. Hence old arcs acquire no bypass. Each new arc either enters a vertex of indegree one or leaves a vertex of outdegree one. In a DAG either condition excludes a second path. Conversely, restriction preserves acyclicity and every alternative path in the restriction would already exist in the full orientation. The restriction needs no terminal condition.

Every vertex lies on a length-four \(s,t\) path. For two vertices at positions \(i,j\) on their respective paths, routes via \(s\) and \(t\) give the upper bound
\[
\min(i+j,8-i-j)\le4.
\]
The terminal neighborhoods are disjoint with no edge between them, so \(d(s,t)=4\). This also handles disconnected \(G_0\). The construction has \(3|V_0|+2\) vertices and \(|E_0|+4|V_0|\) edges. Theorem 1 follows.

### Lemma 6 — CORRECT after the same repair

**PROVED, lines 55–63.** In the orientation of line 59, place \(x\) alongside the old graph between the \(p\)'s and \(q\)'s, and place \(h\) anywhere strictly between \(s,t\). This gives a topological order. Nonemptiness gives \(x\) positive indegree and outdegree. The old graph still cannot be left and re-entered.

For each \(v\), the vertices \(v,x\) are incomparable by reachability. From \(x\) one can go only to a \(q\) and then \(t\), and from \(v\) one cannot reach a \(p\), the only possible predecessor type of \(x\). An alternative path for either arc leaving \(p_v\) would make its two successors comparable. An alternative path for either arc entering \(q_v\) would make its two predecessors comparable. This checks all four types involving the old vertices or \(x\). The remaining arcs are covered by the single predecessor of each \(p_v\) and \(h\), and the single successor of each \(q_v\) and \(h\). Restriction proves the converse.

For distinct old vertices, any excursion outside the old graph that comes back uses at least four edges. It needs an exit through a private neighbor, a vertex among \(s,t,x\), and another private neighbor before returning. A four-edge route through \(s\) always exists. Thus the old-pair distance is \(\min(d_{G_0}(u,w),4)\), including infinite original distances. Every other pair is within three edges. In particular \(x\) links any two distinct private vertices in two steps, \(h\) reaches each old vertex in three, and \(s\) reaches each \(q_v\) in three with no shorter route. Therefore
\[
\mathrm{diam}H^+(G_0)=
\max\{3,\min(\mathrm{diam}G_0,4)\}.
\]

**Minor wording corrections, lines 43, 47, 59, 63.** A path may end at \(q_v\) immediately upon leaving \(V_0\), and may start at \(p_v\) when entering \(V_0\). Say that it cannot return after leaving. In line 47 use \(p_u,u,q_u\) when \(u=w\). In line 63 say “every **other** \(p_w\)” for the distance-two claim, since \(d(p_u,p_u)=0\).

## 3. Corollary 2 — CORRECT

**PROVED, lines 23, 27, 49–51.** For \(k=d-4>0\), orient the pendant path towards \(s\). The old source gets an incoming arc, every new internal vertex has both directions represented, and \(s_k\) becomes the unique source. The sink stays \(t\). Each new edge is a bridge, so it lies on no cycle and admits no bypass. A path between old vertices cannot make a detour through the pendant path. Restricting a solution to \(G_0\) proves the converse.

Every path from \(s_i\) to a vertex \(z\) of \(H\) passes through \(s\), giving \(d(s_i,z)=i+d_H(s,z)\le k+4\), with equality at \(i=k,z=t\). Old pairs are within four and new pairs within \(k\). For \(k=0\) use Theorem 1 directly, or define \(s_0=s\). For each fixed \(d\) the construction is polynomial. Its outputs satisfy both the exact and upper-bound restrictions, on yes- and no-instances alike.

## 4. Lemma 7 and Theorem 4 — CORRECT, with one WRONG sentence in the proof

**WRONG, line 75.** The assertion that “every directed path among new vertices has at most one arc after its first new vertex” includes the newly added hubs. Take two isolated old vertices \(u,w\). The rule gives the two-arc path
\[
y_A\to a_{uw}\to b_{uw}.
\]
**Repair.** Replace the assertion by “Both hubs are sources. After a path first enters an \(a\)- or \(b\)-vertex it can use at most one further arc, the matching edge, after which it ends.” This proves the needed acyclicity statement.

**PROVED, lines 69–82.** Restriction works because the old graph is induced. For the extension, the hubs and old graph feed into disjoint matched pairs, with no return to the old graph or either hub. Thus no cycle or new path between old vertices arises. For a fixed pair write \(a=a_{uw}\), \(b=b_{uw}\).

- The tail of the middle arc has that arc as its only exit.
- A bypass of \(y_A\to a\) could only enter through \(u\) or through \(b\to a\). The hub cannot reach \(u\). In the latter case \(b\) receives arcs only from \(w,y_B\), neither reachable from \(y_A\). The argument for \(y_B\to b\) is symmetric.
- A bypass of \(u\to a\) must finish \(w\to b\to a\), since the hubs are sources. This requires \(u\leadsto w\), whereas \(b\to a\) was chosen because \(w\leadsto u\). Acyclicity excludes both.
- A bypass of \(w\to b\) must finish \(u\to a\to b\). This requires \(w\leadsto u\), exactly the condition excluding \(a\to b\).

The rule works for incomparable endpoints as well. The construction adds an **undirected** edge for each pair. Computing the reduction requires no knowledge of a witness orientation.

**PROVED, lines 84–86.** Distinct old vertices have the three-edge pair route. Two vertices of the same gadget type are within two through their hub. An \(a\) reaches any \(b\) within three via \(y_A\) and the matched \(a\) of that \(b\). It reaches any old vertex within three via \(y_A\) and an \(a\) incident to that vertex. Such an \(a\) exists because the input has at least two vertices and uses ordered pairs. The \(b\) case is symmetric. Each hub is within two of all old vertices and the opposite gadget type. The hubs have disjoint neighborhoods and a length-three route through a matched pair. This proves exact diameter three. In line 84, when a displayed route repeats a vertex, use the direct edge or shorten the walk.

The vertex count in line 86 is correct, and there are \(|E_1|+5n(n-1)\) edges for \(n=|V_1|\). Inputs of order below two can be mapped to the two-vertex edgeless graph before construction. Theorem 4 follows from unrestricted hardness and the certificate check in item 1.

## 5. Theorem 3 — CORRECT

**PROVED, lines 29, 65, 86–88.** The graph \(C(G_1)\) is nonempty and has diameter three on every allowed input. Lemma 6 therefore gives \(\max(3,\min(3,4))=3\). Lemma 7 extends a cover orientation, and Lemma 6 then supplies precisely the prescribed terminals. Conversely, restricting twice gives an acyclic non-transitive orientation of \(G_1\). The composition has \(3(n+2n(n-1)+2)+4\) vertices and polynomially many edges. The same outputs establish hardness for diameter at most three. This completes the claims in lines 9 and 23–31.

## 6. Earlier work on Theorem 4 — CORRECT as an open bibliographic qualification

**Literature check, lines 35, 106, 111, 114.** I found no reference establishing NP-hardness of cover-graph recognition specifically at diameter three. Nešetřil and Rödl’s Theorem 1.1 gives the unrestricted result. Their proof uses Construction 2.3, with separate gadgets indexed by paths, and states no diameter-three bound. Brightwell’s abstract describes another proof of unrestricted recognition hardness. I could access the abstract only, so whether his construction yields a stronger restriction remains unresolved. [Nešetřil and Rödl, §§1–2](https://cmuc.karlin.mff.cuni.cz/pdf/cmuc9502/nesetril.pdf) · [Brightwell, *On the complexity of diagram testing*](https://doi.org/10.1007/BF01108825)

I searched the web for cover-graph recognition, diagram testing, bounded diameter, diameter three, and non-transitive st-orientations with diameter restrictions, including arXiv-targeted searches. The limited evidence supports retaining the uncertainty in line 106. I make no priority claim.

## 7. Computations and their limits — CORRECT for the included checks, GAP in reproducibility of line 102

**COMPUTED, lines 92–98.** Both checksum manifests verified. The supplied runner exited successfully and its output matched the archived output byte for byte. I independently enumerated edge directions, pruning a partial orientation only when it already contained a cycle or a bypass. I tested an arc by deleting it and searching from its tail to its head, checked for a return path to detect cycles, and computed undirected distances by breadth-first search.

| Check | Independent result |
|---|---|
| Lines 94–96, `check.py` lines 117–148 | The 400 seeded instances gave 14 yes and 386 no. For orders 1–4 the cover counts were \(1,2,7,41\). All 75 labelled inputs agreed for \(H\), the length-one extension and \(H^+\). All three diameter checks passed. |
| Line 95, `check.py` lines 136–141 | Omitting either private-vertex family gave 7 disagreements each, split as 1 on order two and 6 on order three. |
| Line 97, `check.py` lines 149–173 | The counts were \(3,19,219,4231\), totaling **4,472**. All extensions passed. The diameter was three throughout. The uniform middle-edge control failed on all 18 nonempty valid orientations of order three. |
| Line 98, `check.py` lines 174–201 | All **241** forward compositions passed, with prescribed terminals and diameter three. The supplied program checks that the oriented edge multiset matches the constructed graph. |

**PROVED, `check.py` lines 13–56.** The topological search tests that earlier neighbors of a new vertex form a reachability antichain. Two comparable earlier neighbors give a bypass to the new vertex, and every new bypass must arise this way because the new vertex is last in the prefix. The predecessor and successor tests enforce the terminal conditions. The memoized state retains the placed set, reachability and the outgoing-edge flags needed for future choices. The random comparison is a control on this implementation. The composed search covers only the forward witnesses, as lines 98–100 say.

**CORRECT, line 100.** A triangle forces a transitive arc in every acyclic orientation. In a proper three-colouring oriented upwards, a bypass can have at most two edges, and two would form a triangle with the bypassed arc. The cited eleven-vertex minimum therefore suffices for the claimed limitation through order ten. For precision, write “a directed path of positive length” in line 97 and “orders 1 through 4” in lines 95–96. [Chvátal, *The minimality of the Mycielski graph*, abstract](https://www.researchgate.net/publication/225645194_The_minimality_of_the_mycielski_graph)

**GAP in reproducibility, line 102.** The separate program and its run record are absent from the frozen package. I could verify the totals independently of that run. The connected unlabelled counts through order nine sum to \(273{,}193\). Omitting the \(p\)'s makes every old edge form a triangle with \(s\), and omitting the \(q\)'s does the same with \(t\). For a connected input of order at least two, each control therefore disagrees exactly on the cover graphs. Through order seven these are precisely the connected triangle-free graphs, giving \(1+1+3+6+19+59=89\) after excluding the singleton. The singleton agrees in both controls. These counts corroborate the reported numbers. The separate execution remains unaudited. [Connected graph counts, OEIS A201922](https://oeis.org/A201922) · [Connected triangle-free graph counts, OEIS A024607](https://oeis.org/A024607)

**Additional independent computation outside the report’s range.** I tested the 11-vertex Grötzsch graph, built from a five-cycle, five independent copies adjacent to the original neighbors of their respective vertices, and one vertex adjacent to all five copies. It was triangle-free. Exhaustive branching on its 20 edges, pruning cycles and alternate paths, gave **zero** acyclic non-transitive orientations. The measured diameters of \(H\), the length-one extension, \(H^+\), \(C\), and \(H^+\circ C\) were respectively **4, 5, 3, 3, 3**. The negative answers for the enlarged graphs follow by restriction. I measured their diameters and did not enumerate their orientations. This extra case leaves the report’s description of its own computational limits accurate.
