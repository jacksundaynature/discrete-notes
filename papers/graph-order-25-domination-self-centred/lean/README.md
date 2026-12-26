# The Lean proof for AMR-2026-097

`SccTwo.lean` proves that Conjecture 2.8 of arXiv:2401.02765v2 is false, with a graph of order 25. Written by an AI system (Anthropic Claude). OpenAI Codex compared the definitions with their sources and the final statements with the paper, and found them correct (ANS-831, `../../../reviews/ANS-831-codex-scc2-citation-check.md`); it did not run Lean. The notices in the head of the file were added afterwards. No human has checked anything here.

| Statement | Lean |
|---|---|
| The graph is in SCC(2) | `SccTwo.graph_isCompSelfCentered` |
| Its domination number is 6 | `SccTwo.dominationNumber_graph` |
| The conjecture is false | `SccTwo.not_sccTwoDominationConjecture` |

## Copied definitions

Four definitions and their comments are copied from two repositories of Google DeepMind under the Apache License 2.0 (copy: `LICENSE-formal-papers.txt`). The changes: the attribute `@[expose]` was removed from the first two; the last definition was taken out of its namespace; line breaks and the surrounding `namespace`, `section` and `variable` lines were adapted. A program compared the code of the definitions with the sources.

The definitions formalize notions and a conjecture of S. Arumugam, S. M. Hegde and S. Kulamarva, *An improved upper bound for the domination number of a graph*, arXiv:2401.02765 (copyright 2024 the authors, CC BY 4.0, <https://creativecommons.org/licenses/by/4.0/>, provided without warranties). The notice on this in the source file `SufficiencyAndDecision.lean` is kept in the head of `SccTwo.lean`. No endorsement by these authors or by Google DeepMind is implied.

| Here | Source | Meaning in the paper |
|---|---|---|
| `SimpleGraph.IsDominatingSet` | formal-papers, `PaperLib/Combinatorics/Domination/Basic.lean` | dominating set |
| `SimpleGraph.dominationNumber` | the same file | γ(G) |
| `SimpleGraph.IsCompSelfCentered` | formal-papers, `PaperLib/Combinatorics/Domination/Bounds.lean` | G ∈ SCC(t): `radius` and `ediam` of G and of its complement equal t (extended natural numbers, from Mathlib) |
| `SccTwoDominationConjecture` | formal-papers-2024, `arxiv/2401.02765/Papers/arxiv_2401_02765/SufficiencyAndDecision.lean`; there in the namespace `Papers.arxiv_2401_02765` | Conjecture 2.8, for all n and all graphs on `Fin n`, with ⌈√n⌉ in the real numbers |

Commits: formal-papers `a83cc06f548cf3e81555fba2de928e8d66fbe8e5`, formal-papers-2024 `386f845dce130a8604f86e8df99303918c544a9f`. The file here does not import these repositories, so the theorem is about the copies. It was not compiled against the originals, which use Lean 4.36.0.

## The proof

Vertex `5b + x` is the pair (b, x) of the paper. `masks` holds the closed neighbourhoods as bit masks, `lists` the same as lists; a program compared both with the list of edges in the paper. `noCover` is a search: it takes a vertex that is not dominated and branches over its closed neighbourhood. `noCover_sound` proves it correct for every graph. The finite checks use `decide +kernel`; `native_decide` is not used. For another graph, only `order`, `bound`, `masks`, `lists` and the dominating set in `dominationNumber_graph` have to be changed.

## Versions and how to check

Lean 4.33.1, Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474`. In a project with this Mathlib: `lake env lean SccTwo.lean`. It takes about 10 seconds and 4 GB. The last two lines print the axioms: `propext`, `Classical.choice`, `Quot.sound`. As controls, the file was compiled with one edge damaged and with `bound` set to 6; both fail.
