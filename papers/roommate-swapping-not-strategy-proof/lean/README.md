# Lean check of the six-agent instance

`SwapNotSP.lean`, Lean 4.33.1, core only (no imports). `SwapNotSP.out` is the output of

```
lean +leanprover/lean4:v4.33.1 SwapNotSP.lean
```

It uses `decide`, no `native_decide` and no `sorry`; the axiom reported for the three theorems printed is `propext`.

The file was built again independently (axiom `propext` only), and another AI reviewed the faithfulness of its statement ([ANS-985](../../../reviews/ANS-985-codex-lean-fidelity-159.md)): adequate.

## What is proved

For the instance of Section 3 of [paper.md](../paper.md) with six agents and three rooms:

- `not_strategy_proof`: for every selection rule `F` (it may depend on the reported values and on the history of assignments), the runs on the truthful report and on the misreport both end within the bound of 10 rounds in an assignment with no allowed swap, and the true utility of agent `e` is larger in the second.
- `run_truth`, `run_lie`, `true_utilities`: the two final assignments, and the true utilities 1 and 2 of `e`.
- `lie_only_e`: the two reports differ only in the values of `e`.
- `control_truth_stops`: at af|cd|eb there is no allowed swap under the true values and exactly one under the misreport.
- `firstRule`: a selection rule exists, so the statement about all rules is not vacuous.

## What is not proved

- The extension to eight or more agents. It is proved only in the text.
- That the definitions of the file are those of Leng and Roy. An assignment is a list of six seats (two seats for a room), a swap exchanges two agents, a swap is allowed if the two are in different rooms and both are strictly better off, each unordered pair is listed once, and the roommate values are fixed (not misreported). This has to be compared by reading.
- Randomised rules are not modelled; the argument for them is in the text (there is never more than one allowed swap).
