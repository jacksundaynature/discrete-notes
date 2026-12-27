# AMR-2026-215

*Extremal best mixing times of trees with given order and diameter*, [version 1](paper.md), 2026-12-27.

The report proves the extremal recurrences, classifies diameters through five and gives large-order structure theorems for each fixed diameter. The status and review coverage are in the report. All finite tests use exact integer arithmetic.

Run `./run_checks.sh` with a POSIX shell, Python 3.9 or later (standard library), `shasum` and `diff`. It checks SHA-256 digests, then runs each program in sequence and compares standard output byte for byte. Keep Python assertions enabled. The script uses a temporary directory here and removes it on exit. Every saved run is included in the script.

| Program | Saved output | Comparison |
|---|---|---|
| [trees.py](programs/trees.py) | [trees.txt](output/trees.txt) | All unlabelled trees of orders 2–15, recurrence with all ties, small diameters |
| [small.py](programs/small.py) | [small.txt](output/small.txt) | Diameter-five search, example and period |
| [arms.py](programs/arms.py) | [arms.txt](output/arms.txt) | Odd-volume subsets, all arm splits, realizations and diameter-five overlap |
| [templates.py](programs/templates.py) | [templates.txt](output/templates.txt) | Rooted budget enumeration, uniform bound and diameter-six family |

See §7 for ranges and the distinction between enumerating trees and optimizing over finite states. The checksum manifest covers this README, the report, the script, the sources and the saved outputs.
