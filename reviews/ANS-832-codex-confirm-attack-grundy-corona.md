# ANS-832 — Review of Lemma 9 and Theorem 8, and further results

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about Lemma 9 and Theorem 8 in a draft of [AMR-2026-096](../papers/grundy-packing-well-covered-trees/paper.md); its line numbers refer to that draft. Afterwards the words "other than s" were added in the proof of Theorem 8, as the report asks, and Propositions 10 and 11 were added with their programs. Proposition 11 is from this report. Proposition 10 and the other later changes were not reviewed. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `cb5a368c2dc9734692c682571ee4847d0b8db28ed867bbd020b124c33a500897`.

**PROVED:** Lemma 9 and Theorem 8 are correct. Line 134 needs a minor wording qualification, supplied below.

**COMPUTED:** Every connected non-complete graph with at most eight vertices has a leaves-first greedy order satisfying the proposed stronger lemma. The same holds for all 874 non-complete graphs in the structured tests, including 544 graphs of radius at least seven.

**PROVED:** A further exchange lemma allows additional recolorings. Also, strict inequality holds for every non-complete cycle, and consequently for every connected non-complete graph with at most **14 vertices**.

**CONJECTURED / UNRESOLVED:** The statement for every connected non-complete graph remains unproved and unrefuted in this answer.

All distances below are measured in the original graph \(H\), not in a graph obtained by deleting earlier color classes.

## 1. Line-by-line review

Line numbers refer to the supplied `review-096r2/paper.md`.

### Lemma 9

| Line | Step | Verdict and justification |
|---|---|---|
| 128 | Statement of Lemma 9. | **CORRECT.** The recoloring in line 130 establishes the asserted upper bound. |
| 130 | “We have \(\Gamma_\rho\ge k\).” | **CORRECT.** The given greedy order attains color \(k\). |
| 130 | \(I=X_3\cup\{s\}\) is independent. | **CORRECT.** Distinct vertices of \(X_3\) have distance greater than three, and \(s\) has no neighbor in \(X_3\). |
| 130 | Give \(I\) and the leaves supported outside \(I\) color 1. | **CORRECT.** The base vertices in \(I\) are independent. Each remaining color-1 leaf has its support outside \(I\), and leaves are mutually nonadjacent. |
| 130 | Give the leaves supported in \(I\) color 3. | **CORRECT.** Distinct supports in \(I\) have distance at least two, so their leaves have distance at least four. No base vertex retains color 3. |
| 130 | Other base vertices retain colors in \(\{2,4,\ldots,k-1\}\). | **CORRECT.** The unique color-\(k\) vertex was moved, as was every color-3 vertex. Retained classes remain valid. |
| 130 | Conclude \(\chi_\rho\le k-1<\Gamma_\rho\). | **CORRECT.** Here \(k\ge4\) ensures that the newly used color 3 is at most \(k-1\). |

### Theorem 8

| Line | Step | Verdict and justification |
|---|---|---|
| 132 | If the radius is at least two, choose a center \(s\). | **CORRECT.** Its eccentricity is the radius, hence lies between two and six. |
| 132 | In radius one, choose a non-universal vertex \(s\); its eccentricity is two. | **CORRECT.** Such a vertex exists because \(H\) is not complete. A universal vertex gives distance at most two between any two vertices, while \(s\) has a nonneighbor. |
| 132 | Choose \(v\) at distance two and a common neighbor \(t\). | **CORRECT.** This follows from \(e(s)\ge2\) and a shortest \(s\)-\(v\) path. |
| 134 | Successive maximal \(i\)-packings \(X_i\subseteq R_i\) are realized by ordering their classes consecutively. | **CORRECT.** Maximality means every later vertex is within distance \(j\) of \(X_j\), for every earlier class \(j\). Thus all lower colors are blocked. Within \(X_i\), color \(i\) is available. |
| 134 | “A class avoids \(s\) if it contains a vertex at distance at most \(i\) from \(s\).” | **GAP, wording only.** The vertex must be **different from \(s\)**. The corrected construction is: choose \(u\in R_i\setminus\{s\}\) with \(d(s,u)\le i\), and extend \(\{u\}\) to a maximal \(i\)-packing of \(R_i\). That packing cannot contain \(s\). Every actual use below chooses such a distinct vertex. |
| 136 | Choose \(X_2\) containing \(t\), thereby excluding \(s,v\). | **CORRECT.** Both are adjacent to \(t\). |
| 137 | Choose \(X_3\) containing \(v\), thereby excluding \(s\). | **CORRECT.** \(d(s,v)=2\le3\). |
| 137 | No vertex of \(X_3\) is adjacent to \(s\). | **CORRECT.** This is true of \(v\). If another \(x\in X_3\) were adjacent to \(s\), then \(d(v,x)\le d(v,s)+1=3\), contradicting the packing condition. |
| 138 | For \(i\ge e\), any remaining vertex other than \(s\) can seed a class excluding \(s\). | **CORRECT.** Its distance from \(s\) is at most \(e\le i\). |
| 138 | For \(4\le i<e\le6\), only \(i=4,5\) need consideration. | **CORRECT.** |
| 138 | The vertices \(g_1,\ldots,g_i\) on the chosen geodesic have pairwise distances \(|j-\ell|\). | **CORRECT.** Every subpath of a shortest path is shortest. |
| 139 | Among \(g_1,\ldots,g_4\), at most two belong to \(X_2\) and at most one to \(X_3\). | **CORRECT.** Their index span is three; separation within these classes must be at least three and four, respectively. Thus at least one vertex remains. |
| 140 | Among \(g_1,\ldots,g_5\), the respective bounds for \(X_2,X_3,X_4\) are \(2,2,1\). | **CORRECT.** |
| 140 | Five covered vertices would require two in both \(X_2\) and \(X_3\), which is impossible. | **CORRECT.** The only possible \(X_3\) pair is \(\{g_1,g_5\}\). Every possible \(X_2\) pair—\(\{g_1,g_4\},\{g_1,g_5\},\{g_2,g_5\}\)—intersects it. Thus at most four vertices are covered. |
| 142 | The process eventually reaches \(R_k=X_k=\{s\}\). | **CORRECT.** Every preceding class is nonempty and excludes \(s\). The remaining set therefore decreases until only \(s\) remains. |
| 142 | \(k\ge4\), and Lemma 9 applies. | **CORRECT.** Both \(X_2\) and \(X_3\) were chosen without \(s\); line 137 gives the required nonadjacency. |
| 144 | A connected graph of radius \(r\) has at least \(2r\) vertices. | **CORRECT.** Every spanning tree has radius at least \(r\). A tree has radius \(\lceil D/2\rceil\), where \(D\) is its diameter, so it contains a path with at least \(2r-1\) edges. |
| 144 | At most 13 vertices implies radius at most six. | **CORRECT.** |

The qualifier at line 134 is an editorial repair; it does not change the construction or the theorem.

## 2. Computer tests of the proposed stronger lemma

For a leaves-first greedy coloring with largest color \(k\ge4\), the search tested these two sufficient conditions:

- **A:** No vertex of \(X_k\) has a neighbor in \(X_3\).
- **B:** For every \(s\in X_k\), some \(j_s\in\{2,\ldots,k-1\}\) satisfies
  \[
  d(s,X_{j_s})\ge j_s.
  \]

The witnesses found below satisfy one of these two conditions directly. They do not depend on the additional exchanges proved later.

For every successful order, the program constructed the resulting \((k-1)\)-coloring. A separate implementation then replayed the greedy algorithm on the full corona and checked every equal-color pair in the recolored corona.

### All connected graphs through eight vertices

For orders at most five, connected labeled graphs were generated and reduced to isomorphism representatives. For orders six through eight, the existing local copies of McKay’s connected graph catalogs were used. Their counts agree with the [catalog listing](https://users.cecs.anu.edu.au/~bdm/data/graphs.html).

| \(|V(H)|\) | Connected graphs | Complete graphs | Non-complete graphs certified |
|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 |
| 2 | 1 | 1 | 0 |
| 3 | 2 | 1 | 1 |
| 4 | 6 | 1 | 5 |
| 5 | 21 | 1 | 20 |
| 6 | 112 | 1 | 111 |
| 7 | 853 | 1 | 852 |
| 8 | 11,117 | 1 | 11,116 |
| **Total** | **12,113** | **8** | **12,105** |

**COMPUTED:** Every non-complete graph in this exhaustive graph range has a certified order. At most 13 sampled permutations were needed for any graph; the exhaustive-permutation fallback was never used.

The only graphs in this range for which no order satisfies the criterion are
\[
K_1,K_2,\ldots,K_8.
\]
Their failure is also **PROVED**: for \(K_1,K_2\), the largest color is below four. For \(K_n\), \(n\ge3\), all base colors are singleton classes, and the top vertex is adjacent to every lower base-color class. Thus neither A nor B can hold.

### Structured and larger graphs

| Family | Non-complete cases certified | Base order range | Radius range | Cases of radius \(\ge7\) |
|---|---:|---:|---:|---:|
| Cycles \(C_4,\ldots,C_{160}\) | 157 | 4–160 | 2–80 | 147 |
| Rectangular grids | 110 | 4–192 | 2–14 | 77 |
| Cycles with pendant paths | 162 | 4–630 | 1–35 | 107 |
| Random connected cubic graphs | 260 | 8–200 | 2–8 | 60 |
| Subdivided random cubic graphs | 60 | 32–300 | 7–35 | 60 |
| Two cliques joined by a path | 25 | 17–129 | 7–26 | 25 |
| Paths with random short chords | 100 | 16–160 | 3–40 | 68 |
| **Total** | **874** | | | **544** |

The specifications were:

- Grids: \(2\le r\le12\), \(r\le c\le16\).
- Pendant-path cases: cycle lengths \(3,4,5,6,8,10,14,20,30\); path lengths \(1,2,4,7,12,20\); attachments at one vertex, two specified vertices, or every cycle vertex.
- Cubic graphs: 20 samples at each order
  \[
  8,10,12,16,20,24,30,40,60,80,100,140,200.
  \]
- Subdivided cubic graphs: five samples at each base order \(8,12,20,30\), with every edge subdivided two, four, or six times.
- Clique pairs: clique orders \(3,5,10,20,40\), joined by paths of lengths \(12,14,20,30,50\).
- Short-chord graphs: 20 samples at each order \(16,24,40,80,160\), starting from a path and independently adding each eligible chord of length two through four with probability \(0.2\).

Graph generation used seed `8322026`; order sampling used seed `832`.

**COMPUTED:** All 874 non-complete cases have a successful order. The additional tested graph \(C_3\) is complete and fails, as expected. No tested non-complete \(H\) lacked a successful order.

These are existence certificates. Exact values of \(\chi_\rho\) and \(\Gamma_\rho\) were not computed for these larger graphs.

## 3. A further exchange lemma

The following incorporates both proposed conditions and permits additional exchanges.

**PROVED — Local exchange lemma.**  
Let a leaves-first greedy coloring have classes \(X_2,\ldots,X_k\), where \(k\ge4\). Fix
\[
q\in\{3,\ldots,k-1\}.
\]
Suppose \(X_k=A\mathbin{\dot\cup}B\), with:

1. \(d(a,X_q)\ge q-1\) for every \(a\in A\);
2. for each \(b\in B\), there is \(j_b\in\{2,\ldots,k-1\}\) such that
   \[
   d(b,X_{j_b})\ge j_b.
   \]

Then
\[
\chi_\rho(H\circ K_1)\le k-1<\Gamma_\rho(H\circ K_1).
\]

**Proof.** Define
\[
Y=\{x\in X_q:\ d(a,x)\le q-1\text{ for some }a\in A\}.
\]
Recolor as follows:

- Give all base vertices in \(X_k\cup Y\) color 1.
- Give the leaves supported in \(A\cup Y\) color \(q\).
- Give \(b'\) color \(j_b\) for each \(b\in B\).
- Retain all other colors.

First, the new base color-1 set is independent. Both \(X_k\) and \(Y\subseteq X_q\) are independent. The first hypothesis gives distance at least \(q-1\ge2\) between \(A\) and \(Y\). If \(b\in B\) and \(y\in Y\), choose \(a\in A\) witnessing membership of \(y\). Since distinct top vertices have distance at least \(k+1\),
\[
d(b,y)\ge k+1-(q-1)=k-q+2\ge3.
\]
Remaining color-1 leaves have supports outside this new base color-1 set.

For color \(q\), the retained base vertices are \(X_q\setminus Y\). Each \(a\in A\) has distance at least \(q\) from this retained set, by the definition of \(Y\). Hence \(a'\) has distance greater than \(q\) from it. Leaves supported in \(Y\) are also sufficiently far from retained \(X_q\), because the original \(X_q\) was a \(q\)-packing. The same conclusion for any \(b'\) assigned color \(q\) follows from the second hypothesis.

Among the new color-\(q\) leaves, supports in \(Y\) are mutually farther than \(q\); their distances from \(A\) are at least \(q-1\), and from any \(b\) assigned \(q\) are at least \(q\). Adding two pendant edges makes every relevant leaf-to-leaf distance greater than \(q\). Leaves supported at distinct top vertices are farther apart still.

For any other color \(j\), the only new vertices are leaves \(b'\) with \(j_b=j\). Their distances from the old class \(X_j\) are at least \(j+1\). Two such new leaves have supports in the top class, so their mutual distance exceeds \(k+2>j\).

All old color-\(k\) vertices have moved, and every new color is at most \(k-1\). The original greedy order supplies \(\Gamma_\rho\ge k\). ∎

Taking \(A=\varnothing\) proves proposed condition B. Taking \(q=3\) and \(A=X_k\) proves proposed condition A. In that case, the simpler recoloring that moves all of \(X_3\cup X_k\) to color 1 also works.

Two useful consequences are:

- **Mixed exchanges:** some top vertices can use the no-neighbor-in-\(X_3\) exchange while others use different missing-color exchanges.
- **Uniform exchanges at higher colors:** for any \(3\le q<k\),
  \[
  d(X_k,X_q)\ge q-1
  \]
  suffices: move \(X_q\cup X_k\) to color 1 and their leaves to color \(q\).

### Examples beyond the two global tests

**COMPUTED, with validity supplied by the lemma.**

On \(C_{14}\), label vertices \(0,\ldots,13\) cyclically. The order
\[
(11,1,13,10,2,9,5,6,8,0,3,7,4,12)
\]
gives the base-color vector
\[
(5,2,4,3,7,2,5,6,2,3,4,2,8,3).
\]
Neither global A nor global B holds. However,
\[
X_8=\{12\},\qquad X_6=\{7\},\qquad d(12,7)=5.
\]
The uniform exchange at \(q=6\) therefore removes color 8.

On \(C_{17}\), the order
\[
(0,8,3,5,6,1,12,14,9,16,10,13,2,11,7,4,15)
\]
gives
\[
(2,3,5,2,6,3,4,7,2,3,5,4,2,6,3,7,4).
\]
Here \(X_7=\{7,15\}\). Vertex 7 has no color-3 neighbor, while vertex 15 has no color-2 neighbor. A mixed exchange uses
\[
q=3,\quad A=\{7\},\quad B=\{15\},\quad j_{15}=2,\quad Y=\{5,9\}.
\]
It produces a six-coloring, although neither global test holds for this particular order.

## 4. Consequences for a hypothetical counterexample

**PROVED.** Suppose
\[
\chi_\rho(H\circ K_1)=\Gamma_\rho(H\circ K_1)=k.
\]
Then every greedy order, including every leaves-first order, uses exactly \(k\) colors.

For a fixed leaves-first coloring, define
\[
T=\left\{s\in X_k:
d(s,X_j)\le j-1\text{ for every }2\le j<k
\right\}.
\]
The local exchange lemma gives the stronger necessary condition
\[
\boxed{\quad
\text{For every }q\in\{3,\ldots,k-1\},
\text{ some }s_q\in T\text{ satisfies }
d(s_q,X_q)\le q-2.
\quad}
\]

Indeed, if this failed for a particular \(q\), take \(A=T\). Every remaining top vertex has a missing-color choice and can be placed in \(B\), contradicting \(\chi_\rho=k\).

For \(q=3\), this supplies a top vertex with both a color-2 neighbor and a color-3 neighbor, and with every lower color \(j\) within distance \(j-1\). Each neighbor of that vertex consequently sees every color \(j\) within distance \(j\).

If the top class is a singleton \(\{s\}\), the necessary conditions sharpen to
\[
d(s,X_2)=1,\qquad
d(s,X_j)\le j-2\quad(3\le j<k).
\]

These deductions do not require minimality of the counterexample.

### Why the neighbor observation alone does not force \(k+1\)

**PROVED obstruction to that pointwise inference.** On \(C_7\), the leaves-first order
\[
(0,3,1,4,5,6,2)
\]
gives
\[
(c(0),\ldots,c(6))=(2,3,7,2,4,5,6).
\]
The top vertex 2 has neighbors of colors 2 and 3, and sees every lower color \(j\) within distance \(j-1\).

Nevertheless,
\[
\Gamma_\rho(C_7\circ K_1)=7.
\]
The displayed order proves the lower bound. For the upper bound, every greedy color-1 class contains exactly one vertex from each corona pair, leaving seven vertices. To attain color 8, these remaining vertices would have to receive distinct colors \(2,\ldots,8\). Let the unique color-2 vertex have support \(u\in C_7\). Some support \(v\) has distance three from \(u\). Its remaining corona representative is therefore farther than two from the unique color-2 vertex and could not have color 2 blocked—a contradiction.

The difficulty with postponing a neighbor is precise: its witness for its **own** old color is itself. Removing it removes that witness. The neighborhood saturation statement does not preserve all blockers needed for a higher color.

This example does not refute the existential stronger lemma: other orders of \(C_7\) satisfy it.

## 5. Strict inequality for every non-complete cycle

**PROVED.** For every \(n\ge4\),
\[
\Gamma_\rho(C_n\circ K_1)>\chi_\rho(C_n\circ K_1).
\]

For \(4\le n\le11\), Theorem 8 applies. For every \(n\ge12\), the following construction gives
\[
\chi_\rho(C_n\circ K_1)\le6<7\le
\Gamma_\rho(C_n\circ K_1).
\]

### Six-color upper bound

Use circular concatenations of these base-color words:
\[
\begin{aligned}
W_6&=(1,2,1,4,1,5),\\
W_7&=(1,2,1,4,1,5,6),\\
W_9&=(1,2,1,4,1,5,1,2,6),\\
W_{11}&=(1,2,1,4,1,5,1,2,1,4,6).
\end{aligned}
\]
Give the leaf of every base color-1 vertex color 3; give every other leaf color 1.

Any circular concatenation of these words is valid. The minimum gaps between consecutive base occurrences, whenever there is more than one occurrence, are:

| Color | Minimum circular gap |
|---:|---:|
| 1 | 2 |
| 2 | 3 |
| 4 | 5 |
| 5 | 6 |
| 6 | 7 |

These bounds hold within words and across their boundaries. In particular, color 6 occurs only at the end of words of length at least seven. Base color-1 vertices are independent, so their color-3 leaves have mutual distance at least four. No base vertex has color 3.

Every \(n\ge12\) is representable using these word lengths. The six initial lengths are
\[
\begin{array}{lll}
12=6+6,&13=6+7,&14=7+7,\\
15=6+9,&16=7+9,&17=6+11,
\end{array}
\]
and adding copies of \(W_6\) handles every larger length.

### Seven-color greedy lower bound

For \(n\ge12\), seven consecutive cycle vertices \(0,\ldots,6\) form an isometric path. After all corona leaves, process these vertices in the order
\[
(1,5,3,2,4,0,6).
\]
Their colors, listed along the path, are
\[
(6,2,4,3,5,2,7).
\]
Thus a greedy prefix reaches color 7. Append all remaining vertices.

**COMPUTED verification:** Both constructions were checked directly for every \(12\le n\le500\). The proof above establishes the result for all \(n\), beyond that finite check.

### Extension from 13 to 14 vertices

**PROVED.** Every connected non-complete graph \(H\) with at most 14 vertices satisfies strict inequality.

Only the case \(|V(H)|=14\), \(\operatorname{rad}(H)=7\) remains after Theorem 8. Every spanning tree then has radius at least seven. A 14-vertex tree of radius seven must have diameter 13 and hence must be \(P_{14}\).

If \(H\) had a vertex of degree at least three, its three incident edges could be extended to a spanning tree of degree at least three, contradicting that conclusion. Thus \(H\) has maximum degree at most two and is a path or a cycle. Theorem 2 handles the path, and the cycle result above handles the cycle.

Consequently, any counterexample to the general statement must have:

- at least 15 vertices;
- radius at least seven;
- maximum degree at least three;
- \(\chi_\rho=\Gamma_\rho\ge8\).

For the last bound, radius at least seven ensures an isometric eight-vertex path. After the leaves, its order
\[
(0,5,4,3,2,1,6,7)
\]
gives the path-color vector
\[
(2,6,5,4,3,2,7,8),
\]
forcing \(\Gamma_\rho\ge8\).

## 6. Reproducibility and limitations

The following files are in the assigned working folder:

| File | Purpose |
|---|---|
| `investigate.py` | Graph decoding, small-graph generation, greedy-order search, and original exchange certificates |
| `structured.py` | Structured and seeded random graph tests |
| `exchanges.py` | Tests of mixed and higher-color exchanges |
| `cycle_blocks.py` | Explicit cycle constructions |
| `exact_c7.py` | Exhaustive corona calculation for \(C_7\) |
| `verify_saved.py` | Separate full-corona replay of saved certificates |
| `small_witnesses.jsonl` | All 12,105 small-graph certificates |
| `structured_witnesses.jsonl` | All 874 structured-graph certificates |
| `verification_results.json` | Replay counts, memory measurement, and file hashes |

The final separate replay successfully checked **12,979 saved certificates**, including 79 with multiple top vertices, plus the two additional exchange examples. Its measured peak resident memory was approximately **51.3 MiB**. Computation jobs were run sequentially.

The exact \(C_7\) computation examined all 29 independent choices of base vertices in the first color class and all \(7!\) orders of the remaining representatives: 146,160 orders. It returned
\[
\chi_\rho(C_7\circ K_1)=5,\qquad
\Gamma_\rho(C_7\circ K_1)=7.
\]
Every greedy first class is a maximal independent set and therefore selects exactly one vertex from each corona pair, so this enumeration covers every possible greedy outcome. An optimal packing coloring can be greedified in color order without increasing its largest color, which also justifies the minimum calculation.

The programs were written from the definitions without using the manuscript’s programs. The manuscript review was not blind. No novelty claim is made.

An optional bytecode-compilation check was blocked because Python attempted to write its cache outside the permitted working folder. That check was stopped and was not retried. The computations and certificate replays reported above completed successfully.

**Remaining unresolved claim:** I have neither proved that a successful exchange/order exists for every connected non-complete \(H\), nor found an \(H\) contradicting strict inequality. The general statement remains **CONJECTURED** here.
