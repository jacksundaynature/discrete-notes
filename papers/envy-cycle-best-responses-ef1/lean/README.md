# Lean proof: envy-cycle elimination, best responses need not be approximately EF1

`EnvyCycle.lean` is a Lean 4 file for [the report](../paper.md) (AMR-2026-188). It proves the theorems of the report for the variants Standard, Priority and Preferred-Item, including the remark on further agents: instance S (Standard, every n ≥ 4), instance P (Priority and Preferred-Item, every n ≥ 5) and instance F of Section 7 (Priority and Preferred-Item, every n ≥ 4).

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file). No result from the literature is assumed.

**Who wrote it.** Anthropic Claude wrote the file. OpenAI Codex found the instances S and P and the direct proof for them, and Claude the instance F (see the report). **Review status.** Another instance of Claude compiled the file again on its own (exit status 0, no warnings, the same axioms, 16 seconds). OpenAI Codex reviewed whether the definitions and the statements are faithful to the report and to the source, in two parts: the file without the section "Instance F" ([ANS-1041](../../../reviews/ANS-1041-codex-lean-fidelity-188.md)) and that section ([ANS-1050](../../../reviews/ANS-1050-codex-lean-fidelity-188F.md)), which was added afterwards. It found all definitions and statements adequate. It did not run Lean. As Codex also found the instances S and P, the first review is not fully independent. The reviews asked for changes of wording in this README, on additive reports, on the numbering of the agents and on "strategic agent" under "What is proved"; they were made and not reviewed again. No human has checked anything here. Novelty is not claimed.

Source of the questions and definitions: G. Amanatidis, G. Birmpas, R. Reiffenhäuser, *Envy Cycle Elimination with Strategic Agents: Best Responses and Fairness Guarantees*, arXiv:2605.31253v2.

## Definitions

The definitions were compared with the TeX source of the paper (version 2, Section 2). Agents and items are numbered from 0: agent 3 of the instances S and F and agent 4 of instance P are the last agents before further agents are appended, and the items are numbered in the order of the columns of the report.

| Report and source | Lean |
|---|---|
| monotone subadditive valuation with value 0 on ∅ | `Valuation m`, real values on `Finset (Fin m)` |
| bid vector: a valuation and a preference list | `Report m`; `pref k` is the k-th item of the list |
| allocation, profile | `Alloc n m`, `Profile n m` |
| edge of the envy graph, source, outgoing edge | `Envies`, `IsSource`, `IsEnvious` (reported values) |
| envy cycle | `IsEnvyCycle b A c`: a cyclic permutation c of the agents with an edge from i to c i for every i that it moves |
| rotation of a cycle | `rotate A c`: agent i takes the bundle of c i |
| fixed order over all possible cycles | `rk`, an injective function from the permutations to ℕ; the first cycle has the smallest value |
| next agent, next item | `Selects V`, `NextItem V` for the variant `V` |
| cycles are rotated one at a time until none is left | `Resolves` |
| a run, its output | `Runs`, `IsOutput`, `mechanism` |
| best response | `IsBestResponse V rk v i b`: no other report gives agent i a larger true value v |
| α-EF1 from the perspective of agent i | `IsEF1From v α A i` |

`isOutput_iff` proves that the mechanism is well defined: if there is at least one agent, then every profile has exactly one output, `mechanism V rk b`.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem, instance S | `best_responseS` | for n ≥ 4 agents, every order of the cycles and every H > 3, the report (2, 0, 0, 1, 1) is a best response, its value is 3, and every best response gives the allocation (s, qr, t, p) |
| Theorem, instance P | `best_responseP` | the same for Priority and Preferred-Item, n ≥ 5, the report (0, 2, 0, 0, 1, 1) with the list d, p, q, r, t, s, and the allocation (d, s, qr, t, p) |
| Section 7, instance F | `best_responseF` | the same for Priority and Preferred-Item, n ≥ 4, the report (0, 2, 0, 1, 1) with the list a, b, c, d, e, and the allocation (ac, d, e, b) |
| last sentence of both theorems | `not_ef1S`, `not_ef1P`, `not_ef1F` | this allocation is not α-EF1 from her perspective if α > 0 and H > 3 and H > 3/α |
| answer to the two questions | `no_guaranteeS`, `no_guaranteeP`, `no_guaranteeF` | for every α > 0 there are a true valuation of an agent and a profile such that, for every order of the cycles, she has a best response, its value is positive, and no best response is α-EF1 from her perspective |
| possible bundles of the strategic agent | `outcomeS`, `outcomeP`, `outcomeF` | under any report she ends with a subset of {t, s} (of {d, e} in instance F), or the allocation is the one above |

The additional agents report zero for everything and end with nothing. The strategic agent may report any monotone subadditive valuation and any list. The displayed reports attaining value 3 are additive.

| Step of the proof | Lean |
|---|---|
| an envy graph without cycles has a source; the rotations end; the output is unique | `exists_source`, `exists_resolves`, `exists_runs`, `Runs.unique` |
| the owners of the items describe an allocation; the strategic report enters only through the set of agents whom she envies and the item she takes | `Describes`, `edge`, `Fits`, `Fits.envies_iff`, `Fits.item` |
| a set of descriptions that contains the start and is closed under rotations and selection steps contains the output | `RotClosed`, `SelClosed`, `Fits.output_mem` |
| the further agents have no edges and stay empty | `Fits.outer_not_envies`, `Fits.not_envies_outer`, `Fits.outer_empty` |
| the sets of descriptions, and the check that they are closed | `allS`, `bestS`, `allP`, `bestP`, `allF`, `bestF`; `allS_rot`, `allS_sel` and similar names |

**Not formalized in this file.** The numbers of final allocations in Sections 3 and 7, the reports whose outcome depends on the order of the cycles, the controls of Sections 5 and 7, and the variant Best-Item, which the report leaves open.

## Where the proof differs from the report

- *Search.* The proof follows the search of Section 3 for all three instances, not the direct proofs of Sections 4 and 7. The lists have 32 descriptions for S, 21 for P and 21 for F (for P and F one list serves both variants), and 7, 8 and 7 for the reports that attain the value 3. Lean does not trust the program that produced the lists: the kernel checks that they are closed (`decide +kernel`).
- *Coding.* For this check a description is coded by a number with octal digits, and the comparisons of bundles by the bits of a second number (`code`, `Tabulates`). The correctness of the coding is proved.
- *Rotations.* The check allows rotating several disjoint cycles at once, and in the selection step it uses only that there is no envy cycle of length two. Both allow more than the mechanism does.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports 8 files of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean EnvyCycle.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for 7 theorems. On an Apple M4 Max this took 12 seconds and 3.2 GB of memory.

The output of our run is in `output/EnvyCycle.out`. `SHA256SUMS` lists the checksums of the files in this folder.
