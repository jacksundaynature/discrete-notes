# ANS-875 — Lean fidelity review of report 114

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about [ChiAwesome.lean](../papers/chromatic-number-not-weakly-awesome/lean/ChiAwesome.lean), which is included unchanged, and about an earlier version of its README. The line numbers of the text refer to version 1 of AMR-2026-114. The README and the status of the text were changed afterwards. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `804ffd1a97867296c430b608b1270b3bde4cfdb2868df0ab0216aa45251e0647`.

**Overall verdict — ADEQUATE.** The four principal declarations together establish the mathematical content of Theorem 1. `IsWeaklyAwesome` is **DIFFERENT (harmless)**. Its negation suffices for the source definition, including the source’s requirement that graph classes be closed under isomorphism. I found no harmful difference or vacuity.

I reviewed `ChiAwesome.lean` by reading it, as requested. Its SHA-256 begins with `cf55a304`, and both the Lean file and README match `SHA256SUMS`. I did not run Lean. The verdicts concern statement fidelity and the mathematical implications explained below. Compilation and the reported axiom dependencies remain unverified in this review.

Line numbers below refer to `ChiAwesome.lean` unless marked `README`, `paper`, or `Awesome.lean`. The principal references are `paper.md`, lines 15–19 and 23–31, and [*Awesome graph parameters*, arXiv:2511.05285v3, §§2, 3.2, 3.5 and 6](https://arxiv.org/pdf/2511.05285).

## 1. Definitions

| Declaration | Lines | Verdict | Reason |
|---|---:|---|---|
| `FinGraph`, `FinGraph.ind`, `omega`, `alphaOn` | 30–48 | **ADEQUATE** | A finite simple graph may have an empty vertex type. Pulling adjacency back along the inclusion of the subtype gives the induced graph. `cliqueNum` and `indepNum` measure the required clique and independence numbers. Every subset of a finite vertex type is representable by a `Finset`. |
| `Opt`, `Hyper` | 53–64 | **ADEQUATE** | One choice of optimization applies to every graph. Both the family and each hypergraph are nonempty. Individual vertex sets may be empty, as allowed by the source. Finiteness and isomorphism compatibility follow as detailed below. |
| `optimum` | 67–70 | **ADEQUATE** | The two branches use the correct outer and inner extrema. All extrema in its applications to `Hyper` are attained. |
| `Hyper.value` | 73 | **ADEQUATE** | The weight is cardinality, fixing the basic annotation of `paper`, line 17. |
| `Hyper.alpha` | 76 | **ADEQUATE** | The weight becomes \(\alpha(G[X])\) with the same optimization and family. |
| `CliqueBounded` | 79–80 | **ADEQUATE** | The bound applies to every vertex subset of every member, with the clique number evaluated on that induced graph. The polynomial used at line 84 is nondecreasing on the naturals. |
| `IsWeaklyAwesome` | 83–84 | **DIFFERENT (harmless)** | Lean quantifies over arbitrary sets of graphs and states the forward implication with a uniform bound on members. The source uses isomorphism-closed classes, an equivalence, and a bound on all induced subgraphs. The transfer is proved below. |
| `IsChi` | 87 | **ADEQUATE** | Equality holds for every finite graph, including the null graph. The natural-number cast into \(\mathbb N_\infty\) is injective and finite. |
| `C5`, `sub`, `W` | 90–104 | **ADEQUATE** | Addition on `Fin 5` is cyclic. Consecutive fibers are completely joined, and within a fiber adjacency is that of the substituted graph. The initial graph is \(K_1\), as in `paper`, line 25. |

For `Hyper`, the vertex sets form a finite type, so their power set and its power set are finite too. Lines 62–63 ensure that each image used in taking an extremum is nonempty. The use of `sInf` and `sSup` therefore introduces no default value from an empty or unbounded optimization. Line 64 gives inclusion under every isomorphism \(e\). Applying it to \(e^{-1}\) and transporting back gives the reverse inclusion. Thus the family is carried onto the target family, exactly as required in [§3.2, pp. 6–7](https://arxiv.org/pdf/2511.05285#page=6).

### Why the Lean negation transfers

The claim at README line 27 is **CORRECT**. One detail worth adding is that the source requires closure under isomorphism. It also defines boundedness using all induced subgraphs, even for a class that is not hereditary. [Source, pp. 4–6](https://arxiv.org/pdf/2511.05285#page=4) · [Definition of weak awesomeness, p. 29](https://arxiv.org/pdf/2511.05285#page=29)

Suppose \(\rho\) is weakly awesome in the source’s sense. Take any Lean set \(A\) and polynomial \(P\) satisfying the antecedent of line 84. Let \(C\) consist of all graphs isomorphic to members of \(A\). An isomorphism carries any induced subgraph to the induced subgraph on the image of its vertex set. By line 64 and its inverse, the optimization families correspond bijectively. Cardinality, induced independence number and clique number are preserved. Consequently the same \(P\) works on every induced subgraph of every member of \(C\).

Source weak awesomeness now supplies one bound on \(\alpha\text{-}\rho\) over all those induced subgraphs. In particular it bounds each \(G\in A\), by taking the full vertex set and identifying \(G[V(G)]\) with \(G\). The bound can be taken in \(\mathbb N\) since the values are nonnegative integers. This proves
\[
\mathrm{WeaklyAwesome}_{\rm source}(\rho)
\ \Longrightarrow\ 
\texttt{IsWeaklyAwesome}\ \rho .
\]
Contraposition gives exactly the direction needed at line 553. No monotonicity of \(\alpha\text{-}\rho\) under vertex deletion is assumed.

In fact the two predicates are mathematically equivalent for basic hyperparameters. For the other direction, apply line 84 to the hereditary closure of the given class. Inducing twice gives, up to isomorphism, an induced subgraph of the original graph, so the same polynomial works. The member bound on this closure gives the required induced-subgraph bound. Proposition 3.4 supplies the reverse implication in the source’s equivalence. For a real polynomial \(\sum_i a_i t^i\), replacing each coefficient by \(\lceil\max(0,a_i)\rceil\) gives a natural-coefficient majorant for every \(t\ge0\). This also justifies README line 28. [Source, Proposition 3.4, pp. 9–10](https://arxiv.org/pdf/2511.05285#page=9)

## 2. Theorem 1 and nonvacuity

| Declaration | Lines | Verdict | Comparison with `paper`, line 19 |
|---|---:|---|---|
| `chi_le` | 431–438 | **ADEQUATE** | For every natural \(k\) and every `Finset` \(S\) of vertices of \(W_k\), it gives \(\chi(W_k[S])\le\omega(W_k[S])^2\). This includes \(S=\varnothing\). |
| `alpha_ge_nat` | 537–544 | **ADEQUATE** | The exact integer form is \(5^k\le4^k(\alpha\text{-}\rho(W_k))^2\). |
| `alpha_ge` | 547–550 | **ADEQUATE** | For every basic \(\rho\) with `IsChi ρ` and every \(k\), it gives \(\sqrt{(5/4)^k}\le\alpha\text{-}\rho(W_k)\). The division is real, and the expression equals \((5/4)^{k/2}\), including odd \(k\). |
| `not_weaklyAwesome` | 553–563 | **DIFFERENT (harmless)** | This is the first sentence of Theorem 1 using the Lean predicate. The transfer above proves the source conclusion. Lines 555–558 use `Set.range W` and \(X^2\), with the induced-subgraph quantifier inside `CliqueBounded`. |
| `exists_isChi` | 566–611 | **DIFFERENT (harmless)** | An additional existence theorem. It supplies an unconditional witness for the hypothesis of both `alpha_ge` and `not_weaklyAwesome`. |

**The casts preserve the claims.** In `chi_le` the right side is a natural square cast into \(\mathbb N_\infty\), hence strictly below \(\top\). In `IsChi` the left side is likewise finite. Lines 569–572 explicitly use \(\chi(G)\le |V(G)|\) to obtain a natural representative of \(\chi(G)\). Line 540 uses `IsChi` to obtain a coloring with `ρ.value (W k)` colors, and line 558 transfers the induced-graph inequality back to naturals. At line 547 the cast on the right is into \(\mathbb R\). Squaring the nonnegative sides and multiplying by \(4^k>0\) gives precisely line 537.

**The hypotheses are inhabited.** Lines 567–611 take `minmax` and the singleton family whose sole hypergraph is
\[
\mathcal H_G=\{X\subseteq V(G): |X|=\chi(G)\}.
\]
Such a set exists because \(0\le\chi(G)\le |V(G)|\). Isomorphisms preserve \(\chi\) and cardinality, and every member of \(\mathcal H_G\) has the same size. For the null graph, \(\mathcal H_G=\{\varnothing\}\), which is nonempty and gives value zero. This construction witnesses `IsChi` simultaneously on all graphs.

**The class really violates boundedness.** For any candidate bound \(m\), choose \(k\) with \((5/4)^k>m^2\). Then `alpha_ge` contradicts the member bound at \(W_k\) itself. Lines 555–563 implement this argument. The isomorphism-closed hereditary closure of the \(W_k\) gives the paper’s witness class directly, since `chi_le` covers every induced subgraph and the closure contains all \(W_k\). The sequence `W` is fixed independently of \(\rho\), as required by `paper`, lines 19 and 31.

## 3. README fidelity

| README lines | Verdict | Finding |
|---|---|---|
| 3, 15–22, 34–37 | **ADEQUATE** | The definitions and theorem names match the file. The claim to cover Theorem 1 is justified with the mathematical transfer described at README lines 27 and 39. `exists_isChi` is additional to the report’s theorem. |
| 24 | **ADEQUATE** | A direct comparison found identical text in lines 30–81 and 83–84 of this file and lines 31–82 and 88–89 of report 101’s `frozen-101lean2/lean/Awesome.lean`. |
| 25–28 | **ADEQUATE** | The finiteness, inverse-isomorphism, negation and polynomial claims hold. Line 27 would be clearer with one sentence explaining passage to the isomorphism closure of an arbitrary Lean set. |
| 39 | **ADEQUATE** | The exact equalities \(\omega(W_k)=\alpha(W_k)=2^k\) are absent. `indep_card` (462–489) bounds every independent set, and `exists_compl` (443–459) also lets one deduce the clique upper bound. The file separately proves the order (`card_W`, 491–495) and the coloring lower bound (`le_of_colorable`, 498–503). The general remarks, computations and comparison with the external definitions are outside the formalization. |
| 43 | **ADEQUATE** | `exists_set` (185–202) gives both inequalities for the same \(X\), for either optimization. This implies the report’s step 1 without defining \(\psi\). |
| 44 | **ADEQUATE** | `weighted` (251–308) constructs adjacent-disjoint palettes of the required sizes for any feasible \(M\). Its recursion reduces the color budget. `step_zero` and `step_all` (210–249) handle zero weights by cases. |
| 45 | **ADEQUATE** | `Quad` (365–366), `quad_sub` (368–424) and `quad_W` (425–428) use a clique contained in the chosen set and a coloring restricted to that set with at most the square of the clique’s size many colors. |
| 5, 52–60 | **ADEQUATE** for the inspectable source claims | The source contains no `sorry` or `native_decide`. Lines 615–618 request the four stated axiom reports. The checksums match. Actual axiom output, warnings, toolchain behavior and resource usage require separate execution. |

Two status statements need updating when the files are combined. `paper.md`, line 5 still says “Nothing here is formalized.” README line 7 describes the review status before this review. Neither affects the theorem statements.

**Disposition — no harmful discrepancy.** The only logical bridge needed for the negative conclusion is the source-to-Lean implication proved above. The README states its direction correctly.
