# ANS-767 — Vertex deletion admits no affine bound for outer mutual visibility

> Editorial note (not part of the review): in this copy only the number in the title is replaced. Section 3 is the source of Theorem 2 of AMR-2026-103. The programs named in Section 4 are not in this repository.

**PROVED.** Problem 6.1 of Dokyeesun and Bujtás, *Visibility in graphs under edge and vertex removal*, has a negative answer. There are connected graphs \(G_q\) and vertices \(x_q\), with \(G_q-x_q\) connected, such that
\[
\frac{\mu_o(G_q-x_q)}{\mu_o(G_q)}\longrightarrow\infty.
\]
Consequently, no constants \(a,b\) satisfy
\[
\mu_o(G-x)\le a\mu_o(G)+b
\]
for every permitted \(G,x\).

The complete proof appears below. **No novelty is claimed.** Bibliographic clearance is incomplete because the dedicated DataCite queries failed.

## 1. Eight candidates and their disposition

All searches were conducted on **2026-12-26 JST**. Mathematical notation in quotations is typeset consistently with this document.

For reference, \(S\) is a mutual-visibility set if every pair of its vertices has a shortest path whose internal vertices avoid \(S\). An **outer** mutual-visibility set requires this for every \(u\in S\) and every \(v\in V(G)\). General position replaces existence of such a shortest path by the corresponding condition on **every** shortest path.

### C1. An affine bound under vertex deletion — selected and answered

**Source:** Pakanun Dokyeesun and Csilla Bujtás, arXiv:2505.19340v1, §6, Problem 6.1.

> “Are there constants \(a\) and \(b\) such that \(a\cdot\mu_o(G)+b\geq\mu_o(G-x)\) holds for every graph \(G\) and \(x\in V(G)\) when \(G-x\) is connected?”

The source assumes simple connected graphs; deletion is induced vertex deletion. The constants must be independent of both the graph and the deleted vertex. Here \(\mu_o\) is the maximum cardinality of an outer mutual-visibility set. Researchers studying the stability of visibility parameters under local graph transformations would use an answer. Examples requiring merely a larger fixed coefficient would be too weak. [Problem and surrounding discussion](https://arxiv.org/html/2505.19340v1#S6)

**Disposition:** Attacked. The proof in §3 excludes every pair of constants.

### C2. A connected noncomplete equality example for IMV coloring — excluded from attack

**Source:** Brešar, Peterin, Samadi and Yero, arXiv:2505.04144v1, §6, paragraph between Problems 1 and 2.

> “We wonder if there are any other connected graphs besides complete graphs that attain this bound.”

The exact question is whether there exists a finite connected noncomplete graph \(G\) satisfying
\[
\chi_{\mu_i}(G)=\chi(G)\chi_\mu(G).
\]
Here \(\chi_\mu\) minimizes the number of mutual-visibility classes in a vertex partition; \(\chi_{\mu_i}\) additionally requires each class to be independent. This concerns sharpness of a coloring-refinement inequality. A disconnected witness or an approximate equality would be too weak. [Source, §6](https://arxiv.org/pdf/2505.04144#page=20)

**Prior-work finding:** The public trureturing discussion reports a finite positive-instance route, called “B14,” although its workflow outcome remains labelled unresolved. I did not obtain or audit that witness. This is sufficient reason to avoid treating the question as a clean target. [Earlier attempt and comments](https://github.com/the-omega-institute/trureturing/issues/23649)

### C3. Existence of terminal sets — attacked, not settled

**Source:** Chandran, Klavžar and Tuite, arXiv:2501.19385v5, §5.2, Conjecture 5.13, PDF p. 48.

> “Every graph has a terminal set.”

Precisely, a terminal set is a general-position set \(S\) such that every \(u\notin S\) admits distinct \(a,b\in S\) with
\[
d(u,b)=d(u,a)+d(a,b).
\]
Thus adding \(u\) creates a collinear triple with \(u\) as an endpoint. The quantifier is universal over finite graphs; existence for connected graphs extends componentwise. Such sets support constructions of maximal general-position sets in Cartesian products. Mere maximality without the endpoint condition would be too weak. [Conjecture and definition](https://arxiv.org/pdf/2501.19385v5#page=48)

**Disposition:** Exhaustive checks through six vertices found no counterexample; the attempted extremal-set approach did not yield a proof. See §5.

### C4. The remaining complements of squared cycles as TRVGs — not selected

**Source:** Buahong, Kittipassorn, Nanta, Sripratak and Suriya, arXiv:2511.22660v1, §6, PDF p. 10.

> “Note that for the cases of \(10\leq n\leq14\), it is still uncertain whether \(D_n^2\) is a TRVG or not.”

Here \(D_n^2=\overline{C_n^2}\). A TRVG representation uses pairwise disjoint axis-parallel rectangles, with adjacency exactly when a horizontal or vertical line meets both rectangle interiors. The remaining finite questions concern each integer \(10\le n\le14\). Answers would complete this particular representability table. A drawing that checks edges but fails to exclude unwanted adjacencies would be too weak. [Source statement](https://arxiv.org/pdf/2511.22660#page=10)

**Disposition:** No answering report was located in the bounded search. It was ranked below C1 because a certified nonrepresentation argument could require substantial case analysis. No computational representation search was performed.

### C5. A Cartesian-product lower bound for distance-two MV coloring — dropped as previously refuted

**Source:** Babu, Brešar, Lakshmanan and Samadi, arXiv:2510.10284v1, §8, Problem 2.

> “Is it true that for every two connected graphs \(G\) and \(H\),”
> \[
> \chi_{\mu_2}(G\square H)\ge
> \max\{\chi_{\mu_2}(G)\gamma(H),\chi_{\mu_2}(H)\gamma(G)\}?
> \]

A color class for \(\chi_{\mu_2}\) must be mutually visible and have all pairwise distances at most two. The parameter \(\gamma\) is ordinary domination number. The quantifier includes all connected factors. Product-coloring researchers would use the proposed strengthening. Replacing domination by a smaller packing parameter would not answer it. [Problem 2](https://arxiv.org/html/2510.10284v1#S8)

**Prior-work finding:** A trureturing report posted by **ElonSG** gives the factors \(P_3\) and the Heawood graph: the claimed product value is \(6\), whereas the proposed lower bound is \(8\). I did not rerun its formalization. This prior refutation report disqualifies the target. [Existing report](https://github.com/the-omega-institute/trureturing/issues/45724)

### C6. Outer visibility parameters of ternary Sierpiński graphs — not selected

**Source:** Roy, Klavžar, Lakshmanan and Tian, arXiv:2504.19671v1, §5.

> “It remains open to determine the exact values of \(\mu_o(S_3^n)\) and of \({\rm gp}_o(S_3^n)\) for \(n\geq3\).”

Vertices are length-\(n\) ternary strings. Two strings are adjacent when, at some coordinate \(h\), they first differ, and every later coordinate in each string equals the other string’s \(h\)-th coordinate. The question asks for both parameters for every \(n\ge3\); \({\rm gp}_o\) uses the universal shortest-path condition. Exact formulas would serve researchers studying metric parameters of recursive graphs. A lower bound or isolated dimensions would be too weak. [Definitions and open question](https://arxiv.org/html/2504.19671v1#S5)

**Disposition:** No complete answering report was located. This was not attacked: obtaining both exact formulas appeared less likely to produce a short argument than C1.

### C7. The extremal graph with mobile general-position number two — not selected

**Source:** Shallcross, Tuite, Evans, Krishnakumar and Boshar, arXiv:2507.16622v1, §3, Conjecture 3.4, PDF p. 8.

> “For \(n\geq3\), \(T(n,3)\) is the unique graph with order \(n\), mobile general position number two and maximum size.”

A mobile configuration consists of robots on a general-position set. A move takes one robot along an edge to an unoccupied vertex while preserving general position; some finite sequence must visit every vertex. The mobile number maximizes the number of robots. The conjecture asks for the extremal edge count and uniqueness for every \(n\ge3\), with \(T(n,3)\) balanced complete tripartite. It would sharpen structural restrictions on mobile configurations. Verification through a bounded order would be too weak. [Conjecture 3.4](https://arxiv.org/pdf/2507.16622#page=8)

**Disposition:** No resolution of this exact conjecture was located. It was not attacked because extremal uniqueness appeared to demand a longer structural analysis.

### C8. The degree-additive outer general-position deletion bound — dropped as previously refuted

**Source:** Tian, Dokyeesun and Klavžar, arXiv:2510.01294v2, §3.2, Conjecture 3.4, PDF p. 8.

> “If \(x\) is not a cut vertex of a graph \(G\), then \({\rm gp}_o(G-x)\leq{\rm gp}_o(G)+\deg_G(x)\).”

The quantifier is over finite simple connected graphs and all non-cut vertices. The parameter \({\rm gp}_o\) maximizes outer general-position sets, using every shortest path. This would control deletion by the deleted degree. A result restricted to simplicial vertices would be too weak. [Original conjecture](https://arxiv.org/pdf/2510.01294#page=8)

**Prior-work finding:** The omega institute’s public trureturing report already presents a counterexample with deleted degree two, a deletion-side lower bound \(8\), and an original-side upper bound \(5\). I did not independently verify that construction. [Existing refutation](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Graph/TianDokyeesunKlavzarOuterGeneralPositionRefutation.html)

## 2. Prior-work search record and limitations

The initial screening preceded the mathematical attacks. Supplementary searches checked the resulting construction and clarified earlier reports.

The following topic strings were used in ordinary web searches, arXiv-restricted web searches or primary-paper inspection, and GitHub searches. Searches also used identifiers, but were not restricted to identifiers.

| Candidate | Topic searches | Result of accessible screening |
|---|---|---|
| C1 | `outer mutual-visibility removal`; `visibility vertex removal outer bound` | Source located; no answering report located. |
| C2 | `independent mutual-visibility coloring equality`; `complete graphs attain bound` | Earlier positive-instance route reported in issue #23649. |
| C3 | `terminal set general position conjecture`; `terminal general-position` | Existing research and partial results; no general resolution located. |
| C4 | `transparent rectangle visibility`; `complement cycles` | Original and follow-up papers; no answer to the remaining range located. |
| C5 | `distance mutual-visibility coloring Cartesian domination` | Existing refutation in issue #45724. |
| C6 | `Sierpiński outer general position`; `Sierpinski outer visibility` | Source and later survey; no complete answer located. |
| C7 | `mobile general position Turan`; `Shallcross Conjecture 3.4` | Source and related mobile-position work; no exact resolution located. |
| C8 | `general position vertex removal`; `outer general position deletion` | Existing trureturing refutation located. |

For C1, additional GitHub checks included the source identifier, topic searches in **the-omega-institute/trureturing**, and pull-request searches in **lefttosolve2/open-math-agents**. None located an answer to Problem 6.1. These are bounded searches, not a claim of worldwide non-settlement.

For C3, the existing discussion explicitly distinguishes partial progress from the unrestricted conjecture. A December 23 contribution constructs terminal sets in further odd graphs but does not settle arbitrary graphs. [Research discussion](https://github.com/1337isnot1337/solved-conjectures/issues/869), [partial contribution](https://github.com/1337isnot1337/solved-conjectures/pull/2820)

**DataCite limitation, candidate by candidate.** The requested API searches used `sort=-created` and these topic queries:

| Candidate | Dedicated DataCite query | Access result |
|---|---|---|
| C1 | `"visibility" AND "removal"` | DNS failure. |
| C2 | `"independent mutual" AND "coloring"` | DNS failure. |
| C3 | `"terminal" AND "general position"` | DNS failure. |
| C4 | `"transparent rectangle"` | DNS failure. |
| C5 | `"distance mutual" AND "coloring"` | DNS failure. |
| C6 | `"Sierpiński" AND "outer"` | DNS failure. |
| C7 | `"mobile" AND "general position"` | DNS failure. |
| C8 | `"general position" AND "removal"` | Web-tool failure; direct request subsequently timed out. |

One earlier, broader DataCite query, `"outer mutual" visibility`, returned ten records, which were inspected. It did not supply complete clearance for C1. Thus **dedicated DataCite clearance remains outstanding for every candidate**. ArXiv coverage used primary texts and web indexing; it was not an exhaustive native-index citation search.

No MathOverflow requests, outward writes, submissions, uploads or repository mutations were made.

## 3. Complete proof answering C1

All graphs in this proof are finite, simple and undirected.

Write \(\mu_o(K)\) for the maximum size of a set \(S\subseteq V(K)\) such that, for every \(s\in S\) and \(v\in V(K)\), some shortest \(s,v\)-path has no internal vertex in \(S\).

### Lemma 1 — A general construction

**PROVED.** Let \(F\) be connected, of order \(n\), minimum degree \(\delta\ge2\), maximum degree \(\Delta\), and girth at least seven.

For every \(v\in V(F)\), introduce a new vertex \(s_v\). Define \(H_F\) by adding precisely the edges \(vs_v\) to \(F\). Define \(G_F\) by adding to \(H_F\) one further vertex \(x\), adjacent precisely to all the vertices \(s_v\).

Then
\[
G_F-x=H_F
\]
is connected, and
\[
\mu_o(H_F)=n,
\qquad
\mu_o(G_F)\le
\left\lfloor\frac{n}{\delta+1}\right\rfloor+\Delta+2.
\tag{1}
\]

**Proof.**

First consider \(H_F\). Its \(n\) leaves form an outer mutual-visibility set: a leaf cannot be an internal vertex of a shortest path.

Conversely, an outer mutual-visibility set cannot contain both \(v\) and \(s_v\). Indeed, choose a neighbor \(w\) of \(v\) in \(F\). The unique shortest \(s_v,w\)-path in \(H_F\) is
\[
s_v,v,w,
\]
whose internal vertex \(v\) would be selected. Therefore at most one vertex can be selected from each pair \(\{v,s_v\}\). This proves
\[
\mu_o(H_F)=n.
\tag{2}
\]

Now let \(S\) be any outer mutual-visibility set in \(G_F\), and put
\[
A=S\cap V(F),
\qquad
B=\{v\in V(F):s_v\in S\}.
\]
We bound these two parts separately.

**The original vertices in \(A\) have pairwise \(F\)-distance at least three.**

If distinct \(u,v\in A\) are adjacent in \(F\), then the unique shortest \(u,s_v\)-path in \(G_F\) is
\[
u,v,s_v.
\]
Its selected internal vertex \(v\) is forbidden.

Suppose instead that \(d_F(u,v)=2\), with path \(u,a,v\). Choose a neighbor \(w\ne a\) of \(v\), possible because \(\delta\ge2\). The path
\[
u,a,v,w
\]
is the unique shortest \(u,w\)-path in \(F\). Any shorter path, or a different path of the same length, would produce a cycle of length at most six.

A path between original vertices that uses \(x\) has length at least four, since it must enter and leave \(x\) through added vertices \(s_z\). Hence the displayed length-three path is also the unique shortest \(u,w\)-path in \(G_F\). It contains the selected internal vertex \(v\), again impossible.

Thus distinct vertices of \(A\) have \(F\)-distance at least three. Their closed neighborhoods in \(F\) are pairwise disjoint, giving
\[
|A|(\delta+1)\le n,
\qquad
|A|\le\left\lfloor\frac{n}{\delta+1}\right\rfloor.
\tag{3}
\]

**The indices in \(B\) have pairwise \(F\)-distance at most two.**

Suppose \(u,v\in B\) and \(d_F(u,v)\ge3\). The unique shortest \(s_u,v\)-path in \(G_F\) is
\[
s_u,x,s_v,v,
\]
of length three. A path avoiding \(x\) has length at least
\[
1+d_F(u,v)\ge4,
\]
and a length-three path through \(x\) must use \(s_v\) immediately before \(v\).

Since \(s_v\in S\), the unique shortest path has a selected internal vertex. This is impossible. Therefore
\[
d_F(u,v)\le2
\quad\text{for all }u,v\in B.
\tag{4}
\]

**Any such set \(B\) has size at most \(\Delta+1\).**

If \(|B|\le2\), this is immediate. Otherwise, because \(F\) is triangle-free, some two vertices \(u,v\in B\) have distance two. Write their unique shortest path as \(u,c,v\).

For any \(w\in B\), take shortest paths joining the three pairs among \(u,v,w\). Their union has at most six edges. Since \(F\) has girth at least seven, that union is a tree. In this tree, \(u,v\) have distance two and \(w\) is at distance at most two from both. It follows that \(w\in N_F[c]\): a vertex farther from \(c\) would be more than two edges from at least one of \(u,v\).

Consequently,
\[
B\subseteq N_F[c],
\qquad |B|\le\Delta+1.
\tag{5}
\]

Finally, \(S\) contains at most one additional vertex, namely \(x\). Combining (3) and (5),
\[
|S|\le
\left\lfloor\frac{n}{\delta+1}\right\rfloor+\Delta+1+1.
\]
Together with (2), this proves (1). \(\square\)

### Lemma 2 — Explicit regular graphs of sufficiently large girth

**PROVED.** For every prime \(q\), there exists a connected \((q+1)\)-regular graph \(F_q\) of girth at least eight and order
\[
n_q=2(q+1)(q^2+1).
\tag{6}
\]

**Proof.**

Work in the four-dimensional vector space \(V=\mathbb F_q^4\), with the alternating bilinear form
\[
\langle u,v\rangle
=u_1v_2-u_2v_1+u_3v_4-u_4v_3.
\tag{7}
\]
This form is nondegenerate, including in characteristic two.

The graph \(F_q\) is bipartite. Its two types of vertices are:

- one-dimensional subspaces of \(V\), called points;
- two-dimensional totally isotropic subspaces of \(V\), called lines.

A point and a line are adjacent exactly when the point is contained in the line.

There are
\[
\frac{q^4-1}{q-1}=(q+1)(q^2+1)
\]
points. Every line contains \(q+1\) points.

For a fixed point \(P\), the orthogonal subspace \(P^\perp\) has dimension three. Totally isotropic two-dimensional subspaces containing \(P\) correspond exactly to one-dimensional subspaces of the two-dimensional quotient \(P^\perp/P\). Thus every point belongs to \(q+1\) lines. Counting incidences shows that the number of lines equals the number of points. This proves regularity and (6).

There is no four-cycle: two distinct points determine at most one two-dimensional subspace.

There is no six-cycle. Such a cycle would give three distinct points, each pair joined by a distinct isotropic line. Representatives of the points are pairwise orthogonal. If they span a two-dimensional space, all three joining lines coincide, contrary to the cycle. Otherwise they span a three-dimensional totally isotropic subspace \(U\). But
\[
U\subseteq U^\perp
\quad\Longrightarrow\quad
\dim U\le4-\dim U,
\]
which excludes dimension three. Bipartiteness now gives girth at least eight.

Finally, any two distinct points are connected. If they are orthogonal, they lie on an isotropic line. If they are not orthogonal, their orthogonal hyperplanes intersect in a two-dimensional subspace. Any point \(R\) in that intersection is distinct from both and is orthogonal to both, giving a path of length four. Every line contains points, so the entire incidence graph is connected. \(\square\)

### Theorem — No affine deletion bound exists

**PROVED.** There are no real constants \(a,b\) such that
\[
\mu_o(G-x)\le a\mu_o(G)+b
\]
for every connected graph \(G\) and vertex \(x\) with \(G-x\) connected.

**Proof.**

Apply Lemma 1 to the graphs \(F_q\) of Lemma 2. Denote the resulting graphs by \(H_q,G_q\), and the added vertex by \(x_q\). Then
\[
G_q-x_q=H_q,
\]
both graphs are connected, and
\[
\mu_o(H_q)=n_q,
\]
while
\[
\mu_o(G_q)
\le
\left\lfloor\frac{n_q}{q+2}\right\rfloor+q+3.
\tag{8}
\]
Therefore
\[
0<
\frac{\mu_o(G_q)}{\mu_o(H_q)}
\le
\frac1{q+2}
+\frac{q+3}{2(q+1)(q^2+1)}
\longrightarrow0
\tag{9}
\]
as \(q\) tends to infinity through the primes.

If the proposed constants existed, division by \(n_q\) would give
\[
1\le
a\,\frac{\mu_o(G_q)}{n_q}+\frac b{n_q}.
\]
The right-hand side tends to zero by (9), a contradiction. \(\square\)

This answers the entire quantified question, including arbitrary additive constants.

## 4. Exact computational checks

**COMPUTED.** All computations used exact integer or finite-field arithmetic. Five verification programs completed with exit code zero in the final run.

### Independent exhaustive checks of small transformations

Two separately written programs checked \(H_F\) and \(G_F\) for every cycle \(F=C_k\), \(3\le k\le10\).

- `verify_small_a.cpp` tests outer visibility by breadth-first search, allowing selected vertices as endpoints but not as internal vertices.
- `verify_small_b.py` independently enumerates shortest-path internal-vertex masks and tests the defining condition.

Both enumerate all valid outer mutual-visibility subsets and count them by cardinality. The complete spectra agreed for all **16 graphs**, including graphs below the girth assumption as additional controls.

| Base \(F\) | Exact \(\mu_o(H_F)\) | Exact \(\mu_o(G_F)\) |
|---|---:|---:|
| \(C_3\) | 3 | 3 |
| \(C_4\) | 4 | 4 |
| \(C_5\) | 5 | 5 |
| \(C_6\) | 6 | 5 |
| \(C_7\) | 7 | 5 |
| \(C_8\) | 8 | 5 |
| \(C_9\) | 9 | 5 |
| \(C_{10}\) | 10 | 5 |

### Independent checks of the explicit family

Two further programs constructed \(F_q\) independently for **every prime \(q\le7\)**.

- `verify_family_a.cpp` identifies isotropic lines by normalized exterior-coordinate keys.
- `verify_family_b.py` enumerates two-dimensional subspaces through reduced row echelon bases.

The first uses shortest-path distances and path counts. The second directly enumerates relevant paths of length two or three. Both verify the pair obstructions used in Lemma 1 and the radius-two-ball intersections used to bound \(B\).

| \(q\) | \(|V(F_q)|\) | Degree | \(|V(G_q)|\) | \(\mu_o(H_q)\) | Certified upper bound for \(\mu_o(G_q)\) |
|---:|---:|---:|---:|---:|---:|
| 2 | 30 | 3 | 61 | 30 | 12 |
| 3 | 80 | 4 | 161 | 80 | 22 |
| 5 | 312 | 6 | 625 | 312 | 52 |
| 7 | 800 | 8 | 1601 | 800 | 98 |

The final column is an upper bound, **not a computed exact value** of \(\mu_o(G_q)\).

The independently verified certificate totals also agreed:

| \(q\) | Original-vertex pair obstructions | Added-vertex pair obstructions | Distance-two ball checks |
|---:|---:|---:|---:|
| 2 | 135 | 300 | 90 |
| 3 | 640 | 2,520 | 480 |
| 5 | 5,616 | 42,900 | 4,680 |
| 7 | 25,600 | 294,000 | 22,400 |

These checks precede presentation of the proof here; the infinite conclusion follows from the written argument, not extrapolation from the table.

### Reproduction and resource limitation

The programs and logs are retained in the working folder. Compile the C++ programs with C++17 and run:
```sh
c++ -std=c++17 -O2 verify_small_a.cpp -o verify_small_a
c++ -std=c++17 -O2 verify_family_a.cpp -o verify_family_a
c++ -std=c++17 -O2 terminal_probe.cpp -o terminal_probe
python3 final_verify.py
```

The final driver runs the checks sequentially and verifies agreement. Its result is recorded in `verification_summary.json`.

No `nice` or `ps` command was used. The largest explicit distance/path-count matrices occupy approximately 31 MB. **Peak RSS was not measured:** `/usr/bin/time -l` failed because the sandbox denied `sysctl kern.clockrate`; that profiling route was stopped rather than bypassed.

## 5. The second attack and remaining limitations

**C3 — terminal sets. COMPUTED:** `terminal_probe.cpp` examined every connected labelled graph on \(1\) through \(6\) vertices, directly from the distance definition.

| Order | Connected labelled graphs checked | Without a terminal set |
|---:|---:|---:|
| 1 | 1 | 0 |
| 2 | 1 | 0 |
| 3 | 4 | 0 |
| 4 | 38 | 0 |
| 5 | 728 | 0 |
| 6 | 26,704 | 0 |

This includes 60 five-vertex and 3,240 six-vertex graphs of diameter greater than three. It does not prove the conjecture.

An approach through maximum-cardinality general-position sets fails already on \(K_{1,3}\): its unique maximum general-position set consists of the three leaves, and the outside center cannot be an endpoint of a shortest path containing two selected leaves. Smaller terminal sets do exist there. Thus maximizing cardinality does not supply the required endpoint witnesses, and no replacement argument establishing general existence was obtained.

For **C2**, an earlier positive-instance report prevented a clean independent target selection. For **C4**, the obstacle was obtaining a short certified representation or nonrepresentation argument for the entire remaining finite range. **C5** and **C8** were dropped after locating existing refutation reports. **C6** required two exact recursive formulas rather than a single existence construction. **C7** required an extremal uniqueness argument that was not pursued after C1 yielded a complete proof. No settlement of these other questions is claimed here.

**CONJECTURED:** No conjectural step is used in the answer to C1. The outstanding work is bibliographic clearance, especially the failed dedicated DataCite searches, rather than a missing mathematical argument.
