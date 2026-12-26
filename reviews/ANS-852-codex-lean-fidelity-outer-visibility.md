# ANS-852 — Lean fidelity review of `OuterVisibility.lean`

> Editorial note (not part of the review): in this copy only the number in the title is replaced. The review is about a draft of `lean/README.md`, which was corrected afterwards, and about the Lean file as it is published. The title of the report was changed in version 2.

## 1. Plain mathematical reading of the Lean declarations

This first reading uses only the definitions and the five theorem statements. Line numbers refer to `OuterVisibility.lean`.

Let \(G\) be a simple graph on \(V\). A finite set \(S\subseteq V\) is **outer visible** if, for every \(s\in S\) and every \(t\in V\), there exists a walk \(P\) from \(s\) to \(t\) of length \(d_G(s,t)\) such that
\[
V(P)\cap S\subseteq\{s,t\}.
\]
Define \(m(G)\) to be the supremum in \(\mathbb N\) of the cardinalities of all such finite sets (lines 28–32).

The graph `Gr k L` has one vertex \(x\) and vertices \((i,p)\) for \(0\le i<k\), \(0\le p<L\). Consecutive heights on the same leg are adjacent, consecutive legs are adjacent at height zero, and \(x\) is adjacent precisely to the vertices at height \(L-1\). `Comb k L` is the subgraph induced by all vertices except \(x\) (lines 41–49, 61–63, 412). Write \(G-x=G[V(G)\setminus\{x\}]\).

| Declaration | Plain mathematical statement |
|---|---|
| `muO_Gr`, lines 406–407 | If \(L\) is even, \(L\ge4\), and \(6\le k\le2L+3\), then \(m(\mathrm{Gr}(k,L))=5\). |
| `muO_comb`, lines 517–542 | For every \(k\ge2\) and \(L\ge2\), \(m(\mathrm{Comb}(k,L))=k\). |
| `exists_graph`, lines 552–555 | For every integer \(k\ge6\), there exist a finite simple graph \(G\) and a vertex \(x\) such that \(G\) and \(G-x\) are connected, \(m(G)=5\), and \(m(G-x)=k\). |
| `no_bound`, lines 558–564 | There is no single function \(f:\mathbb N\to\mathbb N\) such that \(m(G-x)\le f(m(G))\) for every finite simple connected graph \(G\) and every vertex \(x\) for which \(G-x\) is connected. |
| `problem_6_1`, lines 567–570 | There are no real constants \(a,b\) such that \(m(G-x)\le a\,m(G)+b\) for every such \(G,x\). Both graph parameters are interpreted as real numbers in the inequality. |

## 2. Verdict and scope

**ADEQUATE for Theorem 1 and the negative answer to Problem 6.1.** All five requested declarations are faithful. The comb equality has a wider range of validity than Theorem 1 requires. The formal counterexamples have connected deletion graphs, and the separate assertion that these graphs are trees lies outside the formalized statements. I found no harmful difference.

I read the frozen file and verified that its SHA-256 matches the supplied manifest and the requested prefix `f65b56c3`. The README checksum also matches. I did not build the file or run Lean. The proof assessment below is a mathematical and source-level review. The axiom output discussed in §5 comes from an existing log.

## 3. Definitions and graph construction

### `IsOuterVisible` — ADEQUATE, lines 28–29

The source requires visibility from every member of \(S\) to every vertex, including other members of \(S\). Each pair may use its own shortest path. The order of the quantifiers and the condition on `p.support` encode exactly this. The report gives the same definition at `paper.md:9,13`. [Dokyeesun and Bujtás, §1, p. 1](https://arxiv.org/pdf/2505.19340v1#page=1)

A walk of length equal to the distance cannot repeat a vertex. Removing the segment between two occurrences would give a strictly shorter walk with the same endpoints. Thus every witness is a path, and testing the vertices in its support permits precisely the two endpoints to belong to \(S\). Conversely, every qualifying shortest path supplies a walk witness. Mathlib also states this implication as `Walk.isPath_of_length_eq_dist` in `SimpleGraph/Metric.lean:322`.

For \(s=t\), the zero-edge walk works. For distinct unreachable vertices, the convention that `dist` is zero cannot create a witness because there is no walk between them. The definition therefore has no spurious visibility cases even before connectedness is imposed.

### `muO` and `muO_eq` — ADEQUATE on the stated domain, lines 32–38

The definition accepts arbitrary vertex types and considers finite sets. For a finite graph, every vertex subset has a `Finset` representative. The set of attainable sizes contains \(0\), since \(S=\varnothing\) satisfies line 29 vacuously, and every size is at most \(|V|\). It therefore has a maximum, equal to its natural-number `sSup`. Even for the empty graph the set of sizes is \(\{0\}\).

The convention for an empty supremum never enters. An unbounded set of natural numbers has `sSup` equal to zero in Mathlib (`Nat.sSup_of_not_bddAbove`, `Mathlib/Order/Lattice/Nat.lean:50–51`). This explains the limitation of the definition on infinite graphs. All five results here concern finite graphs. The concrete vertex types are finite, and lines 552, 558 and 567 explicitly quantify over `Fintype V`. The induced graph inherits finiteness.

`muO_eq` also supplies the two facts needed to justify each concrete equality directly. It takes an attained size and an upper bound on every admissible size, then proves equality using both inequalities for the supremum. The applications are at lines 407 and 519–542.

The report expressly restricts graphs to finite simple connected graphs (`paper.md:13`). The source specifies simple connected graphs in §2.1 and uses maximum cardinalities in §1. Even if “every graph” were read more broadly, a universal affine bound would have to hold on the finite examples alone. [Source, §§1–2.1, pp. 1–3](https://arxiv.org/pdf/2505.19340v1#page=2)

### `Ad`, `Gr`, `Gr_adj` and `card_Gr` — ADEQUATE, lines 41–63, 548

The correspondence with `paper.md:19,43` is
\[
\texttt{none}\longleftrightarrow x,\qquad
\texttt{some}(i,p)\longleftrightarrow(i+1,p).
\]
The spine has \(k\) vertices. Each leg has \(L-1\) edges between consecutive stored heights and one final edge to \(x\), hence \(L\) edges in total. The adjacency test uses ordinary natural-number successors, so the spine has no wraparound edge. `card_Gr` counts the vertex type as \(kL+1\).

### `Comb`, `vx`, `vx_adj` and general deletion — ADEQUATE, lines 412–426, 552–553, 558–559, 567–568

`G.induce {x}ᶜ` restricts the vertex type to vertices different from \(x\) and retains exactly the old adjacencies between them. `Comb` specializes this to `none`. Lines 417–426 exhibit all remaining vertices and their adjacency. Distances after deletion are evaluated in the induced graph itself. This agrees with the original definition of vertex removal and the report’s comb. [Source, §2.1, p. 3](https://arxiv.org/pdf/2505.19340v1#page=3)

### `connected_Gr` and `connected_comb` — ADEQUATE, lines 216–224, 470–475

The first assumes \(k>0,L>0\), and the second assumes \(k>0,L\ge2\). These cover every use in Theorem 1 and `exists_graph`. Both proofs supply a vertex from which every vertex is reachable. The connectedness hypotheses in the final two theorems agree with the source’s standing convention for \(G\) and its explicit condition on \(G-x\).

## 4. The five theorem declarations

| Declaration | Verdict | Comparison and justification |
|---|---|---|
| `muO_Gr`, 406–407 | **ADEQUATE** | Exactly the first equality of Theorem 1 (`paper.md:21`), with all four hypotheses, including both inclusive endpoints of \(6\le k\le2L+3\). |
| `muO_comb`, 517–542 | **DIFFERENT (harmless)** | The conclusion is the second equality of Theorem 1. The hypotheses \(k,L\ge2\) give a stronger theorem, consistent with the comb argument at `paper.md:45`. Every Theorem 1 instance qualifies. |
| `exists_graph`, 552–555 | **ADEQUATE** | Exactly the connected examples needed for `paper.md:23`. The witness is \(G_{k,2k}\) with \(x=\texttt{none}\). The abstract’s additional tree assertion (`paper.md:9,19`) is absent from this declaration, as disclosed in the README. |
| `no_bound`, 558–564 | **ADEQUATE** | The function is quantified before the graph and vertex, as required by `paper.md:23`. The proof takes \(k=f(5)+6\), forcing \(f(5)+6\le f(5)\). Any finite real-valued upper bound could likewise be rounded down to a natural-valued one. |
| `problem_6_1`, 567–570 | **ADEQUATE** | This negates the existence of a uniform real affine upper bound. The inequality, placement of quantifiers, graph class, and deletion condition match `paper.md:13–15,23` and the source question. [Source, Problem 6.1, p. 19](https://arxiv.org/pdf/2505.19340v1#page=19) |

**Parameter and proof checks.** In `muO_Gr`, the lower bound uses the five vertices on zero-based legs \(0,5\) at height \(L/2-1\) and \(1,2,3\) at height \(L/2\) (lines 369–403). These are precisely the vertices of `paper.md:92`. The upper bound uses \(k\le2L+3\) in `ineq_one` when both heights are zero (lines 305–314), since then \(j-i\le k-1\le2L+2\). The parity hypothesis enters the six-leg contradiction at lines 317–366. The proof therefore retains the boundary case \(k=2L+3\) and excludes the report’s computed example \(k=12,L=4\) (`paper.md:94`).

For the comb, the \(k\) tips at height \(L-1\) witness the lower bound (lines 520–527). Two selected vertices on the same leg would obstruct visibility to the next vertex beyond the higher one, or, when the higher one is the tip, from the tip past the lower one. Lines 477–514 implement these cases, and lines 528–542 bound the set by injection into the legs. This proof also explains the relaxed parameter range.

For `exists_graph`, \(L=2k\) is even, \(L\ge4\), and \(k\le4k+3=2L+3\) for every \(k\ge6\). Thus the two equalities hold for the same graph and the same deleted vertex. The theorem quantifies over `V : Type`, which suffices for these examples and for finite graphs up to relabeling.

**Exact reading of Problem 6.1.** The question on p. 19 asks for constants \(a,b\) without repeating a sign restriction. The introduction on p. 2 frames the general search with \(a>0\). Lean allows arbitrary real \(a,b\). These formulations are equivalent for existence of an upper bound, since replacing \(a\) by \(\max(a,1)\) can only increase the right-hand side when \(\mu_o(G)\ge0\). The explicit condition `G.Connected` comes from the source’s standing convention. [Source, introduction and §2.1](https://arxiv.org/pdf/2505.19340v1#page=2) · [Problem 6.1](https://arxiv.org/pdf/2505.19340v1#page=19)

The natural floor in line 570 is valid even for arbitrary real coefficients. On any admissible pair the hypothesized inequality gives
\[
0\le \mu_o(G-x)\le a\,\mu_o(G)+b,
\]
so \(\mu_o(G-x)\le\lfloor a\,\mu_o(G)+b\rfloor_{\mathbb N}\). This contradicts `no_bound`. Equivalently, for any fixed \(a,b\), choose an integer \(k\ge6\) with \(k>5a+b\) and apply `exists_graph`.

## 5. README fidelity

| README lines | Verdict | Finding |
|---|---|---|
| 1, 3 | **DIFFERENT (harmless)** | Line 3 accurately identifies the formalized result. The title’s “any value” should read “any integer \(k\ge6\)” for precision. The same shorthand occurs in the Lean heading at line 8 and the report title. |
| 5, 49–53 | **ADEQUATE** for the five named theorems | The file contains no `sorry` or `native_decide`. Lines 574–578 request five axiom reports. The existing `lean_OuterVisibility.out`, lines 1–5, lists exactly `propext`, `Classical.choice`, and `Quot.sound` for each. The recorded output covers those five declarations. |
| 7 | **DIFFERENT (harmless)** for mathematical fidelity | The review-status sentence is stale. The project record reports a separate rebuild (`RESUME.md:3337`), and this review supplies an independent statement-level check. The authorship and human-review history cannot be established by reading the Lean file. |
| 13–19 | **ADEQUATE** | The walk, cardinality, indexing, deletion, and natural-supremum descriptions are accurate. The empty selection supplies \(0\) in every graph. |
| 25–31 | **ADEQUATE** | The table gives the correct statements. For completeness, line 27 could give the exact connectivity hypotheses from Lean lines 216 and 470. |
| 33 | **ADEQUATE** | The file proves connectedness of the comb and computes its visibility number. It omits a tree theorem, the ratio as a function of order, Theorems 2–3, Lemma 4, Proposition 5, and the computations including \(\mu_o(G_{12,4})=6\). These scope exclusions agree with the declarations. |
| 37–40 | **DIFFERENT (harmless)** | The proof outline correctly identifies the distance and last-step arguments, the four selected leg ranks, and the five-vertex witness. Two phrases need qualifications, given below. |
| 42–55 | **ADEQUATE** as a description of the supplied module and checksums | The frozen Lean folder contains the module, README and checksum manifest. Both checksums match. The report and Lean snapshots are separate, so `../paper.md` on line 3 resolves only after placing `lean/` under the report directory. I did not independently reproduce the toolchain, dependency revision, or build measurements. |

Two wording corrections would make the proof outline exact.

- **README line 38, Lean lines 109–112.** `last_step` assumes \(t\ne s\). The zero-length path sees its own endpoint and has no last step. Add “for \(t\ne s\)” to the sentence. The applications supply this hypothesis.
- **README line 40, Lean lines 154–159, 186–207, 385–397.** `F_step` chooses a predecessor for each target distinct from the source. The choice can vary with the target on a leg, and selected endpoints are allowed. A precise replacement is “For each target \(t\ne s\), `F_step` supplies a neighbour one step closer to \(s\) outside \(S\setminus\{s\}\), and `sees` constructs a shortest path with no interior vertex in \(S\).”

## 6. Independent numerical checks

I constructed the graph from the path-and-identified-ends description and searched vertex subsets independently. For each selected source, breadth-first search allowed arrival at every other selected vertex and suppressed further expansion there. I compared all resulting distances with unrestricted distances. A failed set prunes all supersets because adding forbidden interior vertices cannot restore a shortest path.

| \((k,L)\) | \(\mu_o(G_{k,L})\) | \(\mu_o(G_{k,L}-x)\) |
|---|---:|---:|
| \((2,2)\) | 2 | 2 |
| \((6,4)\) | 5 | 6 |
| \((11,4)\) | 5 | 11 |
| \((12,4)\) | 6 | 12 |

These are numerical results for the four displayed pairs. They cover the smallest comb parameters, both endpoints of the Theorem 1 interval for \(L=4\), and the first \(k\) beyond that interval. The last row independently agrees with `paper.md:94` and falls outside `muO_Gr`.

**Final verdict — ADEQUATE.** The two equalities jointly formalize Theorem 1, and `problem_6_1` gives the requested negative answer. The README needs a review-status update and minor wording corrections. No mathematical declaration requires repair.
