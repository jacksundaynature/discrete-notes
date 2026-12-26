# AMR-2026-086: How many steady states can one reversible reaction with power-law rates have?

Several species flow in and out of a system, and one reversible reaction acts between them, with real kinetic orders. The report determines for which signs and differences of the orders there are always at most three positive steady states, shows that otherwise five are possible, already for two species, and shows that no bound holds for every number of species.

The text is [paper.md](paper.md). Version 1.

## Review status

Written by AI systems, Claude and Codex. Codex reviewed a working note (ANS-713) and found the three theorems proved. The review was not blind. The English text of the report has not been reviewed, and neither have the changes listed in Section 8 of the text. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Theorem 1 (at most three) | proof; the mass-action case was known (Correia 2026) | Sections 2 and 3; `random_checks.py` searches for counterexamples | Claude | [ANS-713](../../reviews/ANS-713-codex-steady-states.md), for a working note |
| Theorem 2 (five) | proof | Section 4 | Claude | ANS-713, for a working note |
| Theorem 3 (no bound for all n) | proof | Section 5 | Claude | ANS-713, for a working note |
| Systems E1–E4 | interval arithmetic | `verify.py` | Claude | ANS-713, with separate programs |
| System E5 | interval arithmetic | `verify.py` | Codex (ANS-713) | Claude |
| Finite bound for each n | known theorem of Bihan and Sottile, applied | Section 1 | Claude | not reviewed |
| Literature | limited search; most papers read only in part | Section 7 | | ANS-713, in part |

## Reproduction

Python 3.9 or later with `mpmath` and `numpy` (tested with Python 3.9.6, mpmath 1.3.0, numpy 2.0.2).

```sh
bash run_checks.sh
```

The command takes less than a minute and runs one program after the other. It prints `ALL CHECKS PASSED` and ends with exit status 0 only if all checks succeed and all controls behave as stated. `random_checks.py` uses floating-point numbers and is a search, not a proof.

## Files

- `programs/`: `verify.py`, `random_checks.py`
- `run_checks.sh`: runs both
- `output/run_checks.out`: the saved output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
