# Programs for AMR-2026-203

Python 3, standard library only, exhaustive search. Run from any directory; the programs import each other
from their own folder. Each line below reproduces one log in `../logs/`.

| command | log |
|---|---|
| `python3 unicyclic_check.py 2 1500` | `unicyclic_check.log` |
| `python3 arc_check.py 7 1500` | `arc_check.log` |
| `python3 cactus_check.py 2 1500` (earlier version, without the broken-cycle comparison; not included) | `cactus_check.log` |
| `python3 cactus_check.py 4 1500` | `cactus_check2.log` |
| `python3 theta_check.py 2 3000` | `theta_check.log` |
| `python3 kappa3_check.py 5 1500` | `kappa3_check.log` |
| `python3 kappa3_check.py 6 400 tri` | `kappa3_check_tri.log` |
| `python3 kappa3_struct.py 3 20000` | `kappa3_struct.log` |

`broken_cycle.py` is a module used by `cactus_check.py`. Setting the environment variable `DBG=1` makes
`kappa3_check.py` print every disjoint pair found on one predicted side (none in the logged runs).
