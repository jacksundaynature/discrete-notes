# AMR-2026-211

*Minimum densities of fault-tolerant identifying and locating codes in infinite grids* ([paper.md](paper.md)), version 1. Computer-assisted. Certificates and periodic sets found by Anthropic Claude; audited and written up by Google Gemini. No human has checked anything. Nothing in Lean. Novelty is not claimed.

| File | Content |
|---|---|
| `certs/*.json` | ten rational window certificates for the lower bounds |
| `programs/check_grid.py` | checks certificates and periodic sets from the definitions (Python 3 with NumPy; by Anthropic Claude) |
| `programs/check_exact.py` | second program, sharing no code, exact arithmetic, with controls (Python 3 only; by Google Gemini) |
| `output/` | saved output of both programs |
| `run_checks.sh` | verifies the checksums, runs both programs and compares the output |

Format of a certificate: `window` lists the vertices; each entry of `potentials` has a `shift`, a list `cells` and a list `values` of pairs (bit pattern on `cells`, integer), to be divided by `denominator`; `target` is the bound.
