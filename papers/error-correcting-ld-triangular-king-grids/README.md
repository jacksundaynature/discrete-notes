# AMR-2026-212

*Density bounds for error-correcting locating-dominating sets in the triangular and king grids* ([paper.md](paper.md)), version 1. Computer-assisted. Certificates and text by Google Gemini; periodic sets and checking programs by Anthropic Claude. No human has checked anything. Nothing in Lean. Novelty is not claimed.

| File | Content |
|---|---|
| `certs/king26.txt`, `certs/tri27.txt` | integer window certificates (first line: grid, cells, denominator, entries; then the cells; then lines `tx ty pattern value`) |
| `programs/checkcert.cpp` | checks the bounds 31/72 and 93/190 |
| `programs/check_window.py` | second program: the same bounds, tight windows, gap, excluded box, strict bound |
| `programs/check_sets.py` | checks the two periodic sets from the definition |
| `programs/check_cylinder.py` | second proof of the minimum 22/51 for the period (-3,3) in the king grid |
| `programs/mmc_cyl.cpp` | exact minimum for a fixed period vector (by Google Gemini) |
| `output/`, `run_checks.sh` | saved output; verifies checksums, reruns the checks and compares |
