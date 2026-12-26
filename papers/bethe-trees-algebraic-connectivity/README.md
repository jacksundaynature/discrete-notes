# AMR-2026-089: status and reproduction

*Bethe trees have the largest algebraic connectivity among trees of bounded degree* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

Let d ≥ 3. The Bethe tree of height h (all vertices except the leaves have degree d, all leaves have distance h from the centre) has a larger algebraic connectivity than every other tree with maximum degree at most d and at least as many vertices.

Novelty is not claimed. For equal numbers of vertices this is Conjecture 4.2 of Kolokolnikov (2015). A preprint of Z. He, registered on 2026-11-30 (doi:10.5281/zenodo.24670046), announces a proof of this conjecture earlier than this report. We know only its registered abstract and could not read its proof.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof | Sections 2 to 5 | ANS-727, by hand and with separately written programs |
| the cases d = 3, h = 3 and h = 4 | proof with exact certificates | ANS-715, by Codex | Claude, with a separately written program |
| tests for small trees, identities and inequalities | computation; not used in the proof | `check.py` | ANS-727, which ran the program and used programs of its own |

The report [ANS-727](../../reviews/ANS-727-codex-bethe-general.md), by OpenAI Codex, found no gap in the proof. It asked for a correction of the statements about the preprint of He. They were rewritten afterwards and not reviewed again. [ANS-715](../../reviews/ANS-715-codex-research-bethe.md) is the earlier result of Codex for 22 and 46 vertices.

Nothing in this report has been checked in a proof assistant.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `run_checks: ALL CHECKS PASSED` and exit status 0 only if every check succeeds. It takes about 10 seconds and needs only the standard library of Python 3 (we used 3.9.6). It writes only to a temporary file.

## Files

- `programs/check.py`: the checks of Section 6 of the paper.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-26.
