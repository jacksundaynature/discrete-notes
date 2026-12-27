# Independent referee report on *Semi-connectedness from the highest ascent coefficient*, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-244](../papers/semi-connectedness-ascent-symmetry/paper.md) in a separate session of the same kind of system as the author. The reviewer found all three implications correct and independently reproduced the component and coefficient calculations. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The original heading is moved above the verdict and the version reviewed is identified. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `f0e206c384696906f5e79d33ffce1c4ef45ba4ba8b56e08ef0e327b4b248ddcb`.

CORRECT

**PROVED — CORRECT.** The three sufficient conditions in `paper.md`, lines 22–28, follow from the cited source and sink theorem, the symmetric factor theorem, and the finite calculations below. The hypothesis throughout can be symmetry of the highest ascent coefficient \(F_G\). I found no missing graph type, invalid use of symmetry, or counterexample to the stated results.

**COMPUTED — CORRECT.** I independently reproduced the small-component classification, the \(1,764\to55\to0\) middle-component calculation, all ten coefficient-vector digests, both seven-entry examples, and the 11,025 nine-vertex checks. I also ran both distributed programs with assertions enabled. Their outputs matched the saved transcripts byte for byte.

**OPEN.** The unrestricted implication in Question 5.2 remains outside these arguments. In particular, part 2 assumes two nontrivial ends, and part 3 assumes singleton interiors. The paper states these restrictions correctly.

## 1. Source, definitions, and general reductions

### PROVED — CORRECT. Question and hypotheses, lines 9–22 and 128–133

I read the relevant passages of Asgarli et al., arXiv:2612.31202v1, and Gillespie, Pappe and Salois, arXiv:2412.10556v2.

- [1, pp. 2–3, Definition 1.2] uses proper positive-integer colorings, ascents on arcs whose tail has smaller color, and symmetry coefficientwise in \(q\).
- [1, p. 17, Definition 5.1 and Question 5.2] gives the reachability condition and question as stated in the report. The eight-vertex check on p. 18 concerns symmetry of the full function.
- [1, pp. 18–19, Lemma 5.4] gives the directed Hamiltonian path formulation for the condensation. In a DAG this is equivalent to total reachability, since consecutive vertices of a totally ordered topological ordering must be joined by arcs.
- [1, pp. 20–21, Theorem 5.7 and Remark 5.8] explicitly allows the weaker hypothesis of symmetric \(F_G\) for uniqueness of the source and sink SCCs.
- [2, Theorem 1.4] applies to products of quasisymmetric functions in countably many variables. The factors used at line 83 are nonzero homogeneous quasisymmetric functions.

Thus the paper accurately distinguishes the source question from its own sufficient conditions. The citations are [Asgarli et al., version 1](https://arxiv.org/abs/2612.31202v1) and [Gillespie, Pappe and Salois, version 2](https://arxiv.org/abs/2412.10556v2).

### PROVED — CORRECT. Optimal lists and condensation, lines 32–36

For a fixed increasing sequence of colors, a proper coloring determines an ordered list of nonempty independent sets and conversely. Its contribution to the corresponding monomial has coefficient one at its ascent score. This proves the claimed interpretation of \(f(\alpha)\). Permuting the variables gives the rearrangement criterion. Reversing all arcs and reversing the block order preserves the score, which proves the reversal assertion.

Every refinement of an independent block into singletons preserves every edge comparison. Consequently the maximum score equals the maximum over permutations. If \(d_D\) is the internal maximum of SCC \(D\) and \(e\) is the number of external arcs, then the upper bound
\[
e+\sum_D d_D
\]
is attained by concatenating optimal permutations in topological order. Equality requires every summand to attain its bound. This proves both directions of the optimality criterion, including for tied lists.

In a finite DAG with unique source and sink, following predecessors and successors places every vertex on a source-to-sink path. Paths lift through SCCs. For incomparable components, the union of their strict predecessor sets is downward closed and excludes both components. Process that union first, then take one optimal starting letter from each of the two components together. There is no edge between them, and concatenation of the remaining internal orders in a compatible order completes an optimum. Thus the largest attainable block size is at least two. Rearrangement puts a block of that size first and, separately, last.

## 2. Part 1 and the small ends

### PROVED — CORRECT. End obstruction, lines 24 and 38–42

Assume failure of semi-connectedness and use reversal to put the block restriction at \(C\). The incomparable interiors are singletons \(a,b\). No interior singleton can appear initially because each has an incoming external arc. The restriction of a first block to \(T\), when nonempty, is an optimal internal first block with no external input at any of its vertices. Thus the initial size is at most \(1+t\), with \(t\) as defined at line 38.

Process \(C\) and the strict interior predecessors of \(a,b\). The chosen first block of \(T\) can now accompany \(a,b\) because its vertices have no external inputs, and \(T\) has no external outputs. Finish the interiors before continuing \(T\). For \(t=0\) simply use \(a,b\) alone. This gives size \(2+t\), contradicting symmetry. The proof does not require all of \(T\) to wait for the interiors.

For order four, if a directed four-cycle exists, an optimal order must lose at least one cycle edge. A rotation satisfies both chords when both are present, since each chord permits two consecutive starting positions and the two sets intersect in exactly one position. With one or zero chords there are respectively two or four successful rotations. Losing exactly one cycle edge forces the other three in order.

Without a four-cycle, take a directed triangle. The fourth vertex needs both an in-neighbor and an out-neighbor on it. If an in-neighbor is followed by an out-neighbor, insertion produces a four-cycle. With three neighbors of both kinds such a transition is unavoidable. With two neighbors the only remaining possibility gives two triangles sharing an edge. Losing that common edge alone is attainable and necessary for a one-edge loss. The two middle vertices can exchange places, with the endpoints fixed. Hence neither end admits a tie. The smaller cases and tournaments also have the stated property.

## 3. Part 2, two nontrivial ends through eleven vertices

### PROVED — CORRECT. Size reduction and exclusion of triples, lines 46–52

Failure requires two incomparable interiors. With singleton interiors, avoiding part 1 costs at least \(5+5+2=12\) vertices. Otherwise four nontrivial components already cost twelve. Three nontrivial components require another interior vertex, so their orders are \(3,3,3\) or \(4,3,3\) up to permutation, with one or two singletons as the budget permits.

Every initial or final block uses at most one vertex from each nontrivial SCC and no interior singleton. If a triple occurs, symmetry supplies both an initial and a final triple. In particular there is a free last letter of \(C\) and a free first letter of \(T\). Hold back that last letter of \(C\), process the strict interior predecessors of two incomparable components, and tie their starters with the two free letters. The held letter has no external output and the early letter no external input, so the four-letter block is feasible. This contradicts the initial bound. Using just one free end letter similarly gives a triple once the maximum is two.

Initial and final pairs must therefore use \(B\) with \(C\) and \(B\) with \(T\), respectively. This supplies the two required freedoms of \(B\), possibly in different orders. A tie in \(C\) can be enlarged by a free first letter of \(B\), and a tie in \(T\) by a free last letter of \(B\). If the two singletons are incomparable, hold back a free last letter of \(B\) after processing \(C\) and the rest of \(B\). It can join both singletons. Hence the singletons form a chain. A singleton incomparable with \(B\) can join any internal tie in \(B\) after its predecessors have been processed. In each component, consecutive letters of an optimal order must consequently be adjacent, and a backward consecutive edge would improve on swapping. They form a directed chain.

A strict interior predecessor and successor of \(B\) would use both singletons and imply totality. Reverse if necessary to make \(B\) minimal. The first singleton \(a\) is then incomparable with \(B\). If a possible last letter of \(C\) missed \(a\), it could tie with \(a\) and a free starter of \(B\). If a starter of \(T\) had no singleton input, it could tie with \(a\) and a free last letter of \(B\) after finishing \(C\) and the rest of \(B\). These are precisely the two waiting conditions needed below.

### PROVED — CORRECT. Initial run and triangle rotation, lines 54–56

Until \(C\) is exhausted, \(a\) must wait, as must any later singleton and every starter of \(T\). Thus an initial run of pairs uses one letter each of \(C,B\). If its maximum length were below \(\min(m,b)\), finish \(C\) after a longest run and tie \(a\) with the next letter of \(B\). This is possible because \(B\) is minimal in the interior and incomparable with \(a\). Rearranging all those pairs to the front contradicts maximality.

For \(b=3\), the first three pairs exhaust \(B\). The fourth singleton must finish \(C\) when \(m=4\), and must be \(a\) when \(m=3\). Let the triangle order be \(r,s,t\). The two delayed orders in blocks 2–4 are \(r,s,t\) and \(s,t,r\). In the latter, \(s,t\) keep their old positions and \(r\) was free of inputs. No output of \(B\) to \(a\) is possible and all other potential external targets are later. Both maps are injective since the outside letters and suffix are recoverable and each operation on the triangle is invertible.

Symmetry makes the finite domain and codomain equinumerous. Composing the rotated map with the inverse of the unrotated map closes successful prefixes under rotation. Each triangle vertex must then be a free starter, contradicting the necessary input from \(C\).

### PROVED — CORRECT. Four-vertex middle and reversal, lines 58–60

The order budget forces \(m=t=3\) and one singleton \(a\). Every triangle vertex can be first and last, so \(C\to a\) and \(a\to T\) are complete. After three initial pairs, a fixed prefix and terminal rotation leave a four-letter chain \(a,T_1,T_2,T_3\) and one letter \(v\) of \(B\). Pairing \(v\) with \(a\) always works. A final pair requires \(v\) with \(T_3\), which is possible exactly when \(v\) has no output to \(T\). Equality of the sums forces equality for every prefix and rotation.

Now delay the four \(B\) letters one block. The fourth can share the first terminal block. In the second injection the new \(C\)-order is \(C_3,C_1,C_2\). Before each delayed \(B_i\) the available \(C\)-letters include every one previously strictly before \(B_i\). All other comparisons remain feasible. The same bijection argument allows every rotation of \(C\) in the original successful prefix with fixed \(B\)-order. Any sender to \(B_1,B_2,B_3\) could be third, violating strict precedence. Thus all inputs enter \(v=B_4\). Applying the argument to the reversed graph concentrates all outputs at \(u\), which has no input from \(C\). Since \(v\) has an input, \(u\ne v\).

### COMPUTED — CORRECT. Exhaustive middle check, lines 62–64

I used the three cycle types with extra arcs \(\varnothing,\{02\},\{02,13\}\) on \(01,12,23,30\). The shared-edge triangle type is excluded by its middle tie. The only free crossing choices are the ordered distinct \(v,u\), the nonempty input subset of \(C\), and the nonempty output subset of \(T\). Direct \(C\)-to-\(T\) arcs are automatically forward through \(a\).

My program generated block sequences indicating membership in the seven-letter chain only, the four-letter chain only, or both. For each internal optimum and each of the nine end rotations it recorded the masks of all permitted inputs and outputs, then summed over masks containing the required subsets. Every list has exactly one such sequence and internal orders. All 35 or 56 coordinates were required, including zeros.

| Choices | Positive constant over 35 placements | Also constant over 56 placements |
|---:|---:|---:|
| 1,764 | 55 | 0 |

This establishes the finite contradiction for part 2.

## 4. Part 3, singleton interiors through twelve vertices

### COMPUTED — CORRECT. Five-vertex classification, lines 68–77 and 92

I enumerated each assignment of absent, forward, or reverse on every unordered pair. I required an outgoing edge from every nonempty proper subset, which is equivalent to strong connectivity by considering a sink SCC. I minimized backward edges over all permutations, grouped optimal words by independent unordered first pair, and tested both adjacent positions in each three-letter tail. Canonical representatives were obtained by minimizing the sorted arc list over all relabelings.

| Order | Number of possible first pairs | Labeled strong graphs | Isomorphism classes |
|---:|---:|---:|---:|
| 3 | 0 | 2 | 1 |
| 4 | 0 | 66 | 4 |
| 5 | 0 | 6,528 | 61 |
| 5 | 1 | 930 | 10 |
| 5 | 2 | 480 | 4 |
| 5 | 4 | 60 | 1 |

No optimal independent initial triple occurred. For each graph with at least two first pairs, I checked the chain-or-tie alternative, the bound of two chains, and the existence of a possible last letter outside the union of any two chain-producing pairs. I also checked uniqueness of the ordered two-pair prefix in the four-pair type, disjointness of its two chain-producing pairs, and its six strict tails summed over first pairs. The five rows at lines 110–114 give exactly the five requisite classes.

For the example \(01,02,13,24,30,40\), the unique ordered two-pair prefix is \(\{1,2\},\{3,4\}\), followed by \(0\). It scores four, losing \(01,02\). The edge-disjoint triangles \(0130\) and \(0240\) require at least two losses, proving optimality.

### PROVED — CORRECT. End freedom and prefix deletion, lines 81–83

Only two five-vertex ends and two incomparable singletons can evade part 1. A free terminal starter gives a triple with \(a,b\). A final triple then requires a free last letter of \(C\), since \(T\) contributes at most two and both singletons have outputs. The resulting four-letter tie contradicts the initial bound of three. Reversal handles the other end. Consequently first and last blocks are internal to the respective ends and the maximum size is two. A last letter of \(C\) missing both singletons could join them, and the dual statement holds at \(T\).

If the only first pair is \(S\), then
\[
[M_\beta]F_{G-S}=f((2,\beta)).
\]
Indeed all comparisons involving \(S\) have fixed score, and one optimal extension exists. An improvement of the suffix would improve the full list. This equality gives symmetry on the remainder, which factors over weak components by score additivity and independent choices of colorings. The factors are symmetric by [2, Theorem 1.4].

The component containing \(a,b,T\) still has both incomparable singletons and sink \(T\). If the remaining source vertices there form a triangle, it is the source. Otherwise that induced graph is acyclic, and the unique source is a singleton because \(T\) has incoming arcs. Either way all interiors are singletons and part 1 applies. This contradiction gives at least two first pairs at each end read from outside in.

### PROVED — CORRECT. Active pairs and complete prefix list, lines 85–94

After activation, \(a\) can join a tie anywhere in the remaining source tail. Thus that tail has no consecutive nonedge in any optimum. Consecutive edges must point forward, and a three-letter tail with no possible tie has a unique optimal order here, as verified in the classification. Both singletons cannot be activated together, and \(y\) must point to \(b\) to prevent a triple at \(y\). If distinct pairs activated different singletons, every possible last vertex would belong to their union, contradicting the computed property of chain-producing pairs.

The list beginning with a first pair, finishing \(C\) strictly, tying \(a,b\), and finishing \(T\) strictly forces two initial pairs by symmetry. Every starter of \(T\) still needs a singleton. The only second pair involving a singleton is therefore \(z,a\) after activation. It leaves \(x\to y\to b\). There are at most two such prefixes and their \(b\) is the same. For an internal second pair the classification leaves exactly one ordered possibility in the four-pair type. Its two disjoint chain-producing pairs cannot both contain the same nonempty set of inputs to \(a\). Thus it coexists with at most one external prefix. If activation occurred, the remaining \(y\) cannot point to \(a\), so it points to \(b\). Without activation name an output neighbor \(b\). These cases give exactly the stated residual arc constraints.

### PROVED — CORRECT. Lower bound and vector comparison, lines 98–118

For each first pair, strict optimal source tail, and strict terminal optimum, the ordered blocks
\[
S,\ z,\ x,\ y,\ \{a,b\},\ T_1,\ldots,T_5
\]
give a distinct list of one fixed composition with three pairs. Here \(z,x,y\) denote the tail in its chosen order. Rearrangement gives the same lower bound for every placement of the third pair after two initial pairs. The bound is at least \(2w\), and \(6w\) in the four-pair case.

For a chain vector, each terminal word permits precisely the nondecreasing insertion gaps up to the first target of each chain letter. An adjacent tie has a unique chosen refinement by ordering the mixed pair with the chain letter first and a terminal pair by increasing label. In an optimum a backward adjacent edge is impossible, so testing for a missing forward edge suffices.

For the internal prefix, the strict orders on the three remaining outside vertices are \(yab,yba\) and additionally \(ayb\) when \(y\) misses \(a\). The extra ties are \(a,b\) immediately after \(y\), or \(y,a\) first when permitted. No terminal vertex can precede the first singleton, since each starter receives a singleton input. In the latter tie case only \(b\) remains to be inserted before its first target. This accounts for all ties omitted by strict chain comparisons.

Centering a vector at one coordinate is additive. Two vectors sum to a constant exactly when their centered vectors are opposites. At fixed \(Q\), keeping the greatest reference coordinate for each centered vector therefore preserves the largest possible constant. Repetition is valid in the search superset. The programs test a chain against itself through the single-vector test, since \(2v\) is constant exactly when \(v\) is constant.

### COMPUTED — CORRECT. Independent suffix enumeration, lines 106–120

I assigned the eight vertices to seven ordered blocks with one doubleton. For the three vertices outside \(T\) I used the arc sets \(01,12\), \(02\), and \(01,02\), respectively. I restricted the terminal order to an optimum, required tied terminal vertices to be independent, and chose a unique refinement of every tie. For each list I recorded a 15-bit mask of **all** outside-to-terminal arcs whose endpoints were strictly increasing. Summing over supersets of a requested mask counts exactly the compatible lists. Each coordinate fits in 20 bits since even \(8!<2^{20}\).

The table gives the largest constant coordinate attained before imposing the lower bound. A dash means no constant vector or sum occurred. The two-chain column allows repetition.

| Reversed terminal | \(w\) | Chain vectors | Internal vectors | One chain | Two chains | Internal alone | Internal + chain |
|---|---:|---:|---:|---:|---:|---:|---:|
| 03 12 24 34 40 41 | 30 | 31,744 | 15,424 | — | — | — | — |
| 03 12 23 24 34 40 41 | 15 | 31,744 | 20,480 | 2 | 4 | — | — |
| 03 12 23 24 31 34 40 | 15 | 31,744 | 20,480 | — | — | — | — |
| 03 12 14 23 31 34 40 | 15 | 31,744 | 20,480 | 2 | 4 | — | — |
| 03 12 14 23 24 31 34 40 | 10 | 31,744 | 27,136 | — | — | — | — |

All ten independently serialized vector streams matched both saved sets of SHA-256 digests. The constants \(2,4\) fall below \(w,2w\) respectively. No admissible sum survives. This proves the finite step of part 3.

For reversed terminal \(01,02,12,23,24,30,41\) and \(X=Y=\varnothing\), I obtained \(w=15\). The outputs for \(Q=14\) and \(Q=16\) were respectively
\[
(2,2,2,2,2,2,2),\qquad (55,55,55,52,46,40,40).
\]
The first example confirms that constancy alone would admit an insufficient count.

## 5. Programs, controls, and scope

### COMPUTED — CORRECT. Lines 124–126 and the saved outputs

I checked `check.py`, lines 7–69, 72–150 and 153–215, and `subsets.py`, lines 22–77, 80–145 and 148–247. The subset recurrence follows by removing the first vertex and counting its outgoing arcs to the remainder. A backward arc between consecutive maximizing choices would contradict optimality by swapping them. Thus the increasing-label test counts every independent pair exactly once. The external-edge test in `profile` also forbids both endpoints of an external arc appearing together.

Direct enumeration of proper surjective color assignments with one doubleton gave the following controls.

| Graph | One-pair vector |
|---|---|
| Outward fork \(01,02\) | \((0,1)\) |
| Diamond \(01,02,13,23\) | \((0,1,0)\) |
| Triangle \(01,12,20\) | \((0,0)\) |
| Four isolated vertices | \((12,12,12)\) |

For the nine-vertex family I assigned positions to the triangle and four-cycle in cyclic order, then to the two singletons. I recorded all allowed crossing arcs in a 14-bit mask and summed over supersets. None of the \(7^2 15^2=11,025\) nonempty-mask choices had a constant vector. With triangle \(0\to1\to2\to0\), singletons \(3,4\), cycle \(5\to6\to7\to8\to5\), and additional arcs
\[
0\to3,\quad 1\to4,\quad 2\to4,\quad
3\to5,\quad3\to6,\quad3\to7,\quad4\to8,
\]
I obtained 126 strict optima and \((0,20,35,35,35,25,15,0)\).

The independent program is `audit.py` in the assigned working folder. I ran it with `python3 -Bu audit.py`. I also verified all seven manifest entries and replayed the two release programs separately with `python3 -B`. Both exited successfully and reproduced their respective transcripts exactly.

## What failed

**COMPUTED.** My first independent suffix implementation counted both refinements of a mixed tie. It gave \((4,4,4,2,2,2,2)\) for mask 14. I fixed the refinement order and reran the full audit. The corrected control and all ten digests agreed. I found no corresponding error in the release.

**PROVED — CORRECT, with a redundant assertion.** In `check.py`, line 58, the test `any(e not in edges for w in tails for e in zip(w,w[1:]))` already succeeds on the independent initial pair. It gives no evidence about the tail. The preceding unique-tail test, the separate subset calculation at `subsets.py`, lines 64–76, and my direct tail tests cover the claim. For a more informative assertion, restrict the adjacent-edge test to `w[2:]` and test both directions. This does not affect the verdict.

## What I did not check

**OPEN / outside the audit.** I did not resolve the unrestricted question, exhaustively enumerate all oriented graphs through eleven or twelve vertices, or repeat the source authors’ SageMath computation through eight vertices. I checked the cited statements and their applicability, without independently reproving the underlying symmetric-function theorems. I did not audit the search history at line 130, the production-history statements at line 5, or Python-version portability. I ran the individual programs and checked the manifest and transcripts separately because the release wrapper creates temporary files in the read-only release directory.
