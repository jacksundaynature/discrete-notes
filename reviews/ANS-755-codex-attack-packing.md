**ANS-755 — PROVED: a well-covered tree with \(\chi_\rho(G)=3<4=\Gamma_\rho(G)\)**

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is not a review. It is a research report, written before the text of [AMR-2026-096](../papers/grundy-packing-well-covered-trees/paper.md); its counterexample is Theorem 1 (a) there. The programs of the report are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `fa24c07e137633c6c78bf73b8954a786a33a5c298a632fcd40e5664e93521678`.

The universal well-covered subquestion of Problem 6.3 has a negative answer. An explicit six-vertex counterexample, a complete proof, and two independently written exhaustive checkers are given below. No novelty or priority is claimed.

**Source, definitions, and quantifiers**

The source is Gözüpek and Peterin, *Grundy Packing Coloring of Graphs*, arXiv:2409.00697v2. Problem 6.3 asks:

> “In particular, does this equality hold for all well-covered graphs?”

The equality is \(\Gamma_\rho(G)=\chi_\rho(G)\). Thus the targeted assertion quantifies over **every well-covered graph**, without a diameter restriction. [Source, §6, Problem 6.3](https://arxiv.org/html/2409.00697v2#S6)

Here are the definitions with their mathematical conditions and quantifiers preserved; the surrounding prose is condensed.

For \(k\geq1\), a packing \(k\)-coloring is a map
\[
c:V(G)\longrightarrow\{1,\ldots,k\}
\]
satisfying, for every pair of distinct vertices \(u,v\), the source’s implication:

> “if \(c(u)=c(v)=i\), then \(d_G(u,v)>i\).”

Consequently,
\[
\chi_\rho(G)=
\min\{k\geq1:\text{a packing }k\text{-coloring exists}\}.
\]
[Source, §1](https://arxiv.org/html/2409.00697v2#S1)

For an ordering \(\pi=(v_1,\ldots,v_n)\), Algorithm 1 assigns
\[
c_\pi(v_t)=
\min\left\{i\geq1:
\forall s<t,\quad
c_\pi(v_s)\neq i\ \text{or}\ d_G(v_s,v_t)>i
\right\}.
\]
All distances are measured in the original graph. The Grundy packing chromatic number is
\[
\Gamma_\rho(G)=
\max_{\pi}\max_{v\in V(G)}c_\pi(v).
\]
[Source, §§2–3](https://arxiv.org/html/2409.00697v2#S2)

The source defines well-coveredness by requiring that

> “all its (inclusion-)maximal independent sets have the same size”

or equivalently \(\alpha(G)=i(G)\). [Source, §6](https://arxiv.org/html/2409.00697v2#S6)

**PROVED — Explicit counterexample**

Let
\[
V(G)=\{a,b,c,A,B,C\},\qquad
E(G)=\{ab,bc,aA,bB,cC\}.
\]
Thus \(G\) is obtained from the path \(a-b-c\) by attaching one leaf to each vertex.

```text
A — a — b — c — C
        |
        B
```

It is a connected tree of diameter four.

**PROVED — \(G\) is well-covered**

Let \(I\) be any maximal independent set. For each pendant pair
\[
\{a,A\},\qquad \{b,B\},\qquad \{c,C\},
\]
independence permits at most one member of the pair in \(I\).

At least one must belong to \(I\): otherwise the leaf of that pair could be added, since its only neighbor is the omitted core vertex. This would contradict maximality.

Therefore every maximal independent set has exactly three vertices. In particular,
\[
\alpha(G)=i(G)=3.
\]

**PROVED — \(\chi_\rho(G)=3\)**

The following coloring is feasible:
\[
c^{-1}(1)=\{a,c,B\},\qquad
c^{-1}(2)=\{b\},\qquad
c^{-1}(3)=\{A,C\}.
\]

The color-one set is independent. Color two is used once. Finally,
\[
d_G(A,C)=4>3.
\]
Hence \(\chi_\rho(G)\leq3\).

For the reverse inequality, consider the path \(A-a-b-B\). Any packing coloring using only colors \(1,2\) is a proper coloring, so its colors alternate on this path. One of the pairs \(\{A,b\}\) and \(\{a,B\}\) must therefore receive color two. Both pairs have distance two, violating the requirement that equal color-two vertices have distance greater than two.

Thus \(\chi_\rho(G)\geq3\), proving equality.

**PROVED — \(\Gamma_\rho(G)=4\)**

Run Algorithm 1 in the order
\[
(A,B,C,a,b,c).
\]

| Processed vertex | Assigned color | Why smaller colors are unavailable |
|---|---:|---|
| \(A\) | 1 | First vertex |
| \(B\) | 1 | No earlier color-one neighbor |
| \(C\) | 1 | No earlier color-one neighbor |
| \(a\) | 2 | \(A\) blocks color one |
| \(b\) | 3 | \(B\) blocks one; \(d(b,a)=1\leq2\) blocks two |
| \(c\) | 4 | \(C\) blocks one; \(d(c,a)=2\leq2\) blocks two; \(d(c,b)=1\leq3\) blocks three |

This proves \(\Gamma_\rho(G)\geq4\).

In any greedy run, the final color-one set is independent and maximal: every vertex receiving another color already had a color-one neighbor when processed. By well-coveredness, exactly three vertices receive color one.

Only three vertices remain, so at most three additional colors occur. First-fit never skips a globally unused color. Therefore every run uses at most four colors, proving
\[
\Gamma_\rho(G)=4.
\]

Together these arguments establish
\[
\boxed{G\text{ is well-covered},\qquad
\chi_\rho(G)=3<4=\Gamma_\rho(G).}
\]

This completely answers the specified universal subquestion negatively. The graph’s diameter is four, so it does not contradict the source’s diameter-two result.

**COMPUTED — Two independent exact verifications**

Two standalone implementations were written and executed successfully:

- `check_a.py`: computes distances by Floyd–Warshall; tests independence by examining edges and maximality by strict set containment; enumerates color maps; simulates greedy coloring by testing earlier vertices.
- `check_b.cpp`: independently specifies adjacency lists and computes distances by BFS; recognizes maximal independent sets as independent dominating sets; enumerates color maps by base-\(k\) expansion; implements greedy coloring through availability arrays updated by BFS balls.

Neither checker reads the other’s code or output during verification. Both use exact integer operations and no graph library.

Each checker examined:

- all \(2^6=64\) vertex subsets;
- all maps \(V(G)\to\{1,\ldots,k\}\), separately for every \(1\leq k\leq6\), totaling \(67{,}171\) maps;
- all \(6!=720\) vertex orderings.

Their results agree:

| Quantity | Checker A | Checker B |
|---|---:|---:|
| Maximal independent sets | 5 | 5 |
| Cardinality of every maximal independent set | 3 | 3 |
| Valid maps into palette \(\{1,2\}\) | 0 | 0 |
| Valid maps into palette \(\{1,2,3\}\) | 5 | 5 |
| Orders producing three colors | 312 | 312 |
| Orders producing four colors | 408 | 408 |
| \(\chi_\rho(G)\) | 3 | 3 |
| \(\Gamma_\rho(G)\) | 4 | 4 |

The five maximal independent sets are
\[
\{A,B,C\},\quad
\{a,B,C\},\quad
\{A,b,C\},\quad
\{A,B,c\},\quad
\{a,B,c\}.
\]

The programs and outputs remain in the working folder as `check_a.py`, `check_b.cpp`, `check_a.out`, and `check_b.out`. Reproduction commands, run sequentially, are:

```sh
python3 check_a.py
c++ -std=c++17 -O2 -Wall -Wextra -pedantic check_b.cpp -o check_b
./check_b
```

Both programs exited successfully and reported `PASS`; a separate comparison confirmed agreement. These computations corroborate the complete proof above.

**Literature re-check**

The audit was completed on **2026-12-26 at 10:38:58 JST**, read using `TZ=Asia/Tokyo date`.

Searches included:

```text
site:arxiv.org "Grundy packing" "well-covered"
"Grundy packing" "Problem 6.3"
"Grundy packing" "well-covered" counterexample proof solution
"Grundy packing" "well-covered" "2025" "2026"
"Grundy packing" "corona" counterexample
"Grundy packing coloring" 2026 solution
```

The complete list of fifteen queries and access limitations is recorded in `literature_audit.md`.

The accessible arXiv record lists v2, revised 19 March 2025, as its latest version. Search results also identified the journal publication in *Discrete Applied Mathematics* **371** (2025), 17–30. [arXiv record](https://arxiv.org/abs/2409.00697), [journal record](https://www.sciencedirect.com/science/article/pii/S0166218X25001490)

No later paper resolving this subquestion was identified among the returned results. Direct opening of the publisher page was inaccessible, and a complete citing-paper list was not obtained. Accordingly, the search does **not** establish absence of prior resolution, and no novelty claim is made.

**CONJECTURED:** None. The negative answer follows from the explicit graph and complete proof.
