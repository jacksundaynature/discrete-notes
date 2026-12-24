# AMR-2026-030: status and reproduction

*A concavity condition under which greedy-from-the-bottom trees minimize weighted Colless indices* ([paper.md](paper.md)). A sequel to [AMR-2026-023](../equal-weights-colless/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem E, optimality | proof | Sections 2 to 4; Lean: `thmE` | ANS-473 (proof), ANS-483 (this text) |
| Theorem E, uniqueness for n at least 5 | proof | Sections 2 to 4; Lean: `thmE_unique` | ANS-473 (proof), ANS-483 (this text) |
| Corollary for all n | proof | Section 1; Lean: `corE`, uniqueness there for n at least 5 | ANS-473 (proof), ANS-483 (this text) |
| Lemma 1 | proof | Section 2; Lean: `decomp` (the direction that is used) | ANS-473 (proof), ANS-483 (this text) |
| Theorem B of AMR-2026-023 is a special case | proof | Section 1; not in Lean | ANS-473, ANS-483 |
| Three examples: no hypothesis can be dropped | proof | Section 1, by hand; `check_proof.py` | ANS-473 and ANS-483, with separate programs |
| Exact condition for n = 5 | proof | Section 1, by hand; `check_proof.py` for integer weights from -6 to 6; not in Lean | ANS-483, with a separate program |
| The hypotheses are preserved by the minimum of two weights | proof | Section 1, by hand; `check_proof.py` tests only the example min(1/10, 1/j) for n up to 60; not in Lean | ANS-483, with a separate program |

Reports: [ANS-473](../../reviews/ANS-473-codex-treebal-weightsE.md) reviewed the proof in an earlier form, before the text of `paper.md` was written. [ANS-483](../../reviews/ANS-483-codex-treebal-E-paper.md) reviewed the English text, its agreement with that proof and the correspondence of its statements with the Lean declarations. The reviewer did not run Lean. After ANS-483 one assertion was added to Part 2 of `check_proof.py` (`n=5 recursion`), as the report suggested, and the program was run again by the author; the descriptions of ANS-483, notation and references were changed. No statement or proof was changed.

## Reproduce

Run from this folder. Python 3, standard library only; less than a minute.

```
python3 programs/check_proof.py 110         # must agree with data/check_proof.txt
python3 programs/check_proof.py 20 21/20    # control; must print the FAIL line in data/check_proof_control.txt
```

Lean 4.33.1 with Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474`. In a Lean project that has this Mathlib as a dependency, with `D` the absolute path of the folder `lean`:

```
mkdir -p "$D/build"
for m in MidReal WReal WFun WMain WTree WAxioms; do
  lake env sh -c "LEAN_PATH=\$LEAN_PATH:$D/build lean -R $D -o $D/build/$m.olean $D/$m.lean"
done
```

Each file takes less than a minute and about 3.3 GB of memory or less. `WAxioms` prints the axioms used by the theorems.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `programs/check_proof.py` | exact checks, control | `a6b91f9120bc85707c3d167e8ab8c4f44bbc65e49483386442eb3a240ca4f4a5` |
| `data/check_proof.txt` | saved output for N = 110 | `5f06155edb561b0be9f19e0a32762b9facdc769f4d9255b6c77d20798350860a` |
| `data/check_proof_control.txt` | saved output of the control | `f61f50b932f07df957df603ee9f33aa84d0910ab5bd95a8e21729b117f2eb8f0` |
| `lean/MidReal.lean` | inequalities between real numbers, unchanged from AMR-2026-023, used at theta = 1 | `3d43cc24bd18b7848cc1239bb931408584214a99e154f66d53aa5f37fac5e3f1` |
| `lean/WReal.lean` | margins for the weights min(mu, 1/(x-1)) | `c942cf66ca067fa92d37256b738de314d5ad711cb77e3fde7e8ecce835b4b84e` |
| `lean/WFun.lean` | the function f, lemmas (S) and (G1) | `9b255abaef574af2cc7478d9f3ff8a7efddd67190746dae287232368fe8862b4` |
| `lean/WMain.lean` | Proposition 2 | `ffc478732ad5da2968d3378f30129310f898c61aeb2dc262d42d1bd15b51a4ea` |
| `lean/WTree.lean` | trees, Lemma 1, Theorem E, corollary | `ce9b3375f030dca3ad901bf479d5df4a4e0df7ccf12753cdb2afc3eda1e7b64d` |
| `lean/WAxioms.lean` | list of axioms; the hypotheses hold for 1/j | `d6ec4192d0b300205fd75aacc51316e6c31d59f7eb43313782576522a0d679a1` |
