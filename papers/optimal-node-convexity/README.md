# AMR-2026-371

[Convexity between optimal interpolation nodes first occurs in degree 38](paper.md) · 2026-12-27 · version 1

For optimal degree-38 interpolation the two outermost gaps contain strictly convex intervals. All gaps are strictly concave in degrees 2 through 37.

> **Status.** AMR-2026-371, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof uses computer-assisted interval and polynomial certificates. Nothing in Lean. A separate OpenAI Codex session ([ANS-2000](../../reviews/ANS-2000-codex-review-AMR-2026-371.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer independently checked degrees 2 through 38 with interval arithmetic. No proof repair was required. The publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

Run `sh run_checks.sh` from this directory with Python 3.9 or later, a POSIX shell and `shasum`. The script verifies SHA-256 digests, runs the two programs sequentially and compares their text with the saved output. It needs only the Python standard library. There is no separate long run.

| File | Purpose |
|---|---|
| [paper.md](paper.md) | Definitions, theorem, proof, scope and references |
| [programs/centres.txt](programs/centres.txt) | Degree followed by the scaled coordinates from Section 3 |
| [programs/check.py](programs/check.py) | Interval elimination, peak equations, endpoint and segment tests |
| [programs/controls.py](programs/controls.py) | Six deliberately false inputs or claims, each required to fail at its designated test |
| [output/check.txt](output/check.txt) | Degree, rounded-up step norm in units of 1e-32, rounded-up maximum over the tested negative endpoint curvatures in units of 1e-3 |
| [output/controls.txt](output/controls.txt) | Expected rejections |
| [SHA256SUMS](SHA256SUMS) | Digests of the eight other files, including [run_checks.sh](run_checks.sh) |

The centres are previous numerical approximations rounded down to multiples of 1e-32. The proof checks these inputs directly. It does not use the software that generated the approximations. The positive curvature bound and the inflection bracket are enforced by integer comparisons in `curvature`. The printed table summarizes the other endpoints.

## Changes

- 2026-12-27 (version 1). First version.
