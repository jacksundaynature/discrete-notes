# ANS-924 — Lean fidelity review of report 130

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about [NearOptimalP4.lean](../papers/near-optimal-small-paths/lean/NearOptimalP4.lean), which is included unchanged, and about an earlier version of its README. The line numbers of the text refer to version 1 of AMR-2026-130. The places of the README named in the review were changed afterwards. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `bb4bf04c14add093b5d426a1d170c7f40bb37bd553e5fb2928e16bae7f0c74b0`.

**Overall verdict — ADEQUATE.** `bound a n` is exactly the paper’s \(c(a,n)\) for every \(a\ge 1,\ n\ge 4\), including \(a=1\). Both main theorems have the intended mathematical scope. The only vacuous case of Corollary 2 occurs when the forbidden forest has no vertices, as follows from the paper’s own definition of induced containment. I found no **DIFFERENT (harmful)** declaration.

I reviewed the frozen source with SHA-256 `428b7066bd4d2a6a4c3c2f8db08f1abddc2e92f1de4b0173503a1c3ddc7d6ac0`, its README, the version 1 paper, and the relevant local Mathlib sources at the README’s pinned commit. I did not run Lean. The compilation and axiom results are those supplied in the request. Below, **L**, **P**, and **R** refer to lines of `NearOptimalP4.lean`, `paper.md`, and `README.md`, respectively.

## 1. Graphs and constants

### Graph definitions

| Declaration | Lines | Verdict | Comparison with P13, 17–21 |
|---|---:|---|---|
| `linForest` | L25–29 | **ADEQUATE** | A vertex is a pair \((i,j)\) with \(i<m\) and \(j<t_i\). Adjacency requires equal first coordinates and consecutive natural-number positions. Each positive entry gives exactly one path, including a singleton for \(t_i=1\). Zero entries contribute no vertices. |
| `aP4` | L31–32 | **ADEQUATE** | The constant family \(t_i=4\) gives \(a\) disjoint four-vertex paths with no cross edges. For \(a=0\) the vertex type is empty. Theorem 1 requires \(a\ge1\). |
| `KnE` | L34–38 | **ADEQUATE** | The condition is \(i\ne j\) and \(\neg(i.val<2\land j.val<2)\). Among distinct vertices the sole missing unordered pair is \(\{0,1\}\). Every choice of deleted edge is equivalent by relabelling. Both main statements require \(n\ge4\). |

### Recursion and Section 6

The paper defines \(h\) on positive arguments at P37 and fixes \(d=n-3\) at P31. The constant and its table are at P90–112.

| Declaration | Lines | Verdict | Value or comparison |
|---|---:|---|---|
| `h` | L40–46 | **DIFFERENT (harmless)** | Lean extends the positive-domain definition by \(h(0,w)=h(a,0)=0\), including \(h(0,0)=0\). For \(a=1\) the second clause gives \(h(1,w)=w\), including zero. |
| `h_rec` | L68–79 | **ADEQUATE** | \(h(1,w)=w\), \(h(a,1)=1\) for \(a\ge1\), and \(h(a,w)=4h(a,w-1)+h(a-1,w)\) for \(a,w\ge2\). |
| `bz` | L48–49 | **ADEQUATE** | \(z=4(a-1)(3d+1)\), with \(L=3d+1\) inlined. |
| `bs` | L50–51 | **ADEQUATE** | \(s=z(d+1)+4d+1\). |
| `bt` | L52–53 | **ADEQUATE** | \(t_0=z(d+1)+d\). |
| `br` | L54–55 | **ADEQUATE** | \(r=h(a,s-1)\). |
| `bT` | L56–57 | **ADEQUATE** | \(T=(a-1)d+4a^2d\). |
| `be` | L58–59 | **ADEQUATE** | \(e=\binom{z}{d+1}+(a-1)r\). The first summand is \(e_0\). |
| `bB` | L60–61 | **ADEQUATE** | \(B=z+ed\). |
| `bound` | L63–66 | **ADEQUATE** | Both arguments of `max` agree term by term with P96. |
| `bound_examples` | L81–82 | **ADEQUATE** | At \(a=2,n=4\), it checks \(z=16,\ s=37,\ e_0=120,\ t_0=33,\ T=17\), exactly the five values claimed at R21. It omits the estimate for \(r\) at P112, as its docstring says. |

**Proof of exact equality.** For \(a\ge2\), the last clause of `h` at \(w=1\) gives \(4h(a,0)+h(a-1,1)=h(a-1,1)\). Descending to \(a=1\) gives 1. On \(a,w\ge2\) the same clause is the paper’s recurrence. Induction on \(a+w\) therefore identifies the two functions everywhere on the positive domain. In particular, the extra zero values introduce no change to \(r\).

For the theorem’s inputs, \(d=n-3\ge1\), \(a-1\ge0\), and \(s-1=z(d+1)+4d\ge4\). Every natural subtraction in the definition of the bound agrees with ordinary subtraction. Substituting the table into L64–66 gives exactly

\[
\operatorname{bound}(a,n)=
\max\left\{
 z+\binom e2d,\quad
 t_0+T+B+(2e+1)d+r(B+1)
\right\}.
\]

In particular `choose 2` applies to \(e\), and the multiplier \(d\) applies to the entire \(2e+1\). L1307–1328 reconstruct \(n=d+3\), \(a=a'+1\), identify the local parameters, and extract both inequalities from this same maximum. The last colour-extension budget at L1118 and L1444–1445 uses \(ed+(d+ed)=(2e+1)d\).

At **\(a=1\)**, \(z=e_0=e=B=0,\ s=4d+1,\ t_0=d,\ r=4d,\ T=4d\). Thus `bound 1 n` is \(10d\), exactly the Section 6 formula evaluated there. The paper separately observes \(\chi=\omega\) at P43. Its stronger observation permits a smaller constant, but Theorem 1 at P17 specifies the Section 6 constant.

## 2. Theorem 1 and Corollary 2

| Declaration | Lines | Verdict | Finding |
|---|---:|---|---|
| `aP4_isIndContained` | L134–161 | **ADEQUATE** | Establishes both adjacency equivalence and injectivity for the induced union of paths. |
| `Ps.isIndContained` | L189–191 | **ADEQUATE** | Converts the auxiliary recursive path witness into actual induced containment. This direction suffices to exclude such witnesses under the theorem’s hypothesis. |
| `colorable_of_col` | L1257–1260 | **ADEQUATE** | Converts a proper colouring of `univ` with values below \(k\) into a Mathlib colouring by `Fin k`. |
| `near_optimal` | L84, 1304–1445 | **ADEQUATE** | Theorem 1 with its explicit uniform constant, for all finite simple graphs in an arbitrary vertex universe. |
| `linForest_isIndContained` | L1447–1457 | **ADEQUATE** | Embeds the forest as initial segments of distinct copies of \(P_4\) whenever \(m\le a\) and every \(t_i\le4\). |
| `near_optimal_linear_forest` | L1459–1465 | **ADEQUATE** | Corollary 2 with the uniform witness `bound (max m 1) n`. |

### Induced containment and graph invariants

Mathlib’s `SimpleGraph/Copy.lean` lines 406–410 define `H ⊴ G` as `Nonempty (H ↪g G)`. `SimpleGraph/Maps.lean` lines 295–300 define the embedding by a relation embedding, hence an injection with adjacency **if and only if** adjacency of the images. This gives precisely an isomorphism onto the induced graph on the image. The negations at L1305 and L1462 exclude either forbidden graph in the direction required by P13.

There is a potential subtlety in `IsP4` at L97–98 because it lists three edges and three nonedges without an explicit injectivity field. L111–132 prove the full adjacency equivalence. L146–161 then prove injectivity using the fact that every position has a neighbour and the four positions have distinct open neighbourhoods. Thus the path construction cannot identify vertices within or across copies.

`[Fintype V]` supplies finiteness. `SimpleGraph V` supplies symmetry and looplessness. L84 uses `V : Type*`, and L1462 binds an arbitrary `V : Type*` explicitly. The host can occupy any universe, with no nonemptiness or decidable-adjacency hypothesis. Every finite vertex type admits a `Fintype` instance.

Mathlib’s `SimpleGraph/Coloring/Vertex.lean` lines 167, 215–219 and 342–348 identify `G.chromaticNumber ≤ ↑k` in `ℕ∞` with the existence of a proper `Fin k` colouring. `SimpleGraph/Clique.lean` lines 721–739 define `G.cliqueNum` as the natural supremum of clique sizes, bound those sizes on finite types, and give attainment. At L1306 and L1463 Lean takes the maximum in \(\mathbb N\) and casts the result to `ℕ∞`. The right side is finite. L1309–1313 use the actual clique number and construct a colouring with that maximum as the palette size. There is no loss through an infinity conversion.

### Quantifiers and boundary cases

- **Theorem 1.** Although `V` and `G` are implicit section parameters at L84, the expression `bound a n` at L1306 depends only on \(a,n\). It supplies the paper’s existential witness uniformly over all graphs, vertex universes and enumerations.
- **Corollary 2.** At L1461–1465 the order is \(m,t,h_t,n,h_n\), then \(\exists c:\mathbb N\), then \(\forall V,[\mathrm{Fintype}\ V],G\), followed by the two exclusions. The witness uses only the domain size of \(t\) and \(n\). The composition at L1465 turns an induced `aP4` in \(G\) into an induced `linForest t` in \(G\), exactly as at P21.
- **Arbitrary labels.** Every finite linear forest of the stated kind has a presentation by numbering its components and ordering each path from an endpoint. The resulting bijection preserves and reflects adjacency. Composing induced embeddings with this isomorphism in either direction shows that excluding the chosen presentation is equivalent to excluding the original graph. Lean states the result for these representatives. It supplies no separate classification theorem for an independently defined linear-forest predicate.
- **Zero entries.** `Fin 0` is empty. Deleting zero entries and renumbering the other indices gives an isomorphic graph. Padding can increase the chosen \(m\) and hence change the witness, which Corollary 2 permits. A positive entry of size 1 gives a genuine isolated vertex.
- **Empty forbidden forest.** If \(m=0\) or every entry is zero, the unique empty map embeds the forest into every graph, including the null graph. See also Mathlib `Copy.lean` lines 451–453. The forest-free hypothesis is then false for every host. This is the expected vacuous class. `max m 1` still supplies a legal \(a\ge1\).
- **Empty host.** With \(a\ge1,\ n\ge4\), both forbidden graphs in Theorem 1 are nonempty, so the null host satisfies both exclusions. It has \(\chi=\omega=0\), since the empty colouring uses zero colours and the largest clique is empty. The same applies to Corollary 2 for any nonempty forbidden forest. For each such forest even the one-vertex host satisfies the hypotheses if the forest has at least two vertices. For \(H=P_1\) only the null host survives. These cases agree with P13 and P19–21.

## 3. README fidelity

### Proof changes

| Declaration or claim | Lines | Verdict | Finding |
|---|---:|---|---|
| `exists_greedy`, `col_of_no_P4` | L327–355, 357–402. R29, 44. P41–43 | **DIFFERENT (harmless)** | Lean proves the colouring implication used in the paper. The README describes the argument accurately. |
| `transversal`, `not_all_bad` | L688–745, 747–826. R34, 45. P80–86 | **DIFFERENT (harmless)** | A finite counting argument replaces the random selection. The same strict badness threshold and conclusion hold. |
| `near_optimal` at \(a=1\) | L410–414, 1305–1309, 1329, 1409–1411. R46. P43 | **DIFFERENT (harmless)** | The main proof includes \(a=1\) by writing \(a=a'+1\). The auxiliary colouring lemma has the \(a'=0\) base case. |

**The \(P_4\)-free argument.** `exists_greedy` lowers the sum of the colours whenever a vertex lacks a neighbour of some smaller colour. `col_of_no_P4` starts at **each** vertex \(x\) and builds a clique of size \(c(x)+1\). At the next lower colour, choose \(p\) maximizing its number of neighbours in the current clique \(K\). If it misses \(q\in K\), choose \(p'\) of that same lower colour adjacent to \(q\). Maximality forces a \(q'\in K\) adjacent to \(p\) and missed by \(p'\), since otherwise \(p'\) would improve on \(p\). Then \(p,q',q,p'\) induce a \(P_4\) (L375–392). Taking the clique bound \(w=\omega\) gives the required colouring. Starting at a largest-colour vertex as in R44 is a valid specialization for nonempty \(R\). Lean’s pointwise argument also covers \(R=\varnothing\). The local proof establishes the needed upper bound for every finite induced vertex set. I found no corresponding named result in the pinned Mathlib simple-graph sources under Seinsche, cograph, \(P_4\)-free or perfect-graph terminology.

**Lemma 7.** L752–785 discard at most \((a-1)d\) affected vertices per clique and obtain \(|W_i|>4a^2d\). L786–805 choose \(f\) and use the directed relation \(A(x,y)\iff f(x)\sim y\) with \(2a\) slots indexed by `Fin a × Bool`. Each vertex has at most \(d\) successors per set, and \(A(x,x)\) holds.

One qualification to R45 matters for understanding the counting. With \(j\) slots left, L703–717 first trim every current set to the common size \(N=j(ad+d)+1\). Counting directed pairs into the designated set gives at most \(aNd\) pairs, hence some \(x\) has at most \(ad\) predecessors **across the trimmed sets**, counted with their indices. L718–745 remove both directions of conflict, costing at most \(ad+d\) per trimmed set and preserving the induction hypothesis. The arbitrary trimming is separate from the conflict count. For \(a\ge1\),

\[
2a(ad+d)=2a^2d+2ad\le4a^2d.
\]

Reflexivity prevents reuse of a selected vertex, and the two directed exclusions prevent cross adjacencies and repeated witnesses. L806–826 construct the forbidden induced paths. The README’s summary is accurate with “remaining” understood as the current trimmed sets. The proof is deterministic in the sense of a nonprobabilistic existence argument, with classical choices allowed.

### Other README entries and scope

| README lines | Lean lines | Verdict | Finding |
|---|---:|---|---|
| R3, 13, 15–21, 27–28 | L26–82, 84, 1305–1306, 1461–1465 | **ADEQUATE** | The graph conventions, number types, constants, examples and main statements agree. |
| R14 | L25–29 | **DIFFERENT (harmless)** | “The components are paths with `t 0`, …” should say “each positive entry gives one path, and zero entries contribute no vertices.” For \(m=0\) there are no indices. |
| R30–32 | L199–200, 255–256, 410–443, 600–602, 618–621 | **ADEQUATE** | `nbr_le`, `inter_le`, `col_h`, `no_edge` and `chain` supply the listed claims. The uniqueness consequence of Lemma 3 follows from `inter_le`. |
| R33, 38 | L641–650, 1347–1376 | **ADEQUATE** | `card_core` bounds the complement of the core directly. Core membership, separation and the proof of Lemma 6 occur inside `near_optimal`. |
| R35–36 | L833–901, 951–953, 1061–1064, 1108–1118, 1411–1445 | **ADEQUATE** | `extend` proves the Hall argument in its colouring-extension setting. The three named colouring steps are used in the main theorem. |
| R40 | P23–27, 112, 135, 137–150. L81–82 | **DIFFERENT (harmless)** | The comparison with earlier cases, the larger-component discussion, and the Section 7 experiments and searches are outside the formalization. “The computations” should be qualified as “the Section 7 computations,” since `bound_examples` verifies five Section 6 values. |

One further difference in presentation concerns the rounds. P47–49 choose maximal collections of paths. `exists_round` and `Rounds` at L448–474 and L477–483 record the size, disjointness, union and path-hitting properties used later. The interface omits a certificate that each round is itself a maximal packing. **DIFFERENT (harmless)**. The hitting property is exactly what the later proof requires.

### Source and release notes

- **R5, 59 — ADEQUATE for the supplied verification record.** The source contains ordinary `by decide`, including L82, and the two `#print axioms` commands at L1469–1470. I found no `sorry`, `admit`, `native_decide` or added axiom declaration. The reported clean compilation and axiom lists come from the coordinator. I did not reproduce the timing or memory measurement.
- **R3, 7, 50–53, 61 — DIFFERENT (harmless) for the frozen package.** Both file hashes match `SHA256SUMS`. The local Mathlib tag `v4.33.1` resolves to the stated commit, whose toolchain file specifies Lean `v4.33.1`. The frozen Lean directory’s parent lacks the `paper.md` targeted by R3. The relative link needs the intended combined release layout. R7’s review status will need updating for a release incorporating this review. The version 1 paper’s P5 statement that nothing is formalized describes the earlier snapshot. Authorship, historical build exclusivity and the absence of human review cannot be established from the source.

## 4. Independent numerical checks

**Numerical.** I enumerated all 1,100 labelled simple graphs on \(0\) through \(5\) vertices. For each, I compared an injective adjacency-and-nonadjacency test for \(P_4\) and \(K_4-e\) against independent four-subset criteria, respectively sorted degrees \((1,1,2,2)\) and exactly five edges. All agreed. The empty pattern embedded in every host. I also checked vertex and edge counts for all 156 lists of length \(0\) through \(3\) with entries in \(\{0,1,2,3,4\}\). Independent recurrence evaluation gave \(h_2(36)=2{,}098{,}829{,}547{,}942{,}064{,}539{,}408>4^{35}\), consistent with P112.

**Conclusion.** The definitions, exact constant, Theorem 1 and Corollary 2 pass the fidelity review. The documentation edits concern zero-size entries, the scope of the computations, the trimmed sets in Lemma 7, and release metadata. No mathematical repair is required.
