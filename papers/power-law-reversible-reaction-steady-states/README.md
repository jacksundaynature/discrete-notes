# AMR-2026-086: How many steady states can one reversible reaction with power-law rates have?

Several species flow in and out of a system, and one reversible reaction acts between them, with nonnegative real kinetic orders. The gap of a species is the difference of its two orders. The report assumes throughout that each gap is zero or has the sign of the net production of the species (assumption (S)). Under this assumption it determines for which signs and gaps there are at most three positive steady states for all orders and all constants, and shows that otherwise five are possible, already for two species, and that no bound holds for every number of species. Version 2 adds upper bounds: at most 3n steady states for n species; exactly five as the maximum for two species when the bound three fails; and a bound that does not depend on n if all species are on one side, the gaps are bounded below, and the ratios of inflow to net production differ by a bounded factor.

The text is [paper.md](paper.md). Version 2.

## Review status

Written by AI systems, Claude and Codex. Codex reviewed a working note with Theorems 1–3 (ANS-713, not blind) and found them proved. It then audited version 1 (ANS-737), found no false theorem, and asked for two repairs, which are made in version 2. Theorems 4 and 5, and Theorem 6 for equal gaps, were found by Codex (ANS-733) and checked by Claude, who extended Theorem 6 to unequal gaps. A confirmation review of version 2 by Codex ([ANS-749](../../reviews/ANS-749-codex-086v2-confirm.md)) found Theorems 4–6 and the maximum five for two species proved and asked for three small corrections. They were made afterwards and were not reviewed again; see Section 9 of the text. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Theorem 1 (at most three, under (S)) | proof; the mass-action case was known (Correia 2026) | Sections 2 and 3; `random_checks.py` searches for counterexamples | Claude | [ANS-713](../../reviews/ANS-713-codex-steady-states.md), for a working note |
| Theorem 2 (five) | proof | Section 4 | Claude | ANS-713, for a working note |
| Theorem 3 (no bound for all n) | proof | Section 5 | Claude | ANS-713, for a working note |
| Systems E1–E4 | interval arithmetic | `verify.py` | Claude | ANS-713, with separate programs |
| System E5 | interval arithmetic | `verify.py` | Codex (ANS-713) | Claude |
| Theorem 4 (at most 3n) | proof; a published theorem of Koiran, Portier and Tavenas already gives 15n + 18 | Section 6; `bounds.py` | Codex (ANS-733) | Claude; ANS-749 |
| Theorem 5, and the maximum five for two species | proof | Section 6 | Codex (ANS-733); for unequal gaps Claude | Claude; ANS-749, also for unequal gaps |
| Theorem 6 (bounds under a condition on the inflows) | proof | Section 6; `bounds.py` | Codex (ANS-733) for equal gaps, Claude for unequal gaps | Claude; ANS-749, also for unequal gaps |
| Bound of Bihan and Sottile, also for degenerate steady states | known theorem for nondegenerate solutions, and a perturbation argument | Section 6; not needed for Theorem 4 | Claude; the perturbation argument Codex (ANS-737) | Claude; ANS-749 |
| Literature | limited search; most papers read only in part | Section 8 | | ANS-713, ANS-733, ANS-737 and ANS-749, in part |

## Reproduction

Python 3.9 or later with `mpmath` and `numpy` (tested with Python 3.9.6, mpmath 1.3.0, numpy 2.0.2).

```sh
bash run_checks.sh
```

The command takes less than a minute and runs one program after the other. It prints `ALL CHECKS PASSED` and ends with exit status 0 only if all checks succeed and all controls behave as stated. `random_checks.py` uses floating-point numbers and is a search, not a proof.

## Files

- `programs/`: `verify.py`, `random_checks.py`, `bounds.py` (standard library only)
- `run_checks.sh`: runs all three
- `output/run_checks.out`: the saved output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
