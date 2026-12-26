# Referee review of report 162, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-162](../papers/transparent-rectangle-visibility-14-edges/paper.md), which it calls frozen v1; the line numbers refer to it. Line numbers given for ANS-934 refer to the complete report, not to the excerpt included here. The saved record of a control run and two links were repaired afterwards; this was not reviewed again. The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `8819809afe77a99a023d6de128d4fa25339c7130053972d73a85ca20828fed3f`.

**No claim withdrawn.** I find both theorems **CORRECT**. Conjecture 11 has a computer-assisted proof. I independently obtained interval representations for every connected graph with 1–14 edges and reproduced the two exceptions at 15 edges. Conjecture 12 has a complete hand proof, including all three cases with triangles.

I found one **GAP** in the saved record of a control experiment and two **WRONG** relative paths. The control succeeded on rerun. These issues do not affect either theorem.

The requested prefix matches the SHA-256 of `SHA256SUMS`, and all 17 entries matched their files. Line numbers below refer to that frozen version. Program names are relative to `programs/`, and output names to `programs/output/`.

## 1. Source, definition and interval decomposition

**CORRECT — PROVED.** `paper.md` lines 9, 13–25, 29–31, 105, 111–113. The original paper requires non-overlapping axis-parallel rectangles and adjacency **if and only if** a horizontal or vertical line meets both interiors. Transparency allows the line to pass through other rectangles. The problem is in the plane. The conjecture numbers, parameter ranges, and uses of Theorems 2, 3 and 6(iii)–(iv) agree with the source. [JK, abstract and §1, pp. 1–2](https://arxiv.org/pdf/2506.14522v1#page=1) · [Theorems 2, 3 and 6, p. 3](https://arxiv.org/pdf/2506.14522v1#page=3) · [Conjectures 11 and 12, §7, p. 14](https://arxiv.org/pdf/2506.14522v1#page=14)

The follow-up uses disjoint rectangles and transparent sight lines. Its abstract states the biconditional explicitly. Its multipartite classification, result for \(D_n^2\) with \(n\ge15\), and multipartite edge bound agree with the scope described at line 105. Its intersecting variant in §5 allows a different class of representations. For the bibliography at lines 105 and 112, credit **all five authors** or use “Buahong et al.” The entry currently gives only the first three. [Follow-up, abstract and author list](https://arxiv.org/abs/2511.22660v1) · [§§1, 3–5](https://arxiv.org/pdf/2511.22660)

**The exact edge-partition equivalence is proved in `paper.md`, Lemma 1, lines 29–31**, and in the bundled `reviews/ANS-934-codex-hunt-graphdrawing.md`, §3.1, lines 105–122. I found the geometric definition in the two cited papers and no explicit two-interval-graph equivalence there. Cite Lemma 1 for that equivalence. The formalization also spells out the open-interior convention in `Defs.lean` lines 107–139 and 381–401, and the two predicates in `CyclePowerComplements.lean` lines 643–654 and 672–688.

For distinct \(u,v\), a vertical witness is exactly a point of \(X_u\cap X_v\), and a horizontal witness is exactly a point of \(Y_u\cap Y_v\). Simultaneous witnesses give a point in both rectangle interiors. Thus the two intersection graphs partition the edges. Conversely, take the Cartesian products of the two interval models, assigning every vertex an interval on each axis, including isolates. Edge-disjointness prevents simultaneous overlap and the union gives exactly the prescribed adjacencies.

There is a short way to cover even the stricter reading of “disjoint” in the abstract. In either interval graph, order the vertices by left endpoint and let \(r_i\) be the greatest index among \(i\) and its later neighbors. For \(i<j\), adjacency is equivalent to \(j\le r_i\). The intervals \([3i,3r_i+1]\) have positive interior overlap on edges and positive separation on nonedges. The products are therefore disjoint even as closed rectangles. This also supplies the converse for the order test used below.

## 2. Conjecture 11

### Enumeration and canonical form

**CORRECT — PROVED.** `paper.md` lines 41–49, `trvg14.cpp` lines 18–55 and 131–142. A connected graph with at least two edges either loses a cycle edge while remaining connected or is a tree from which one deletes a leaf **and its incident edge**. The program reverses both operations on every representative. The single vertex is immediate, and the empty graph and arbitrary isolated vertices pose no problem. The abstract, line 49 and `README.md` line 7 should say **1–14 edges** when giving 603,927. Including the connected one-vertex graph gives 603,928.

The canonicalization is sound for the following reasons.

- Refinement sorts signatures containing the old color and the multiset of neighbor colors. It cannot merge old cells. Individualization at line 51 can leave gaps in the color numbers, so `k0` at line 32 can overcount cells on the first pass. That pass always compresses the colors. Even an early return then leaves an invariant partition refining the input. The search needs this property and eventual individualization to singletons. It can tolerate incomplete refinement.
- The selected cell is invariant under relabeling, with ties resolved by color. The skip at line 49 compares the neighborhoods outside the two candidates. Their transposition is a color-preserving automorphism, whether they are adjacent or independent. The discarded branches have equivalent leaves.
- Each leaf records a full labeled adjacency triangle. At \(n\le16\) it needs at most 120 bits, leaving the high byte for \(n\). Equality of keys implies isomorphism. The hash table compares the full key even when hashes collide. Conversely, isomorphic inputs give the same minimum by the branch argument.
- A connected \(e\)-edge graph has at most \(e+1\) vertices. The 16-vertex arrays and masks cover the 15-edge run. For marked cores, \(|V(H)|\le e(H)\), so the augmented order is at most 14. All reported edge-mask shifts have \(m\le26\).

**CORRECT — COMPUTED.** `paper.md` lines 45–51, `all14.txt` lines 1–29, `all15.txt` lines 1–33. The counts for \(e=1,\ldots,15\) agree term by term with the connected-graph sequence, starting after its zero-edge term. [OEIS A002905](https://oeis.org/A002905)

I also recomputed the counts independently by Burnside's lemma. For each permutation cycle type on \(n\le16\) vertices, a cycle of length \(d\) gives \(\lfloor(d-1)/2\rfloor\) pair orbits of length \(d\) and, for even \(d\), one of length \(d/2\). Two distinct cycles of lengths \(b,d\) give \(\gcd(b,d)\) orbits of length \(\mathrm{lcm}(b,d)\). I averaged the products of \(1+y^{|O|}\) over the cycle types with their permutation weights, then extracted connected counts from the multiset identity for connected components, through \(y^{15}\). The resulting totals agree with both enumerations.

| Edges | Connected classes | Independent failures |
|---|---:|---:|
| 1–5 | 1, 1, 3, 5, 12 | 0 |
| 6–10 | 30, 79, 227, 710, 2,322 | 0 |
| 11–14 | 8,071, 29,503, 112,822, 450,141 | 0 |
| 15 | 1,867,871 | 2 |

### Edge search, interval recognition and controls

**CORRECT — PROVED.** `paper.md` line 51, `trvg14.cpp` lines 57–94. Each mask assigns every edge to exactly one of two spanning graphs. Fixing edge 0 in one class removes only the symmetry exchanging axes. The 48 preliminary trials can accelerate success. Every rejection still requires all \(2^{m-1}\) even masks. In particular, a random failure cannot decide the answer.

`chordal` successively removes a vertex with a clique of surviving neighbors. This gives a perfect elimination order on success, and chordal graphs always allow the next removal. `atfree` computes components of \(G-N[c]\) for each \(c\), then checks every independent triple for the three required connections. The bit operations remove the closed neighborhood, and the component tests use the correct third vertex each time. These are precisely the two conditions of the [Lekkerkerker–Boland characterization](https://doi.org/10.4064/fm-51-1-45-64).

**CORRECT — COMPUTED.** `paper.md` lines 53–55, `trvg14.cpp` lines 96–125, `selftest.txt` lines 1–14. I reproduced the 33,867 labeled tests on orders 1–6, zero disagreements, the counts \(1,2,4,10,27,92,369\) up to isomorphism, and all six complete-bipartite controls. I extended the comparison to **all 2,097,152 labeled graphs on seven vertices**. The order test accepted 571,475, with **zero disagreements** against the main recognizer.

The order test works because an earlier vertex with a neighbor still unused must be adjacent to the next vertex placed. Once its last neighbor has been placed, it gives no further restriction. Concatenating component orders is valid. At line 54, replace the repeated terminal index \(k\) by a separate order length and quantify over **every** \(i<j<k\). At lines 51 and 55, “all colorings up to exchanging colors, stopping on success” matches the implementation.

**CORRECT — COMPUTED, with a PROVED implication.** `paper.md` lines 23, 41–57, `trvg14.cpp` lines 143–153, `all14.txt` lines 15–29, `ineq.txt` line 1. My independent program generated connected graphs through 15 edges using an invariant to select candidate buckets and explicit adjacency-preserving bijections to decide duplicates. An initial version that merged equal invariants undercounted from seven edges onward. I discarded that run and repeated the entire enumeration with exact isomorphism checks.

For each edge split I searched left-endpoint orders and checked every pair against the rightmost-neighbor endpoints on each axis. All **603,927** representatives through 14 edges passed. Equality in Lemma 2 occurred once at 12 edges and three times at 14 edges. The reported maximum of 979 trials is specific to the frozen run and includes preliminary trials, which can repeat.

The positive witnesses and the component argument prove the lower bound with finite computation. Independently, \(K_{3,5}\) is triangle-free and has \(15>2(8)-2\) edges, proving sharpness by Lemma 2.

### Exactly 15 edges

**CORRECT — COMPUTED for completeness, PROVED for the two exclusions.** `paper.md` line 56, `all15.txt` lines 30–33. My independent run found the same two failures among **1,867,871** connected classes at 15 edges. In the first saved edge list the parts are \(\{0,6,7\}\) and \(\{1,2,3,4,5\}\). In the second they are \(\{0,5,6,7\}\) and \(\{1,2,3,4\}\), with just \(7\!-\!4\) missing. Both exceed the bipartite bound by one. [JK, Theorem 2, p. 3](https://arxiv.org/pdf/2506.14522v1#page=3)

The word **connected** matters here. For arbitrary finite graphs at 15 edges, either obstruction may also have isolated vertices. Any graph with two edge-bearing components has at most 14 edges in each and is representable.

### Reduction and constructive test

| Item | Verdict | Reason |
|---|---|---|
| Components, `paper.md` lines 41, 61 | **CORRECT — PROVED** | Separate bounding boxes in both coordinates prevent all cross-component sight lines. A single rectangle covers an isolate. |
| Trees, line 62 | **CORRECT — PROVED** | Each child gets a separate interval inside the parent's free projection and a fresh interval on the other axis. Only the parent is seen, and the fresh axis is available for the next generation. |
| Cyclic graphs, line 63 | **CORRECT — PROVED** | A surviving cycle keeps the remainder nonempty and connected. Reversing leaf deletion adds one vertex with exactly one earlier neighbor each time. This proves the attached-tree description and excludes attachments to two core parents. Each mark costs at least one edge. |
| Leaf replacement, line 63 | **CORRECT — PROVED** | On the seeing axis the common open subinterval meets no third interval, since the original leaf had degree one. On the free axis the leaf interval meets nothing else. Disjoint subdivisions on both axes work simultaneously even for marks seeing along opposite axes. |
| Largest marked sets, lines 64–66 | **CORRECT — PROVED** | Extend any admissible set to size \(\min(14-e(H),|V(H)|)\), then delete the surplus leaves. Testing every subset of that size on one representative suffices. |
| Finite counts, line 66, `trvg14.cpp` lines 154–163, `reduce.txt` lines 1–12 | **CORRECT — COMPUTED** | I recovered all 12 core counts, totaling 28,584, and independently tested all 170,974 maximum-size markings successfully. These counts include markings equivalent under automorphisms. |
| Earlier program, line 66 and `paper.md` line 99, `codex/reproduce.cpp` lines 17–67, 70–116, 124–166 | **CORRECT — COMPUTED** | The source occurs verbatim in the bundled answer. My rerun matched all 12 output rows, totaling 233,892 markings of all allowed sizes. Lines 149–162 cover old endpoints, a return to the initial vertex, and a return to an internal vertex leaving a cycle of length at least three. The completeness proof is in the bundled answer, lines 141–150. |

**CORRECT — COMPUTED.** `paper.md` lines 66, 98, `attach_check.py` lines 13–59, 61–109, 111–148. I reran seeds 1, 2 and 3 with 2,000 samples each. All 1,426 trees and 4,574 cyclic samples passed the exact visibility comparison, with 5,446 marked core vertices in total. The negative control returned `True` on all three runs. In the seed-7 control, moving rectangle 7 onto rectangle 0's \(x\)-interval caused double overlap for \((1,7)\) and changed visibility for \((2,7)\) and \((5,7)\).

The fallback at lines 82–83 starts at mask 400. Since \(m\le14\), the following \(2^m\) consecutive integers already cover every residue modulo \(2^m\). The sampled construction is a control. The proof of arbitrary attachment is at lines 62–64 of the paper.

**GAP — saved control evidence, repairable.** `run_all.sh` line 17 pipes the attachment test through `head -1`. This discards the control printed at `attach_check.py` line 148. Also, `bad=False` would still return success. The three lines in `attach_check.txt` establish only the sample comparisons. Preserve both lines, require `bad` to be true, and invoke Python directly so that its failure propagates. The direct reruns above resolve the factual question for this review.

## 3. Conjecture 12

**CORRECT — PROVED.** `paper.md` lines 33–37. In one projection, order intervals by nondecreasing right endpoint, breaking ties arbitrarily. Every later neighbor of \(v\) contains a common point just to the left of \(r_v\), since the family is finite. The later neighbors form a clique. Counting each edge and each triangle at its first vertex gives
\[
e(P)=\sum_v d_v,\qquad t(P)=\sum_v\binom{d_v}{2}.
\]
Since \(d\le\mathbf1_{d>0}+\binom d2\) and the last vertex has no later neighbor, \(e(P)\le n-1+t(P)\). The two projections have disjoint edges, hence disjoint sets of monochromatic triangles. Mixed triangles can only increase the available upper bound. This proves \(m\le2n-2+t\), including \(n=1\).

**CORRECT — PROVED.** `paper.md` lines 70–87. Writing \(n=2a+s\) gives degree \(s-1\). A triangle requires each clockwise gap to exceed \(a\), and these three inequalities also suffice because the reverse arc contains the other two gaps. The residual sum is \(s-a-3\). Choosing a starting vertex and an ordered weak composition counts each triangle exactly three times, including triangles with equal gaps. Hence
\[
t=0\quad(s<a+3),\qquad
t=\frac n3\binom{s-a-1}{2}\quad(s\ge a+3).
\]

The only positive residual-count cases have the following values. I also enumerated the vertex triples directly in each row.

| \((a,n)\) | Clockwise gaps up to rotation | \(m\) | \(t\) | \(m-(2n-2+t)\) |
|---|---|---:|---:|---:|
| \((3,12)\) | \(4,4,4\) | 30 | 4 | 4 |
| \((3,13)\) | \(4,4,5\) | 39 | 13 | 2 |
| \((4,15)\) | \(5,5,5\) | 45 | 5 | 12 |

For the remaining triangle-free cases the excess is \(2,n/2+2,n+2\) for \(s=5,6,7\), respectively. All are positive. The check at line 89 also works, with \(t=28\) and \(49<54\) at \((3,14)\). The two outer ranges needed for the classification are precisely [JK, Theorem 6(iii)–(iv), p. 3](https://arxiv.org/pdf/2506.14522v1#page=3).

**CORRECT — COMPUTED.** `paper.md` lines 95–97, `conj12.py` lines 4–22, `trvg14.cpp` lines 127–130, `conj12.txt` lines 1–13 and `dn.txt` lines 1–6. I reproduced the 152 checks for \(3\le a\le40\), \(2a+4\le n\le2a+7\), and the six direct recognition outputs. The negative cases \(D_{11}^3,D_{13}^4\) used \(48+2^{21}\) and \(48+2^{25}\) trials. The four positive searches stopped at a witness. Line 97 should say “exhaustive on rejection.” The general proof requires none of these numerical controls.

## 4. Reproduction and editorial corrections

- **WRONG — links.** `paper.md` line 5 and `README.md` line 3 point two directories up for the earlier answer. Both links fail in the frozen package. Use the bundled `reviews/` directory and retain the existing basename. At `paper.md` line 56 the package-relative path is `programs/output/all15.txt`.
- **CORRECT — scope, with wording corrections.** `README.md` lines 7–10 and `paper.md` lines 93–101 identify the relevant programs. Line 101 overstates the controls. The small tests compare recognizers, the counts check enumeration, and the coordinate samples exercise representations. Lemma 1 is justified by its proof. The C++ `all` and `reduce` modes print failures and can still exit successfully, so reproduction requires reading their failure counts.
- **Verification limit.** My direct reruns of the frozen `all 15` and `all 14` commands reached my 180-second and 95-second cutoffs, respectively. I verified their mathematical results through the completed independent enumeration and inspected both frozen logs. The maximum of 979 trials comes from the supplied logs. I reproduced `selftest`, `dn`, `conj12.py`, `attach_check.py` and the earlier C++ table directly. The independent enumeration also checked maximum markings and equality counts. I left the frozen package untouched.

**Final assessment.** Theorem 1 is **CORRECT — PROVED with a finite COMPUTED step**. The two connected 15-edge exceptions are **CORRECT — COMPUTED**, with hand proofs of both exclusions. Theorem 2 is **CORRECT — PROVED**. The saved-control gap and the editorial corrections require no change to either argument.
